package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.sql.Date;
import java.util.List;
import java.util.Map;

@Repository
public class AdminDao {
    private final JdbcTemplate jdbcTemplate;

    public AdminDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Map<String, Object>> odaTipleri() {
        return jdbcTemplate.queryForList("SELECT * FROM OdaTipi ORDER BY tip_id");
    }

    public void odaTipiEkle(String tipAdi, int kapasite, String aciklama, BigDecimal temelFiyat) {
        jdbcTemplate.update(
                "INSERT INTO OdaTipi (tip_adi, kapasite, aciklama, temel_fiyat) VALUES (?, ?, ?, ?)",
                tipAdi, kapasite, aciklama, temelFiyat
        );
    }

    public int odaTipiSil(Integer tipId) {
        return jdbcTemplate.update("DELETE FROM OdaTipi WHERE tip_id = ?", tipId);
    }

    public List<Map<String, Object>> odalar() {
        return jdbcTemplate.queryForList("SELECT * FROM v_oda_durum_ozeti ORDER BY oda_no");
    }

    public void odaEkle(String odaNo, int kat, Integer tipId) {
        jdbcTemplate.update(
                "INSERT INTO Oda (oda_no, kat, tip_id, durum) VALUES (?, ?, ?, 'bos')",
                odaNo, kat, tipId
        );
    }

    public int odaSil(Integer odaId) {
        return jdbcTemplate.update("DELETE FROM Oda WHERE oda_id = ?", odaId);
    }

    public List<Map<String, Object>> sezonFiyatlari() {
        return jdbcTemplate.queryForList(
                "SELECT s.*, ot.tip_adi FROM SezonFiyati s JOIN OdaTipi ot ON ot.tip_id = s.tip_id ORDER BY s.baslangic DESC"
        );
    }

    public void sezonFiyatiEkle(Integer tipId, String baslangic, String bitis, BigDecimal gecelikFiyat) {
        jdbcTemplate.update(
                "INSERT INTO SezonFiyati (tip_id, baslangic, bitis, gecelik_fiyat) VALUES (?, ?, ?, ?)",
                tipId, Date.valueOf(baslangic), Date.valueOf(bitis), gecelikFiyat
        );
    }

    public int sezonFiyatiSil(Integer sezonId) {
        return jdbcTemplate.update("DELETE FROM SezonFiyati WHERE sezon_id = ?", sezonId);
    }

    public List<Map<String, Object>> ekHizmetler() {
        return jdbcTemplate.queryForList("SELECT * FROM EkHizmet ORDER BY hizmet_id");
    }

    public void ekHizmetEkle(String hizmetAdi, BigDecimal birimFiyat) {
        jdbcTemplate.update(
                "INSERT INTO EkHizmet (hizmet_adi, birim_fiyat) VALUES (?, ?)",
                hizmetAdi, birimFiyat
        );
    }

    public int ekHizmetSil(Integer hizmetId) {
        return jdbcTemplate.update("DELETE FROM EkHizmet WHERE hizmet_id = ?", hizmetId);
    }

    public List<Map<String, Object>> personeller() {
        return jdbcTemplate.queryForList("SELECT * FROM Personel ORDER BY personel_id");
    }

    public void personelEkle(String ad, String soyad, String gorev, String iseGirisTarihi) {
        jdbcTemplate.update(
                "INSERT INTO Personel (ad, soyad, gorev, ise_giris_tarihi) VALUES (?, ?, ?, ?)",
                ad, soyad, gorev, Date.valueOf(iseGirisTarihi)
        );
    }

    public int personelSil(Integer personelId) {
        return jdbcTemplate.update("DELETE FROM Personel WHERE personel_id = ?", personelId);
    }
}
