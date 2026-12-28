USE otel_db;

INSERT INTO OdaTipi (tip_adi, kapasite, aciklama, temel_fiyat) VALUES
('Tek Kisilik', 1, 'Standart tek kisilik oda, sehir manzarali', 1800.00),
('Cift Kisilik', 2, 'Genis cift kisilik oda, balkonlu', 2800.00),
('Suit', 3, 'Oturma alanli luks suit oda', 4500.00),
('Aile Odasi', 4, 'Iki bolmeli aile odasi', 5200.00);

INSERT INTO Oda (oda_no, kat, tip_id, durum) VALUES
('101', 1, 1, 'bos'), ('102', 1, 1, 'bos'), ('103', 1, 1, 'bos'),
('104', 1, 1, 'bos'), ('105', 1, 1, 'bos'), ('106', 1, 1, 'bos'),
('201', 2, 2, 'bos'), ('202', 2, 2, 'bos'), ('203', 2, 2, 'bos'),
('204', 2, 2, 'bos'), ('205', 2, 2, 'bos'), ('206', 2, 2, 'bos'),
('301', 3, 3, 'bos'), ('302', 3, 3, 'bos'), ('303', 3, 3, 'bos'),
('304', 3, 3, 'bos'), ('305', 3, 3, 'bos'), ('306', 3, 3, 'bos'),
('401', 4, 4, 'bos'), ('402', 4, 4, 'bos'), ('403', 4, 4, 'bos'),
('404', 4, 4, 'bos'), ('405', 4, 4, 'bos'), ('406', 4, 4, 'bos');

INSERT INTO SezonFiyati (tip_id, baslangic, bitis, gecelik_fiyat) VALUES
(1, '2026-01-01', '2026-05-31', 1650.00),
(1, '2026-06-01', '2026-09-30', 2400.00),
(1, '2026-10-01', '2026-12-31', 1750.00),
(2, '2026-01-01', '2026-05-31', 2600.00),
(2, '2026-06-01', '2026-09-30', 3900.00),
(2, '2026-10-01', '2026-12-31', 2750.00),
(3, '2026-01-01', '2026-05-31', 4200.00),
(3, '2026-06-01', '2026-09-30', 6100.00),
(3, '2026-10-01', '2026-12-31', 4400.00),
(4, '2026-01-01', '2026-05-31', 4900.00),
(4, '2026-06-01', '2026-09-30', 7200.00),
(4, '2026-10-01', '2026-12-31', 5100.00);

INSERT INTO EkHizmet (hizmet_adi, birim_fiyat) VALUES
('Kahvalti', 350.00),
('Havalimani Transfer', 1200.00),
('Spa ve Masaj', 1500.00),
('Minibar', 450.00),
('Camasirhane', 280.00),
('Oda Servisi', 600.00);

