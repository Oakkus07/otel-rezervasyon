
DROP DATABASE IF EXISTS otel_db;   
CREATE DATABASE otel_db CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE otel_db;


CREATE TABLE OdaTipi (
    tip_id       INT AUTO_INCREMENT PRIMARY KEY,
    tip_adi      VARCHAR(30)      NOT NULL UNIQUE,
    kapasite     TINYINT UNSIGNED NOT NULL,
    aciklama     VARCHAR(255),
    temel_fiyat  DECIMAL(10,2)    NOT NULL,
    CONSTRAINT ck_tip_kapasite CHECK (kapasite > 0),
    CONSTRAINT ck_tip_fiyat    CHECK (temel_fiyat >= 0)
) ENGINE=InnoDB;


CREATE TABLE Oda (
    oda_id  INT AUTO_INCREMENT PRIMARY KEY,
    oda_no  VARCHAR(10) NOT NULL UNIQUE,
    kat     TINYINT     NOT NULL,
    tip_id  INT         NOT NULL,
    durum   ENUM('bos','dolu','temizlikte','bakimda') NOT NULL DEFAULT 'bos',
    CONSTRAINT fk_oda_tip FOREIGN KEY (tip_id) REFERENCES OdaTipi (tip_id),
    CONSTRAINT ck_oda_kat CHECK (kat >= 0)
) ENGINE=InnoDB;


CREATE TABLE SezonFiyati (
    sezon_id       INT AUTO_INCREMENT PRIMARY KEY,
    tip_id         INT           NOT NULL,
    baslangic      DATE          NOT NULL,
    bitis          DATE          NOT NULL,
    gecelik_fiyat  DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_sezon_tip   FOREIGN KEY (tip_id) REFERENCES OdaTipi (tip_id),
    CONSTRAINT ck_sezon_tarih CHECK (bitis >= baslangic),
    CONSTRAINT ck_sezon_fiyat CHECK (gecelik_fiyat > 0)
) ENGINE=InnoDB;


CREATE TABLE Misafir (
    misafir_id    INT AUTO_INCREMENT PRIMARY KEY,
    ad            VARCHAR(50)  NOT NULL,
    soyad         VARCHAR(50)  NOT NULL,
    kimlik_no     VARCHAR(20)  NOT NULL UNIQUE,  
    telefon       VARCHAR(20),
    eposta        VARCHAR(100) NOT NULL,
    dogum_tarihi  DATE         NOT NULL,
    CONSTRAINT uq_misafir_eposta UNIQUE (eposta)
) ENGINE=InnoDB;


CREATE TABLE Personel (
    personel_id       INT AUTO_INCREMENT PRIMARY KEY,
    ad                VARCHAR(50) NOT NULL,
    soyad             VARCHAR(50) NOT NULL,
    gorev             ENUM('resepsiyon','kat_gorevlisi','yonetici') NOT NULL,
    ise_giris_tarihi  DATE        NOT NULL
) ENGINE=InnoDB;

-
CREATE TABLE Kullanici (
    kullanici_id   INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_adi  VARCHAR(100) NOT NULL UNIQUE,  
    sifre_hash     VARCHAR(255) NOT NULL,          
    rol            ENUM('misafir','resepsiyon','yonetici') NOT NULL,
    misafir_id     INT NULL UNIQUE,
    personel_id    INT NULL UNIQUE,
    CONSTRAINT fk_kul_misafir  FOREIGN KEY (misafir_id)  REFERENCES Misafir (misafir_id),
    CONSTRAINT fk_kul_personel FOREIGN KEY (personel_id) REFERENCES Personel (personel_id),
    CONSTRAINT ck_kul_iliski CHECK (
           (rol = 'misafir' AND misafir_id IS NOT NULL AND personel_id IS NULL)
        OR (rol IN ('resepsiyon','yonetici') AND personel_id IS NOT NULL AND misafir_id IS NULL)
    )
) ENGINE=InnoDB;


CREATE TABLE Rezervasyon (
    rezervasyon_id    INT AUTO_INCREMENT PRIMARY KEY,
    misafir_id        INT              NOT NULL,
    oda_id            INT              NOT NULL,
    giris_tarihi      DATE             NOT NULL,
    cikis_tarihi      DATE             NOT NULL,
    kisi_sayisi       TINYINT UNSIGNED NOT NULL,
    durum             ENUM('beklemede','onayli','iptal','tamamlandi') NOT NULL DEFAULT 'beklemede',
    olusturma_tarihi  DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_rez_misafir FOREIGN KEY (misafir_id) REFERENCES Misafir (misafir_id),
    CONSTRAINT fk_rez_oda     FOREIGN KEY (oda_id)     REFERENCES Oda (oda_id),
    CONSTRAINT ck_rez_tarih   CHECK (cikis_tarihi > giris_tarihi),
    CONSTRAINT ck_rez_kisi    CHECK (kisi_sayisi > 0)
) ENGINE=InnoDB;


