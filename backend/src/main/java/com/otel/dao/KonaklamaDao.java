package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

@Repository
public class KonaklamaDao {
    private final JdbcTemplate jdbcTemplate;

    public KonaklamaDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Map<String, Object>> aktifKonaklamalar() {
        return jdbcTemplate.queryForList("SELECT * FROM v_aktif_konaklamalar ORDER BY gercek_giris DESC");
    }

    public Map<String, Object> tutarHesapla(Integer konaklamaId) {
        return jdbcTemplate.queryForMap("CALL sp_konaklama_tutar(?)", konaklamaId);
    }

    public void ekHizmetEkle(Integer konaklamaId, Integer hizmetId, int adet) {
        jdbcTemplate.update(
                "INSERT INTO KonaklamaHizmeti (konaklama_id, hizmet_id, adet) VALUES (?, ?, ?)",
                konaklamaId,
                hizmetId,
                adet
        );
    }

    public void checkin(Integer rezervasyonId, Integer personelId) {
        jdbcTemplate.update("CALL sp_checkin(?, ?)", rezervasyonId, personelId);
    }

    public void checkout(Integer konaklamaId, BigDecimal tutar, String odemeTuru) {
        jdbcTemplate.update("CALL sp_checkout(?, ?, ?)", konaklamaId, tutar, odemeTuru);
    }
}
