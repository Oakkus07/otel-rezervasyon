USE otel_db;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'otel_db'
ORDER BY table_name;

SELECT index_name, table_name, column_name
FROM information_schema.statistics
WHERE table_schema = 'otel_db'
  AND index_name LIKE 'idx_%'
ORDER BY table_name, index_name, seq_in_index;

SELECT COUNT(*) AS oda_tipi_sayisi FROM OdaTipi;
SELECT COUNT(*) AS oda_sayisi FROM Oda;
SELECT COUNT(*) AS misafir_sayisi FROM Misafir;
SELECT COUNT(*) AS personel_sayisi FROM Personel;
SELECT COUNT(*) AS rezervasyon_sayisi FROM Rezervasyon;
