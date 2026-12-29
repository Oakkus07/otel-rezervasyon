# ER Diyagramı — Otel Rezervasyon ve Konaklama Yönetim Sistemi

Veritabanı **MySQL 8 (InnoDB, utf8mb4_turkish_ci)** üzerinde **3NF** kurallarına uygun **13 tablo** içerir.

```mermaid
erDiagram
    OdaTipi ||--o{ Oda : "tip_id"
    OdaTipi ||--o{ SezonFiyati : "tip_id"
    Oda ||--o{ Rezervasyon : "oda_id"
    Oda ||--o{ TemizlikKaydi : "oda_id"
    Misafir ||--o{ Rezervasyon : "misafir_id"
    Misafir |o--o| Kullanici : "misafir_id"
    Personel |o--o| Kullanici : "personel_id"
    Personel ||--o{ Konaklama : "personel_id"
    Personel ||--o{ TemizlikKaydi : "personel_id"
    Rezervasyon ||--o| Konaklama : "rezervasyon_id"
    Konaklama ||--o{ KonaklamaHizmeti : "konaklama_id"
    EkHizmet ||--o{ KonaklamaHizmeti : "hizmet_id"
    Konaklama ||--o{ Odeme : "konaklama_id"

    OdaTipi {
        int tip_id PK
        varchar tip_adi UK
        tinyint kapasite
        decimal temel_fiyat
    }
    Oda {
        int oda_id PK
        varchar oda_no UK
        tinyint kat
        int tip_id FK
        enum durum
    }
    SezonFiyati {
        int sezon_id PK
        int tip_id FK
        date baslangic
        date bitis
        decimal gecelik_fiyat
    }
    Misafir {
        int misafir_id PK
        varchar ad
        varchar soyad
        varchar kimlik_no UK
        varchar eposta UK
        date dogum_tarihi
    }
    Personel {
        int personel_id PK
        varchar ad
        varchar soyad
        enum gorev
        date ise_giris_tarihi
    }
    Kullanici {
        int kullanici_id PK
        varchar kullanici_adi UK
        varchar sifre_hash
        enum rol
        int misafir_id FK
        int personel_id FK
    }
    Rezervasyon {
        int rezervasyon_id PK
        int misafir_id FK
        int oda_id FK
        date giris_tarihi
        date cikis_tarihi
        tinyint kisi_sayisi
        enum durum
    }
    Konaklama {
        int konaklama_id PK
        int rezervasyon_id FK
        datetime gercek_giris
        datetime gercek_cikis
        int personel_id FK
    }
    EkHizmet {
        int hizmet_id PK
        varchar hizmet_adi UK
        decimal birim_fiyat
    }
    KonaklamaHizmeti {
        int kh_id PK
        int konaklama_id FK
        int hizmet_id FK
        int adet
        datetime tarih
    }
    Odeme {
        int odeme_id PK
        int konaklama_id FK
        decimal tutar
        enum odeme_turu
        datetime tarih
    }
    TemizlikKaydi {
        int temizlik_id PK
        int oda_id FK
        int personel_id FK
        datetime tarih
        enum durum
    }
    IslemLog {
        bigint log_id PK
        varchar tablo_adi
        enum islem_turu
        int kayit_id
        json eski_deger
        json yeni_deger
        datetime islem_zamani
    }
```

## Önemli Kısıtlar
- `Kullanici.ck_kul_iliski`: `misafir` rolünde yalnızca `misafir_id`, `resepsiyon` veya `yonetici` rolünde yalnızca `personel_id` dolu olabilir (XOR).
- `Rezervasyon`: `cikis_tarihi > giris_tarihi` ve `kisi_sayisi > 0`; ayrıca `BEFORE INSERT` / `BEFORE UPDATE` triggerları tarih çakışmasını `SQLSTATE '45000'` ile engeller.
- `IslemLog`: `Rezervasyon` ve `Odeme` üzerindeki tüm `INSERT` / `UPDATE` / `DELETE` işlemleri trigger tarafından JSON formatında kaydedilir.
