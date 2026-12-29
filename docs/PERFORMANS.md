# İndeks ve Performans Analizi (`EXPLAIN ANALYZE`)

## Tanımlanan İndeksler (`database/01_schema.sql`)

| İndeks Adı | Tablo | Sütunlar | Kullanım Amacı |
| --- | --- | --- | --- |
| `idx_rez_oda_tarih` | `Rezervasyon` | `(oda_id, giris_tarihi, cikis_tarihi)` | Çakışma triggerı ve oda bazlı müsaitlik sorguları |
| `idx_rez_tarih` | `Rezervasyon` | `(giris_tarihi, cikis_tarihi)` | Tarih aralığı bazlı boş oda araması |
| `idx_rez_misafir` | `Rezervasyon` | `(misafir_id, durum)` | Misafirin aktif/geçmiş rezervasyonları |
| `idx_sezon_tip_tarih` | `SezonFiyati` | `(tip_id, baslangic, bitis)` | `fn_gecelik_fiyat` sezon fiyatı sorguları |
| `idx_tem_oda_tarih` | `TemizlikKaydi` | `(oda_id, tarih)` | Oda temizlik geçmişi sorguları |
| `idx_log_tablo_zaman` | `IslemLog` | `(tablo_adi, islem_zamani)` | Yönetici denetim günlüğü filtreleme |

## İndeksli vs. İndekssiz Sorgu Karşılaştırması

MySQL Workbench veya CLI üzerinden aşağıdaki komutlarla canlı karşılaştırma yapılır:

```sql
USE otel_db;

EXPLAIN ANALYZE
SELECT *
FROM Rezervasyon
WHERE oda_id = 5
  AND durum IN ('beklemede', 'onayli')
  AND NOT (cikis_tarihi <= '2026-07-10' OR giris_tarihi >= '2026-07-15');

EXPLAIN ANALYZE
SELECT *
FROM Rezervasyon IGNORE INDEX (idx_rez_oda_tarih, idx_rez_tarih)
WHERE oda_id = 5
  AND durum IN ('beklemede', 'onayli')
  AND NOT (cikis_tarihi <= '2026-07-10' OR giris_tarihi >= '2026-07-15');
```

## Beklenen Plan Farkı
- **İndeksli sorgu:** `idx_rez_oda_tarih` üzerinden **index range scan** (`key: idx_rez_oda_tarih`) yaparak yalnızca ilgili oda ve tarih penceresindeki satırları okur.
- **İndekssiz sorgu (`IGNORE INDEX`):** Tüm tabloyu tarayan **table scan** yapar; rezervasyon sayısı arttıkça (ör. 216 → 100.000+ satır) okunan satır sayısı ve süre doğrusal olarak büyür.
