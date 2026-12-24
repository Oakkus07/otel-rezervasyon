# Otel Rezervasyon ve Konaklama Yönetim Sistemi

Veritabanı Yönetim Sistemleri dersi kapsamında geliştirilen otel rezervasyon, konaklama, ödeme, temizlik ve raporlama yönetim sistemi.

## Proje Ekibi

- 455089 - Oğuzhan Akkuş (`Oakkus07`)
- 455085 - Furkan Ağır (`furka0909-prog`)

## Kullanılan Teknolojiler

- **Veritabanı:** MySQL 8 (InnoDB, utf8mb4_turkish_ci)
- **Backend:** Java 21, Spring Boot, JdbcTemplate, JWT, BCrypt, Swagger/OpenAPI
- **Frontend:** React 18, TypeScript, Vite, Tailwind CSS

## Klasör Yapısı

```text
otel-rezervasyon/
├── Makefile
├── README.md
├── SPEC.md
├── database/
│   ├── 01_schema.sql
│   ├── 02_functions_procedures.sql
│   ├── 03_triggers.sql
│   ├── 04_views.sql
│   ├── 05_seed.sql
│   ├── reset_db.sh
│   └── tests/
│       ├── 10_schema_test.sql
│       ├── 20_trigger_test.sql
│       ├── 30_procedure_view_test.sql
│       └── 40_checkout_tx_test.sql
├── backend/
│   ├── pom.xml
│   └── src/
│       ├── main/java/com/otel/
│       │   ├── config/
│       │   ├── controller/
│       │   ├── dao/
│       │   ├── dto/
│       │   ├── entity/enums/
│       │   ├── exception/
│       │   ├── security/
│       │   └── service/
│       ├── main/resources/
│       └── test/java/com/otel/
│           ├── it/
│           └── unit/
├── frontend/
│   ├── package.json
│   ├── vite.config.ts
│   ├── tsconfig.json
│   ├── index.html
│   └── src/
│       ├── api/
│       ├── auth/
│       ├── components/
│       └── pages/
│           ├── auth/
│           ├── misafir/
│           ├── resepsiyon/
│           └── yonetici/
└── docs/
    ├── ER_DIYAGRAMI.md
    ├── OZET.md
    ├── PERFORMANS.md
    └── otel-api.postman_collection.json
```

## Öne Çıkan Özellikler

- **13 Tablo (3NF):** `OdaTipi`, `Oda`, `SezonFiyati`, `Misafir`, `Personel`, `Kullanici`, `Rezervasyon`, `Konaklama`, `EkHizmet`, `KonaklamaHizmeti`, `Odeme`, `TemizlikKaydi`, `IslemLog`.
- **Örnek Veri:** `database/05_seed.sql` ile **24 oda, 55 misafir ve 216 çakışmasız rezervasyon**.
- **10 Trigger:** Tarih çakışması engeli (`INSERT`/`UPDATE`), check-in'de `dolu` / check-out'ta `temizlikte` geçişleri ve `IslemLog` JSON denetim kayıtları.
- **Fonksiyon ve Saklı Yordamlar:** `fn_gecelik_fiyat`, `sp_bos_odalar`, `sp_konaklama_tutar`, `sp_aylik_rapor`, `sp_checkin`, `sp_checkout` (`TRANSACTION` + `ROLLBACK`).
- **4 View:** `v_oda_durum_ozeti`, `v_aktif_konaklamalar`, `v_rezervasyon_detay`, `v_konaklama_odeme_ozet`.
- **İndeksler:** 6 ek indeks ve `docs/PERFORMANS.md` içinde indeksli/indekssiz `EXPLAIN ANALYZE` karşılaştırması.

## Kurulum ve Çalıştırma

Veritabanını sıfırdan kurmak için:

```bash
bash database/reset_db.sh
```

SQL testlerini çalıştırmak için:

```bash
make db-test
```

Backend ve Frontend'i çalıştırmak için:

```bash
make be-run
make fe-install && make fe-dev
```

## Dokümantasyon

- [Sistem Özellikleri (SPEC.md)](SPEC.md)
- [Proje Özeti (docs/OZET.md)](docs/OZET.md)
- [ER Diyagramı ve 3NF (docs/ER_DIYAGRAMI.md)](docs/ER_DIYAGRAMI.md)
- [Performans ve ROLLBACK Kanıtı (docs/PERFORMANS.md)](docs/PERFORMANS.md)
- [Postman Koleksiyonu (docs/otel-api.postman_collection.json)](docs/otel-api.postman_collection.json)
