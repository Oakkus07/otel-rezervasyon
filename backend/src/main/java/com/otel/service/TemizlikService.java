package com.otel.service;

import com.otel.dao.TemizlikDao;
import com.otel.exception.NotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class TemizlikService {
    private final TemizlikDao temizlikDao;

    public TemizlikService(TemizlikDao temizlikDao) {
        this.temizlikDao = temizlikDao;
    }

    public List<Map<String, Object>> listele() {
        return temizlikDao.listele();
    }

    public void kayitEkle(Integer odaId, Integer personelId, String durum) {
        temizlikDao.kayitEkle(odaId, personelId, durum);
    }

    public void durumGuncelle(Integer temizlikId, String durum) {
        int updated = temizlikDao.durumGuncelle(temizlikId, durum);
        if (updated == 0) {
            throw new NotFoundException("Temizlik kaydi bulunamadi.");
        }
    }
}
