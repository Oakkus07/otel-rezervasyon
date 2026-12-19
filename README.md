# Otel Rezervasyon ve Konaklama Yönetim Sistemi

Veritabanı Yönetim Sistemleri dersi kapsamında geliştirilen otel rezervasyon, konaklama, ödeme ve personel takip sistemi.

## Proje Ekibi

- 455089 - Oğuzhan Akkuş
- 455085 - Furkan Ağır

## Kullanılan Teknolojiler

- **Veritabanı:** MySQL 8 (InnoDB, utf8mb4_turkish_ci)
- **Backend:** Java, Spring Boot
- **Frontend:** React, TypeScript

## Klasör Yapısı

```text
otel-rezervasyon/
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
│   ├── src/main/java/com/otel/
│   │   ├── config/
│   │   ├── controller/
│   │   │   └── admin/
│   │   ├── dao/
│   │   ├── dto/
│   │   ├── entity/enums/
│   │   ├── exception/
│   │   ├── security/
│   │   └── service/
│   │       └── admin/
│   └── src/test/java/com/otel/
│       ├── it/
│       └── unit/
├── frontend/
│   ├── package.json
│   ├── vite.config.ts
│   ├── tsconfig.json
│   ├── index.html
│   └── src/
│       ├── index.css
│       ├── main.tsx
│       ├── api/
│       ├── auth/
│       └── components/
└── docs/           (geliştirme aşamasında)
```

## Veritabanı Tasarımı

Sistemde temel olarak 13 tablo yer almaktadır:

| Tablo | Açıklama |
| :--- | :--- |
| `OdaTipi` | Oda tipleri (standart, deluxe, suit), kapasite ve temel fiyat |
| `Oda` | Oda numarası, kat, tip ve durum (`bos`, `dolu`, `temizlikte`, `bakimda`) |
| `SezonFiyati` | Oda tipine ve tarih aralığına göre gecelik sezon fiyatları |
| `Misafir` | Misafir kimlik, iletişim ve doğum tarihi bilgileri |
| `Personel` | Resepsiyon, kat görevlisi ve yönetici kayıtları |
| `Kullanici` | Sisteme giriş bilgileri ve rol (`misafir`, `resepsiyon`, `yonetici`) |
| `Rezervasyon` | Misafir rezervasyonları, tarih aralığı ve durum takibi |
| `Konaklama` | Check-in / check-out zamanları ve işlemi yapan personel |
| `EkHizmet` | Kahvaltı, spa, otopark gibi ek hizmet tanımları |
| `KonaklamaHizmeti` | Konaklama sırasında alınan ek hizmetler |
| `Odeme` | Konaklamaya ait nakit veya kart ödemeleri |
| `TemizlikKaydi` | Odaların temizlik geçmişi ve durumu |
| `IslemLog` | Rezervasyon ve ödeme değişikliklerinin JSON formatında logları |

## Test Çalıştırma Komutları

```bash
mysql -u root -p < database/tests/10_schema_test.sql
mysql -u root -p < database/tests/20_trigger_test.sql
mysql -u root -p < database/tests/30_procedure_view_test.sql
mysql -u root -p < database/tests/40_checkout_tx_test.sql
```