INSERT INTO Personel (ad, soyad, gorev, ise_giris_tarihi) VALUES
('Oguzhan', 'Akkus', 'yonetici', '2024-01-15'),
('Deneme', 'Yonetici', 'yonetici', '2025-02-01'),
('Furkan', 'Agir', 'resepsiyon', '2024-03-10'),
('Zeynep', 'Kaya', 'resepsiyon', '2024-06-01'),
('Mehmet', 'Demir', 'kat_gorevlisi', '2024-04-20'),
('Ayse', 'Yilmaz', 'kat_gorevlisi', '2024-07-05');

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_seed_yukle$$
CREATE PROCEDURE sp_seed_yukle()
BEGIN
    DECLARE v_i INT DEFAULT 1;
    DECLARE v_oda INT DEFAULT 1;
    DECLARE v_donem INT DEFAULT 0;
    DECLARE v_giris DATE;
    DECLARE v_cikis DATE;
    DECLARE v_misafir_id INT;
    DECLARE v_durum VARCHAR(20);
    DECLARE v_rez_id INT;
    DECLARE v_kon_id INT;
    DECLARE v_toplam DECIMAL(10,2);

    WHILE v_i <= 55 DO
        INSERT INTO Misafir (ad, soyad, kimlik_no, telefon, eposta, dogum_tarihi)
        VALUES (
            CONCAT('Misafir', v_i),
            ELT((v_i % 10) + 1, 'Yilmaz', 'Kaya', 'Demir', 'Celik', 'Sahin', 'Yildiz', 'Ozturk', 'Aydin', 'Arslan', 'Koc'),
            LPAD(10000000000 + v_i, 11, '0'),
            CONCAT('0530', LPAD(1000000 + v_i, 7, '0')),
            CONCAT('misafir', v_i, '@otel.com'),
            DATE_ADD('1980-01-01', INTERVAL (v_i * 173) DAY)
        );
        SET v_i = v_i + 1;
    END WHILE;

    INSERT INTO Kullanici (kullanici_adi, sifre_hash, rol, misafir_id, personel_id) VALUES
    ('yonetici', '$2a$10$yeQVRbfWRGK5AN1vN0t9.uwpSDWb6IRKQW7bEpz9ANRw9IbWUV1Jq', 'yonetici', NULL, 1),
    ('deneme', '$2a$10$yeQVRbfWRGK5AN1vN0t9.uwpSDWb6IRKQW7bEpz9ANRw9IbWUV1Jq', 'yonetici', NULL, 2),
    ('resepsiyon1', '$2a$10$yeQVRbfWRGK5AN1vN0t9.uwpSDWb6IRKQW7bEpz9ANRw9IbWUV1Jq', 'resepsiyon', NULL, 3),
    ('misafir1', '$2a$10$yeQVRbfWRGK5AN1vN0t9.uwpSDWb6IRKQW7bEpz9ANRw9IbWUV1Jq', 'misafir', 1, NULL),
    ('misafir2', '$2a$10$yeQVRbfWRGK5AN1vN0t9.uwpSDWb6IRKQW7bEpz9ANRw9IbWUV1Jq', 'misafir', 2, NULL);

    SET v_oda = 1;
    WHILE v_oda <= 24 DO
        SET v_donem = 0;
        WHILE v_donem < 9 DO
            SET v_giris = DATE_ADD('2026-03-01', INTERVAL (v_donem * 25 + (v_oda % 5)) DAY);
            SET v_cikis = DATE_ADD(v_giris, INTERVAL (2 + (v_donem % 3)) DAY);
            SET v_misafir_id = ((v_oda * 9 + v_donem) % 55) + 1;

            IF v_donem < 5 THEN
                SET v_durum = 'tamamlandi';
            ELSEIF v_donem < 7 THEN
                SET v_durum = 'onayli';
            ELSEIF v_donem = 7 THEN
                SET v_durum = 'beklemede';
            ELSE
                SET v_durum = 'iptal';
            END IF;

            INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
            VALUES (v_misafir_id, v_oda, v_giris, v_cikis, 1 + (v_oda % 2), v_durum);

            SET v_rez_id = LAST_INSERT_ID();

            IF v_donem < 5 THEN
                INSERT INTO Konaklama (rezervasyon_id, gercek_giris, gercek_cikis, personel_id)
                VALUES (
                    v_rez_id,
                    CONCAT(v_giris, ' 14:00:00'),
                    CONCAT(v_cikis, ' 11:00:00'),
                    3 + (v_oda % 2)
                );
                SET v_kon_id = LAST_INSERT_ID();

                IF v_donem % 2 = 0 THEN
                    INSERT INTO KonaklamaHizmeti (konaklama_id, hizmet_id, adet, tarih)
                    VALUES (v_kon_id, (v_oda % 6) + 1, 1 + (v_donem % 2), CONCAT(v_giris, ' 19:00:00'));
                END IF;

                SET v_toplam = DATEDIFF(v_cikis, v_giris) * (
                    SELECT temel_fiyat
                    FROM OdaTipi ot
                    JOIN Oda o ON o.tip_id = ot.tip_id
                    WHERE o.oda_id = v_oda
                ) + IFNULL((
                    SELECT SUM(kh.adet * eh.birim_fiyat)
                    FROM KonaklamaHizmeti kh
                    JOIN EkHizmet eh ON eh.hizmet_id = kh.hizmet_id
                    WHERE kh.konaklama_id = v_kon_id
                ), 0.00);

                INSERT INTO Odeme (konaklama_id, tutar, odeme_turu, tarih)
                VALUES (
                    v_kon_id,
                    v_toplam,
                    IF(v_donem % 2 = 0, 'kart', 'nakit'),
                    CONCAT(v_cikis, ' 11:05:00')
                );
            END IF;

            SET v_donem = v_donem + 1;
        END WHILE;

        INSERT INTO TemizlikKaydi (oda_id, personel_id, tarih, durum)
        VALUES (v_oda, 5 + (v_oda % 2), NOW(), IF(v_oda % 3 = 0, 'bekliyor', 'tamamlandi'));

        SET v_oda = v_oda + 1;
    END WHILE;

    UPDATE Oda SET durum = 'bos' WHERE oda_id <= 24;
END$$

CALL sp_seed_yukle()$$
DROP PROCEDURE IF EXISTS sp_seed_yukle$$

DELIMITER ;
