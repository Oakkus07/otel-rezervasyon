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
│       └── 20_trigger_test.sql
├── backend/        (geliştirme aşamasında)
├── frontend/       (geliştirme aşamasında)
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

## Kurulum ve Çalıştırma

Veritabanı şemasını, fonksiyon ve prosedürleri, tetikleyicileri, görünümleri ve örnek verileri sırasıyla yüklemek için:

```bash
mysql -u root -p < database/01_schema.sql
mysql -u root -p < database/02_functions_procedures.sql
mysql -u root -p < database/03_triggers.sql
mysql -u root -p < database/04_views.sql
mysql -u root -p < database/05_seed.sql
```

Veya tüm veritabanını tek komutla sıfırlayıp kurmak için:

```bash
bash database/reset_db.sh
```

Şema ve tetikleyici testlerini çalıştırmak için:

```bash
mysql -u root -p < database/tests/10_schema_test.sql
mysql -u root -p < database/tests/20_trigger_test.sql
```
