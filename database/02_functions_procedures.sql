USE otel_db;

DELIMITER $$

CREATE FUNCTION fn_gecelik_fiyat(p_tip_id INT, p_tarih DATE)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_fiyat DECIMAL(10,2);

    SELECT gecelik_fiyat INTO v_fiyat
    FROM SezonFiyati
    WHERE tip_id = p_tip_id
      AND p_tarih BETWEEN baslangic AND bitis
    ORDER BY sezon_id DESC
    LIMIT 1;

    IF v_fiyat IS NULL THEN
        SELECT temel_fiyat INTO v_fiyat
        FROM OdaTipi
        WHERE tip_id = p_tip_id;
    END IF;

    RETURN COALESCE(v_fiyat, 0.00);
END$$

CREATE PROCEDURE sp_bos_odalar(
    IN p_giris DATE,
    IN p_cikis DATE,
    IN p_tip_id INT
)
BEGIN
    IF p_cikis <= p_giris THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cikis tarihi giris tarihinden sonra olmalidir.';
    END IF;

    SELECT
        o.oda_id,
        o.oda_no,
        o.kat,
        o.durum,
        ot.tip_id,
        ot.tip_adi,
        ot.kapasite,
        fn_gecelik_fiyat(ot.tip_id, p_giris) AS baslangic_gecelik_fiyat
    FROM Oda o
    JOIN OdaTipi ot ON ot.tip_id = o.tip_id
    WHERE o.durum <> 'bakimda'
      AND (p_tip_id IS NULL OR o.tip_id = p_tip_id)
      AND NOT EXISTS (
          SELECT 1
          FROM Rezervasyon r
          WHERE r.oda_id = o.oda_id
            AND r.durum IN ('beklemede', 'onayli')
            AND NOT (r.cikis_tarihi <= p_giris OR r.giris_tarihi >= p_cikis)
      )
    ORDER BY o.oda_no;
END$$

CREATE PROCEDURE sp_konaklama_tutar(IN p_konaklama_id INT)
BEGIN
    DECLARE v_giris DATE;
    DECLARE v_cikis DATE;
    DECLARE v_tip_id INT;
    DECLARE v_gun DATE;
    DECLARE v_oda_toplam DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_hizmet_toplam DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_odenen_toplam DECIMAL(10,2) DEFAULT 0.00;

    SELECT r.giris_tarihi, r.cikis_tarihi, o.tip_id
    INTO v_giris, v_cikis, v_tip_id
    FROM Konaklama k
    JOIN Rezervasyon r ON r.rezervasyon_id = k.rezervasyon_id
    JOIN Oda o ON o.oda_id = r.oda_id
    WHERE k.konaklama_id = p_konaklama_id;

    IF v_giris IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Konaklama kaydi bulunamadi.';
    END IF;

    SET v_gun = v_giris;
    WHILE v_gun < v_cikis DO
        SET v_oda_toplam = v_oda_toplam + fn_gecelik_fiyat(v_tip_id, v_gun);
        SET v_gun = DATE_ADD(v_gun, INTERVAL 1 DAY);
    END WHILE;

    SELECT COALESCE(SUM(kh.adet * eh.birim_fiyat), 0.00)
    INTO v_hizmet_toplam
    FROM KonaklamaHizmeti kh
    JOIN EkHizmet eh ON eh.hizmet_id = kh.hizmet_id
    WHERE kh.konaklama_id = p_konaklama_id;

    SELECT COALESCE(SUM(od.tutar), 0.00)
    INTO v_odenen_toplam
    FROM Odeme od
    WHERE od.konaklama_id = p_konaklama_id;

    SELECT
        p_konaklama_id AS konaklama_id,
        DATEDIFF(v_cikis, v_giris) AS gece_sayisi,
        v_oda_toplam AS oda_tutari,
        v_hizmet_toplam AS ek_hizmet_tutari,
        (v_oda_toplam + v_hizmet_toplam) AS toplam_tutar,
        v_odenen_toplam AS odenen_tutar,
        ((v_oda_toplam + v_hizmet_toplam) - v_odenen_toplam) AS kalan_tutar;
