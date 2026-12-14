USE otel_db;

CREATE OR REPLACE VIEW v_oda_durum_ozeti AS
SELECT
    o.oda_id,
    o.oda_no,
    o.kat,
    o.durum,
    ot.tip_id,
    ot.tip_adi,
    ot.kapasite,
    ot.temel_fiyat
FROM Oda o
JOIN OdaTipi ot ON ot.tip_id = o.tip_id;

CREATE OR REPLACE VIEW v_aktif_konaklamalar AS
SELECT
    k.konaklama_id,
    r.rezervasyon_id,
    o.oda_no,
    ot.tip_adi,
    CONCAT(m.ad, ' ', m.soyad) AS misafir_ad_soyad,
    m.telefon,
    r.giris_tarihi,
    r.cikis_tarihi,
    k.gercek_giris,
    CONCAT(p.ad, ' ', p.soyad) AS personel_ad_soyad
FROM Konaklama k
JOIN Rezervasyon r ON r.rezervasyon_id = k.rezervasyon_id
JOIN Oda o ON o.oda_id = r.oda_id
JOIN OdaTipi ot ON ot.tip_id = o.tip_id
JOIN Misafir m ON m.misafir_id = r.misafir_id
JOIN Personel p ON p.personel_id = k.personel_id
WHERE k.gercek_cikis IS NULL;

CREATE OR REPLACE VIEW v_rezervasyon_detay AS
SELECT
    r.rezervasyon_id,
    r.durum,
    r.giris_tarihi,
    r.cikis_tarihi,
    DATEDIFF(r.cikis_tarihi, r.giris_tarihi) AS gece_sayisi,
    r.kisi_sayisi,
    m.misafir_id,
    CONCAT(m.ad, ' ', m.soyad) AS misafir_ad_soyad,
    m.eposta,
    o.oda_id,
    o.oda_no,
    ot.tip_adi,
    r.olusturma_tarihi
FROM Rezervasyon r
JOIN Misafir m ON m.misafir_id = r.misafir_id
JOIN Oda o ON o.oda_id = r.oda_id
JOIN OdaTipi ot ON ot.tip_id = o.tip_id;

CREATE OR REPLACE VIEW v_konaklama_odeme_ozet AS
SELECT
    k.konaklama_id,
    r.rezervasyon_id,
    o.oda_no,
    CONCAT(m.ad, ' ', m.soyad) AS misafir_ad_soyad,
    COALESCE(hizmet_toplam.ek_hizmet_tutari, 0.00) AS ek_hizmet_tutari,
    COALESCE(odeme_toplam.odenen_tutar, 0.00) AS odenen_tutar
FROM Konaklama k
JOIN Rezervasyon r ON r.rezervasyon_id = k.rezervasyon_id
JOIN Oda o ON o.oda_id = r.oda_id
JOIN Misafir m ON m.misafir_id = r.misafir_id
LEFT JOIN (
    SELECT
        kh.konaklama_id,
        SUM(kh.adet * eh.birim_fiyat) AS ek_hizmet_tutari
    FROM KonaklamaHizmeti kh
    JOIN EkHizmet eh ON eh.hizmet_id = kh.hizmet_id
    GROUP BY kh.konaklama_id
) hizmet_toplam ON hizmet_toplam.konaklama_id = k.konaklama_id
LEFT JOIN (
    SELECT
        od.konaklama_id,
        SUM(od.tutar) AS odenen_tutar
    FROM Odeme od
    GROUP BY od.konaklama_id
) odeme_toplam ON odeme_toplam.konaklama_id = k.konaklama_id;
