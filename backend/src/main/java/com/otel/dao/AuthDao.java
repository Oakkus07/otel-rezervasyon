package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.Map;
import java.util.Optional;

@Repository
public class AuthDao {
    private final JdbcTemplate jdbcTemplate;

    public AuthDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Optional<Map<String, Object>> findByKullaniciAdi(String kullaniciAdi) {
        var list = jdbcTemplate.queryForList(
                "SELECT kullanici_id, kullanici_adi, sifre_hash, rol, misafir_id, personel_id FROM Kullanici WHERE kullanici_adi = ?",
                kullaniciAdi
        );
        return list.stream().findFirst();
    }

    public Integer createMisafir(String ad, String soyad, String kimlikNo, String telefon, String eposta, String dogumTarihi) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(con -> {
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO Misafir (ad, soyad, kimlik_no, telefon, eposta, dogum_tarihi) VALUES (?, ?, ?, ?, ?, ?)",
                    Statement.RETURN_GENERATED_KEYS
            );
            ps.setString(1, ad);
            ps.setString(2, soyad);
            ps.setString(3, kimlikNo);
            ps.setString(4, telefon);
            ps.setString(5, eposta);
            ps.setDate(6, Date.valueOf(dogumTarihi));
            return ps;
        }, keyHolder);
        return keyHolder.getKey().intValue();
    }

    public Integer createKullaniciMisafir(String kullaniciAdi, String sifreHash, Integer misafirId) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(con -> {
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO Kullanici (kullanici_adi, sifre_hash, rol, misafir_id, personel_id) VALUES (?, ?, 'misafir', ?, NULL)",
                    Statement.RETURN_GENERATED_KEYS
            );
            ps.setString(1, kullaniciAdi);
            ps.setString(2, sifreHash);
            ps.setInt(3, misafirId);
            return ps;
        }, keyHolder);
        return keyHolder.getKey().intValue();
    }
}
