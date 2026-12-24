# Proje Özeti

## Amaç
Otel Rezervasyon ve Konaklama Yönetim Sistemi, ilişkisel veritabanı tasarımı (3NF), tetikleyiciler, saklı yordamlar, görünümler, transaction yönetimi ve indeksleme kavramlarını Java Spring Boot + React + MySQL üzerinde uçtan uca uygulamak için geliştirilmiştir.

## Katmanlı Mimari
- **Veritabanı (`database/`):** 13 tablo, 6 indeks, 10 tetikleyici, 1 fonksiyon, 5 saklı yordam, 4 görünüm, 24 oda / 55 misafir / 216 rezervasyonluk örnek veri ve 4 SQL test dosyası.
- **Backend (`backend/`):** Controller -> Service -> DAO katmanlı yapı, JWT + BCrypt, OpenAPI/Swagger, `SqlErrorTranslator`, birim ve entegrasyon testleri.
- **Frontend (`frontend/`):** React 18 + TypeScript + Vite + Tailwind CSS; misafir, resepsiyon ve yönetici ekranları.
- **Dokümantasyon (`docs/`):** ER diyagramı ve 3NF özeti (`ER_DIYAGRAMI.md`), performans raporu (`PERFORMANS.md`), mimari özet (`OZET.md`) ve Postman koleksiyonu (`otel-api.postman_collection.json`).

## Ekip Katkı Dağılımı
- **Oğuzhan Akkuş (`Oakkus07`):** Veritabanı şeması, fonksiyon/yordam/tetikleyiciler, `reset_db.sh`, `20_trigger_test.sql`, backend çekirdek/güvenlik/Auth/Müsaitlik/Rezervasyon/Konaklama/Resepsiyon modülleri ve `it/` testleri, frontend kurulumu + auth/misafir/resepsiyon sayfaları, `SPEC.md`, `Makefile`, `docs/OZET.md`, `README.md`.
- **Furkan Ağır (`furka0909-prog`):** Görünümler (`04_views.sql`), genişletilmiş örnek veri (`05_seed.sql`), SQL testleri (`10`, `30`, `40`), backend yönetici/rapor/temizlik modülleri ve `unit/` testleri, frontend yönetici/rapor/log sayfaları, `docs/ER_DIYAGRAMI.md`, `docs/PERFORMANS.md`, `docs/otel-api.postman_collection.json`.
