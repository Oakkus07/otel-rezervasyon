package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class RaporDao {
    private final JdbcTemplate jdbcTemplate;

    public RaporDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Map<String, Object> aylikRapor(int yil, int ay) {
        return jdbcTemplate.queryForMap("CALL sp_aylik_rapor(?, ?)", yil, ay);
    }

    public List<Map<String, Object>> sonLoglar(int limit) {
        return jdbcTemplate.queryForList(
                "SELECT log_id, tablo_adi, islem_turu, kayit_id, eski_deger, yeni_deger, islem_zamani FROM IslemLog ORDER BY islem_zamani DESC LIMIT ?",
                limit
        );
    }
}
