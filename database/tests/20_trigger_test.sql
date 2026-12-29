USE otel_db;

INSERT INTO OdaTipi (tip_adi, kapasite, aciklama, temel_fiyat)
VALUES ('TestTipi', 2, 'Trigger test oda tipi', 1000.00);

SET @v_test_tip_id = LAST_INSERT_ID();

INSERT INTO Oda (oda_no, kat, tip_id, durum)
VALUES ('T99', 9, @v_test_tip_id, 'bos');

SET @v_test_oda_id = LAST_INSERT_ID();

INSERT INTO Misafir (ad, soyad, kimlik_no, telefon, eposta, dogum_tarihi)
VALUES ('Trigger', 'Test', '99999999998', '05009999998', 'trigger_test@otel.com', '1995-01-01');

SET @v_test_misafir_id = LAST_INSERT_ID();

INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@v_test_misafir_id, @v_test_oda_id, '2028-05-10', '2028-05-15', 2, 'onayli');

SET @v_test_rez_id = LAST_INSERT_ID();

INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (@v_test_misafir_id, @v_test_oda_id, '2028-05-12', '2028-05-18', 2, 'beklemede');

SELECT log_id, tablo_adi, islem_turu, kayit_id, yeni_deger
FROM IslemLog
WHERE tablo_adi = 'Rezervasyon' AND kayit_id = @v_test_rez_id;

DELETE FROM Rezervasyon WHERE rezervasyon_id = @v_test_rez_id;
DELETE FROM Misafir WHERE misafir_id = @v_test_misafir_id;
DELETE FROM Oda WHERE oda_id = @v_test_oda_id;
DELETE FROM OdaTipi WHERE tip_id = @v_test_tip_id;
