package com.otel.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class TemizlikDao {
    private final JdbcTemplate jdbcTemplate;

    public TemizlikDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Map<String, Object>> listele() {
        return jdbcTemplate.queryForList(
                "SELECT t.temizlik_id, t.oda_id, o.oda_no, t.personel_id, CONCAT(p.ad, ' ', p.soyad) AS personel_ad, t.tarih, t.durum " +
                "FROM TemizlikKaydi t " +
                "JOIN Oda o ON o.oda_id = t.oda_id " +
                "JOIN Personel p ON p.personel_id = t.personel_id " +
                "ORDER BY t.tarih DESC"
        );
    }

    public void kayitEkle(Integer odaId, Integer personelId, String durum) {
        jdbcTemplate.update(
                "INSERT INTO TemizlikKaydi (oda_id, personel_id, durum) VALUES (?, ?, ?)",
                odaId,
                personelId,
                durum
        );
    }

    public int durumGuncelle(Integer temizlikId, String durum) {
        return jdbcTemplate.update(
                "UPDATE TemizlikKaydi SET durum = ? WHERE temizlik_id = ?",
                durum,
                temizlikId
        );
    }
}
