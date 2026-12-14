USE otel_db;

INSERT INTO OdaTipi (tip_adi, kapasite, aciklama, temel_fiyat) VALUES
('standart', 2, 'Cift kisilik standart oda', 1500.00),
('deluxe', 3, 'Deniz manzarali genis oda', 2400.00),
('suit', 4, 'Oturma alanli kral dairesi', 4000.00);

INSERT INTO Oda (oda_no, kat, tip_id, durum) VALUES
('101', 1, 1, 'bos'),
('102', 1, 1, 'bos'),
('103', 1, 1, 'temizlikte'),
('201', 2, 2, 'bos'),
('202', 2, 2, 'bos'),
('203', 2, 2, 'bakimda'),
('301', 3, 3, 'bos'),
('302', 3, 3, 'bos');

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

INSERT INTO Misafir (ad, soyad, kimlik_no, telefon, eposta, dogum_tarihi) VALUES
('Can', 'Ozturk', '10000000001', '05321112233', 'can.ozturk@example.com', '1994-05-14'),
('Zeynep', 'Aydin', '10000000002', '05332223344', 'zeynep.aydin@example.com', '1996-11-02'),
('Emre', 'Arslan', '10000000003', '05343334455', 'emre.arslan@example.com', '1990-02-23'),
('Selin', 'Koc', '10000000004', '05354445566', 'selin.koc@example.com', '1998-07-19'),
('Burak', 'Yildiz', '10000000005', '05365556677', 'burak.yildiz@example.com', '1988-09-30');

INSERT INTO Kullanici (kullanici_adi, sifre_hash, rol, misafir_id, personel_id) VALUES
('yonetici', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'yonetici', NULL, 1),
('resepsiyon1', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'resepsiyon', NULL, 2),
('can.ozturk', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'misafir', 1, NULL),
('zeynep.aydin', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5G5n5J5t5y5Q5q5q5q5q5q5q5q5q', 'misafir', 2, NULL);

INSERT INTO EkHizmet (hizmet_adi, birim_fiyat) VALUES
('Acik Bufe Kahvalti', 350.00),
('Spa ve Sauna', 750.00),
('Otopark', 200.00),
('Oda Servisi', 450.00),
('Havalimani Transferi', 1200.00);

INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum) VALUES
(1, 1, '2026-12-10', '2026-12-13', 2, 'tamamlandi'),
(2, 4, '2026-12-14', '2026-12-17', 2, 'onayli'),
(3, 7, '2026-12-20', '2026-12-24', 3, 'onayli'),
(4, 2, '2026-12-22', '2026-12-25', 1, 'beklemede'),
(5, 5, '2026-12-26', '2026-12-29', 2, 'iptal');

INSERT INTO Konaklama (rezervasyon_id, gercek_giris, gercek_cikis, personel_id) VALUES
(1, '2026-12-10 14:15:00', '2026-12-13 11:30:00', 2),
(2, '2026-12-14 15:00:00', NULL, 3);

INSERT INTO KonaklamaHizmeti (konaklama_id, hizmet_id, adet) VALUES
(1, 1, 3),
(1, 3, 3),
(2, 2, 1);

INSERT INTO Odeme (konaklama_id, tutar, odeme_turu) VALUES
(1, 6150.00, 'kart'),
(2, 2000.00, 'nakit');

INSERT INTO TemizlikKaydi (oda_id, personel_id, durum) VALUES
(3, 4, 'devam_ediyor'),
(1, 5, 'tamamlandi');
