USE otel_db;


INSERT INTO OdaTipi (tip_adi, kapasite, aciklama, temel_fiyat)
VALUES ('standart', 2, 'Test oda tipi', 1000.00);
SET @tip = LAST_INSERT_ID();

INSERT INTO Oda (oda_no, kat, tip_id) VALUES ('101', 1, @tip);
SET @oda = LAST_INSERT_ID();

INSERT INTO Misafir (ad, soyad, kimlik_no, telefon, eposta, dogum_tarihi)
VALUES ('Test', 'Misafir', 'TEST-0001', '5550000000', 'test@example.com', '2000-01-01');
SET @misafir = LAST_INSERT_ID();

INSERT INTO Personel (ad, soyad, gorev, ise_giris_tarihi)
VALUES ('Test', 'Resepsiyon', 'resepsiyon', '2024-01-01');
SET @personel = LAST_INSERT_ID();


INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@misafir, @oda, '2027-01-10', '2027-01-15', 2, 'onayli');
SET @rez1 = LAST_INSERT_ID();


INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@misafir, @oda, '2027-01-12', '2027-01-17', 2, 'onayli');


INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@misafir, @oda, '2027-01-08', '2027-01-20', 2, 'onayli');


INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@misafir, @oda, '2027-01-15', '2027-01-18', 2, 'onayli');
SET @rez3 = LAST_INSERT_ID();


INSERT INTO Konaklama (rezervasyon_id, gercek_giris, personel_id)
VALUES (@rez1, NOW(), @personel);
SET @kon1 = LAST_INSERT_ID();

SELECT oda_no, durum FROM Oda WHERE oda_id = @oda;     


UPDATE Konaklama SET gercek_cikis = NOW() WHERE konaklama_id = @kon1;

SELECT oda_no, durum FROM Oda WHERE oda_id = @oda;      


UPDATE Rezervasyon SET durum = 'iptal' WHERE rezervasyon_id = @rez3;


INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@misafir, @oda, '2027-01-16', '2027-01-19', 2, 'onayli');


INSERT INTO Odeme (konaklama_id, tutar, odeme_turu) VALUES (@kon1, 5000.00, 'kart');


SELECT log_id, tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger, islem_zamani
  FROM IslemLog
 ORDER BY log_id;
