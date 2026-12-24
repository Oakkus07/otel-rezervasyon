# Sistem Özellikleri (SPEC)

## 1. Kapsam
Otel Rezervasyon ve Konaklama Yönetim Sistemi, bir otelin oda, sezon fiyatı, misafir, rezervasyon, konaklama, ek hizmet, ödeme, temizlik ve raporlama süreçlerini yönetir.

## 2. Veritabanı Gereksinimleri
- En az 3NF seviyesinde tasarlanmış 13 ilişkisel tablo (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `NOT NULL`).
- En az 20 oda, 50 misafir ve 200 rezervasyon (`database/05_seed.sql`: 24 oda, 55 misafir, 216 çakışmasız rezervasyon).
- Tarih çakışması engeli, check-in/check-out oda durumu geçişleri ve `IslemLog` kayıtları için 10 tetikleyici (`database/03_triggers.sql`).
- `fn_gecelik_fiyat`, `sp_bos_odalar`, `sp_konaklama_tutar`, `sp_aylik_rapor`, `sp_checkin`, `sp_checkout` (`database/02_functions_procedures.sql`).
- 4 görünüm (`v_oda_durum_ozeti`, `v_aktif_konaklamalar`, `v_rezervasyon_detay`, `v_konaklama_odeme_ozet`).
- `sp_checkout` işlemi `START TRANSACTION` / `ROLLBACK` ile korunur.
- Performans için 6 ek indeks tanımlıdır (`docs/PERFORMANS.md`).

## 3. REST API Uç Noktaları
- **Kimlik Doğrulama:** `POST /api/auth/login`, `POST /api/auth/register`
- **Müsaitlik:** `GET /api/musaitlik?giris=&cikis=&tipId=`
- **Misafir:** `POST /api/rezervasyonlar`, `GET /api/rezervasyonlar/benim`, `PATCH /api/rezervasyonlar/{id}/iptal`
- **Resepsiyon & Konaklama:** `GET /api/resepsiyon/rezervasyonlar`, `PATCH /api/resepsiyon/rezervasyonlar/{id}/onayla`, `GET /api/resepsiyon/odalar`, `PATCH /api/resepsiyon/odalar/{id}/durum`, `GET /api/konaklama/aktif`, `GET /api/konaklama/{id}/hesap`, `POST /api/konaklama/{id}/hizmet`, `POST /api/konaklama/checkin`, `POST /api/konaklama/{id}/checkout`
- **Temizlik:** `GET /api/temizlik`, `POST /api/temizlik`, `PATCH /api/temizlik/{id}`
- **Yönetici:** `/api/admin/oda-tipleri`, `/api/admin/odalar`, `/api/admin/sezon-fiyatlari`, `/api/admin/ek-hizmetler`, `/api/admin/personel`, `GET /api/admin/rapor`, `GET /api/admin/loglar`

## 4. Güvenlik ve Hata Yönetimi
- Şifreler BCrypt ile hash'lenir, oturumlar stateless JWT ile doğrulanır.
- Rol tabanlı yetkilendirme: `misafir`, `resepsiyon`, `yonetici`.
- MySQL `SQLSTATE '45000'` ve `1062`/`1451` hataları `SqlErrorTranslator` ile anlamlı HTTP yanıtlarına çevrilir.
