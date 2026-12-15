USE otel_db;

INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum)
VALUES (1, 2, '2027-02-10', '2027-02-13', 2, 'onayli');
SET @tx_rez_id = LAST_INSERT_ID();

CALL sp_checkin(@tx_rez_id, 2);

SELECT konaklama_id INTO @tx_kon_id
FROM Konaklama
WHERE rezervasyon_id = @tx_rez_id;

SELECT oda_no, durum FROM Oda WHERE oda_id = 2;

INSERT INTO KonaklamaHizmeti (konaklama_id, hizmet_id, adet) VALUES (@tx_kon_id, 1, 2);
CALL sp_konaklama_tutar(@tx_kon_id);

CALL sp_checkout(@tx_kon_id, 5200.00, 'kart');

SELECT oda_no, durum FROM Oda WHERE oda_id = 2;
SELECT durum FROM Rezervasyon WHERE rezervasyon_id = @tx_rez_id;
SELECT konaklama_id, gercek_giris, gercek_cikis FROM Konaklama WHERE konaklama_id = @tx_kon_id;
SELECT odeme_id, tutar, odeme_turu FROM Odeme WHERE konaklama_id = @tx_kon_id;