END$$

CREATE PROCEDURE sp_aylik_rapor(IN p_yil INT, IN p_ay INT)
BEGIN
    DECLARE v_ay_basi DATE;
    DECLARE v_ay_sonu_arti_1 DATE;
    DECLARE v_gun_sayisi INT;
    DECLARE v_oda_sayisi INT;
    DECLARE v_dolu_gece INT DEFAULT 0;
    DECLARE v_toplam_gelir DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_rezervasyon_sayisi INT DEFAULT 0;

    SET v_ay_basi = STR_TO_DATE(CONCAT(p_yil, '-', LPAD(p_ay, 2, '0'), '-01'), '%Y-%m-%d');
    SET v_ay_sonu_arti_1 = DATE_ADD(v_ay_basi, INTERVAL 1 MONTH);
    SET v_gun_sayisi = DATEDIFF(v_ay_sonu_arti_1, v_ay_basi);

    SELECT COUNT(*) INTO v_oda_sayisi FROM Oda WHERE durum <> 'bakimda';

    SELECT
        COUNT(*),
        COALESCE(SUM(
            GREATEST(
                0,
                DATEDIFF(
                    LEAST(r.cikis_tarihi, v_ay_sonu_arti_1),
                    GREATEST(r.giris_tarihi, v_ay_basi)
                )
            )
        ), 0)
    INTO v_rezervasyon_sayisi, v_dolu_gece
    FROM Rezervasyon r
    WHERE r.durum IN ('onayli', 'tamamlandi')
      AND r.giris_tarihi < v_ay_sonu_arti_1
      AND r.cikis_tarihi > v_ay_basi;

    SELECT COALESCE(SUM(o.tutar), 0.00)
    INTO v_toplam_gelir
    FROM Odeme o
    WHERE YEAR(o.tarih) = p_yil
      AND MONTH(o.tarih) = p_ay;

    SELECT
        p_yil AS yil,
        p_ay AS ay,
        v_oda_sayisi AS aktif_oda_sayisi,
        v_gun_sayisi AS ay_gun_sayisi,
        v_rezervasyon_sayisi AS rezervasyon_sayisi,
        v_dolu_gece AS dolu_oda_gece,
        CASE
            WHEN (v_oda_sayisi * v_gun_sayisi) = 0 THEN 0.00
            ELSE ROUND((v_dolu_gece * 100.0) / (v_oda_sayisi * v_gun_sayisi), 2)
        END AS doluluk_orani_yuzde,
        v_toplam_gelir AS toplam_gelir;
END$$

CREATE PROCEDURE sp_checkin(IN p_rezervasyon_id INT, IN p_personel_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    UPDATE Rezervasyon
    SET durum = 'onayli'
    WHERE rezervasyon_id = p_rezervasyon_id
      AND durum IN ('beklemede', 'onayli');

    INSERT INTO Konaklama (rezervasyon_id, gercek_giris, personel_id)
    VALUES (p_rezervasyon_id, NOW(), p_personel_id);

    COMMIT;
END$$

CREATE PROCEDURE sp_checkout(
    IN p_konaklama_id INT,
    IN p_tutar DECIMAL(10,2),
    IN p_odeme_turu ENUM('nakit','kart')
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_tutar > 0 THEN
        INSERT INTO Odeme (konaklama_id, tutar, odeme_turu)
        VALUES (p_konaklama_id, p_tutar, p_odeme_turu);
    END IF;

    UPDATE Konaklama
    SET gercek_cikis = NOW()
    WHERE konaklama_id = p_konaklama_id
      AND gercek_cikis IS NULL;

    COMMIT;
END$$

DELIMITER ;