CREATE TABLE Konaklama (
    konaklama_id    INT AUTO_INCREMENT PRIMARY KEY,
    rezervasyon_id  INT      NOT NULL UNIQUE,
    gercek_giris    DATETIME NOT NULL,
    gercek_cikis    DATETIME NULL,
    personel_id     INT      NOT NULL,              -- işlemi yapan resepsiyon personeli
    CONSTRAINT fk_kon_rez      FOREIGN KEY (rezervasyon_id) REFERENCES Rezervasyon (rezervasyon_id),
    CONSTRAINT fk_kon_personel FOREIGN KEY (personel_id)    REFERENCES Personel (personel_id),
    CONSTRAINT ck_kon_zaman    CHECK (gercek_cikis IS NULL OR gercek_cikis >= gercek_giris)
) ENGINE=InnoDB;


CREATE TABLE EkHizmet (
    hizmet_id    INT AUTO_INCREMENT PRIMARY KEY,
    hizmet_adi   VARCHAR(60)    NOT NULL UNIQUE,
    birim_fiyat  DECIMAL(10,2)  NOT NULL,
    CONSTRAINT ck_hizmet_fiyat CHECK (birim_fiyat >= 0)
) ENGINE=InnoDB;


CREATE TABLE KonaklamaHizmeti (
    kh_id         INT AUTO_INCREMENT PRIMARY KEY,
    konaklama_id  INT      NOT NULL,
    hizmet_id     INT      NOT NULL,
    adet          INT      NOT NULL DEFAULT 1,
    tarih         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_kh_konaklama FOREIGN KEY (konaklama_id) REFERENCES Konaklama (konaklama_id),
    CONSTRAINT fk_kh_hizmet    FOREIGN KEY (hizmet_id)    REFERENCES EkHizmet (hizmet_id),
    CONSTRAINT ck_kh_adet      CHECK (adet > 0)
) ENGINE=InnoDB;


    odeme_id      INT AUTO_INCREMENT PRIMARY KEY,
    konaklama_id  INT           NOT NULL,
    tutar         DECIMAL(10,2) NOT NULL,
    odeme_turu    ENUM('nakit','kart') NOT NULL,
    tarih         DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_odeme_konaklama FOREIGN KEY (konaklama_id) REFERENCES Konaklama (konaklama_id),
    CONSTRAINT ck_odeme_tutar     CHECK (tutar > 0)
) ENGINE=InnoDB;


CREATE TABLE TemizlikKaydi (
    temizlik_id  INT AUTO_INCREMENT PRIMARY KEY,
    oda_id       INT      NOT NULL,
    personel_id  INT      NOT NULL,
    tarih        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    durum        ENUM('bekliyor','devam_ediyor','tamamlandi') NOT NULL DEFAULT 'bekliyor',
    CONSTRAINT fk_tem_oda      FOREIGN KEY (oda_id)      REFERENCES Oda (oda_id),
    CONSTRAINT fk_tem_personel FOREIGN KEY (personel_id) REFERENCES Personel (personel_id)
) ENGINE=InnoDB;


CREATE TABLE IslemLog (
    log_id        BIGINT AUTO_INCREMENT PRIMARY KEY,
    tablo_adi     VARCHAR(50)  NOT NULL,
    islem_turu    ENUM('INSERT','UPDATE','DELETE') NOT NULL,
    kayit_id      INT          NOT NULL,
    eski_deger    JSON NULL,
    yeni_deger    JSON NULL,
    islem_zamani  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


CREATE INDEX idx_rez_oda_tarih   ON Rezervasyon (oda_id, giris_tarihi, cikis_tarihi);


CREATE INDEX idx_rez_tarih       ON Rezervasyon (giris_tarihi, cikis_tarihi);


CREATE INDEX idx_rez_misafir     ON Rezervasyon (misafir_id, durum);

CREATE INDEX idx_sezon_tip_tarih ON SezonFiyati (tip_id, baslangic, bitis);


CREATE INDEX idx_tem_oda_tarih   ON TemizlikKaydi (oda_id, tarih);


CREATE INDEX idx_log_tablo_zaman ON IslemLog (tablo_adi, islem_zamani);
