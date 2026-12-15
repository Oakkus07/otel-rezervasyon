USE otel_db;

SELECT fn_gecelik_fiyat(1, '2026-07-15') AS yaz_standart_fiyat;
SELECT fn_gecelik_fiyat(1, '2026-12-15') AS kis_standart_fiyat;

CALL sp_bos_odalar('2026-12-20', '2026-12-23', NULL);
CALL sp_bos_odalar('2026-12-20', '2026-12-23', 1);

CALL sp_konaklama_tutar(1);
CALL sp_aylik_rapor(2026, 12);

SELECT * FROM v_oda_durum_ozeti;
SELECT * FROM v_aktif_konaklamalar;
SELECT * FROM v_rezervasyon_detay;
SELECT * FROM v_konaklama_odeme_ozet;
