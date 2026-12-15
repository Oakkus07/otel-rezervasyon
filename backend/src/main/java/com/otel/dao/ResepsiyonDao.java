package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class ResepsiyonDao {
    private final JdbcTemplate jdbcTemplate;

    public ResepsiyonDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Map<String, Object>> tumRezervasyonlar() {
        return jdbcTemplate.queryForList("SELECT * FROM v_rezervasyon_detay ORDER BY giris_tarihi DESC");
    }

    public List<Map<String, Object>> odaDurumlari() {
        return jdbcTemplate.queryForList("SELECT * FROM v_oda_durum_ozeti ORDER BY oda_no");
    }

    public int odaDurumGuncelle(Integer odaId, String durum) {
        return jdbcTemplate.update("UPDATE Oda SET durum = ? WHERE oda_id = ?", durum, odaId);
    }
}
