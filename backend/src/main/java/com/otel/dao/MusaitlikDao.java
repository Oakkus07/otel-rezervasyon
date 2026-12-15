package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.util.List;
import java.util.Map;

@Repository
public class MusaitlikDao {
    private final JdbcTemplate jdbcTemplate;

    public MusaitlikDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Map<String, Object>> bosOdalariGetir(String girisTarihi, String cikisTarihi, Integer tipId) {
        return jdbcTemplate.queryForList(
                "CALL sp_bos_odalar(?, ?, ?)",
                Date.valueOf(girisTarihi),
                Date.valueOf(cikisTarihi),
                tipId
        );
    }
}
