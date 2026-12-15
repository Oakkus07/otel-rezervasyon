package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Repository
public class RezervasyonDao {
    private final JdbcTemplate jdbcTemplate;

    public RezervasyonDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Integer olustur(Integer misafirId, Integer odaId, String girisTarihi, String cikisTarihi, int kisiSayisi) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(con -> {
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO Rezervasyon (misafir_id, oda_id, giris_tarihi, cikis_tarihi, kisi_sayisi, durum) VALUES (?, ?, ?, ?, ?, 'beklemede')",
                    Statement.RETURN_GENERATED_KEYS
            );
            ps.setInt(1, misafirId);
            ps.setInt(2, odaId);
            ps.setDate(3, Date.valueOf(girisTarihi));
            ps.setDate(4, Date.valueOf(cikisTarihi));
            ps.setInt(5, kisiSayisi);
            return ps;
        }, keyHolder);
        return keyHolder.getKey().intValue();
    }

    public List<Map<String, Object>> misafirRezervasyonlari(Integer misafirId) {
        return jdbcTemplate.queryForList(
                "SELECT * FROM v_rezervasyon_detay WHERE misafir_id = ? ORDER BY olusturma_tarihi DESC",
                misafirId
        );
    }

    public Optional<Map<String, Object>> bulById(Integer rezervasyonId) {
        var list = jdbcTemplate.queryForList(
                "SELECT * FROM v_rezervasyon_detay WHERE rezervasyon_id = ?",
                rezervasyonId
        );
        return list.stream().findFirst();
    }

    public int durumGuncelle(Integer rezervasyonId, String yeniDurum) {
        return jdbcTemplate.update(
                "UPDATE Rezervasyon SET durum = ? WHERE rezervasyon_id = ?",
                yeniDurum,
                rezervasyonId
        );
    }
}
