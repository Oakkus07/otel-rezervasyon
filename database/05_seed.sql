USE otel_db;

INSERT INTO OdaTipi (tip_adi, kapasite, aciklama, temel_fiyat) VALUES
('standart', 2, 'Cift kisilik standart oda', 1500.00),
('deluxe', 3, 'Deniz manzarali genis oda', 2400.00),
('suit', 4, 'Oturma alanli kral dairesi', 4000.00);

INSERT INTO Oda (oda_no, kat, tip_id, durum) VALUES
('101', 1, 1, 'bos'), ('102', 1, 1, 'bos'), ('103', 1, 1, 'bos'), ('104', 1, 1, 'bos'),
('105', 1, 1, 'temizlikte'), ('106', 1, 1, 'bos'), ('107', 1, 1, 'bos'), ('108', 1, 1, 'bos'),
('201', 2, 2, 'bos'), ('202', 2, 2, 'bos'), ('203', 2, 2, 'bos'), ('204', 2, 2, 'bos'),
('205', 2, 2, 'bakimda'), ('206', 2, 2, 'bos'), ('207', 2, 2, 'bos'), ('208', 2, 2, 'bos'),
('301', 3, 3, 'bos'), ('302', 3, 3, 'bos'), ('303', 3, 3, 'bos'), ('304', 3, 3, 'bos'),
('305', 3, 3, 'bos'), ('306', 3, 3, 'bos'), ('307', 3, 3, 'bos'), ('308', 3, 3, 'bos');

INSERT INTO SezonFiyati (tip_id, baslangic, bitis, gecelik_fiyat) VALUES
(1, '2026-06-01', '2026-08-31', 2100.00),
(1, '2026-09-01', '2026-11-30', 1700.00),
(2, '2026-06-01', '2026-08-31', 3200.00),
(2, '2026-09-01', '2026-11-30', 2650.00),
(3, '2026-06-01', '2026-08-31', 5200.00),
(3, '2026-09-01', '2026-11-30', 4300.00);

INSERT INTO Personel (ad, soyad, gorev, ise_giris_tarihi) VALUES
('Ahmet', 'Yilmaz', 'yonetici', '2022-03-15'),
('Elif', 'Demir', 'resepsiyon', '2023-05-10'),
('Mehmet', 'Kaya', 'resepsiyon', '2024-01-20'),
('Ayse', 'Celik', 'kat_gorevlisi', '2023-08-01'),
('Fatma', 'Sahin', 'kat_gorevlisi', '2024-04-12');

INSERT INTO EkHizmet (hizmet_adi, birim_fiyat) VALUES
('Acik Bufe Kahvalti', 350.00),
('Spa ve Sauna', 750.00),
('Otopark', 200.00),
('Oda Servisi', 450.00),
('Havalimani Transferi', 1200.00);

DELIMITER $$
CREATE PROCEDURE sp_seed_yukle()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE r INT DEFAULT 0;
    DECLARE o INT DEFAULT 1;
    DECLARE v_misafir_id INT;
    DECLARE v_giris DATE;
    DECLARE v_cikis DATE;
    DECLARE v_durum VARCHAR(20);
    DECLARE v_rez_id INT;
    DECLARE v_kon_id INT;

    WHILE i <= 55 DO
        INSERT INTO Misafir (ad, soyad, kimlik_no, telefon, eposta, dogum_tarihi)
        VALUES (
            CONCAT('Misafir', i),
            CONCAT('Soyad', i),
            CONCAT('10000000', LPAD(i, 3, '0')),
            CONCAT('0532', LPAD(1000000 + i, 7, '0')),
            CONCAT('misafir', i, '@example.com'),
            DATE_ADD('1975-01-01', INTERVAL (i * 180) DAY)
        );
        SET i = i + 1;
    END WHILE;

    INSERT INTO Kullanici (kullanici_adi, sifre_hash, rol, misafir_id, personel_id) VALUES
    ('yonetici', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'yonetici', NULL, 1),
    ('resepsiyon1', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'resepsiyon', NULL, 2),
    ('misafir1', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'misafir', 1, NULL),
    ('misafir2', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'misafir', 2, NULL);

    WHILE o <= 24 DO
        SET r = 0;
        WHILE r < 9 DO
            SET v_misafir_id = ((o * 9 + r) % 55) + 1;
            SET v_giris = DATE_ADD('2026-01-05', INTERVAL (r * 35) DAY);
            SET v_cikis = DATE_ADD(v_giris, INTERVAL (2 + (r % 4)) DAY);
            IF r < 6 THEN
                SET v_durum = 'tamamlandi';
            ELSEIF r = 6 THEN
                SET v_durum = 'iptal';
            ELSEIF r = 7 THEN
                SET v_durum = 'onayli';
            ELSE
                SET v_durum = 'beklemede';
            END IF;

            INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
            VALUES (v_misafir_id, o, v_giris, v_cikis, 1 + ((o + r) % 2), v_durum);

            SET v_rez_id = LAST_INSERT_ID();

            IF v_durum = 'tamamlandi' AND o <= 10 THEN
                INSERT INTO Konaklama (rezervasyon_id, gercek_giris, gercek_cikis, personel_id)
                VALUES (v_rez_id, CONCAT(v_giris, ' 14:00:00'), CONCAT(v_cikis, ' 11:00:00'), 2 + (o % 2));
                SET v_kon_id = LAST_INSERT_ID();
                INSERT INTO KonaklamaHizmeti (konaklama_id, hizmet_id, adet)
                VALUES (v_kon_id, 1 + (r % 5), 1 + (r % 2));
                INSERT INTO Odeme (konaklama_id, tutar, odeme_turu)
                VALUES (v_kon_id, 3000.00 + (o * 250.00), IF(r % 2 = 0, 'kart', 'nakit'));
            END IF;

            SET r = r + 1;
        END WHILE;

        INSERT INTO TemizlikKaydi (oda_id, personel_id, durum)
        VALUES (o, 4 + (o % 2), IF(o = 5, 'devam_ediyor', 'tamamlandi'));

        SET o = o + 1;
    END WHILE;
END$$
DELIMITER ;

CALL sp_seed_yukle();
DROP PROCEDURE sp_seed_yukle;
