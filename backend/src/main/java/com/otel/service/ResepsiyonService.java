package com.otel.service;

import com.otel.dao.ResepsiyonDao;
import com.otel.dao.RezervasyonDao;
import com.otel.exception.NotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ResepsiyonService {
    private final ResepsiyonDao resepsiyonDao;
    private final RezervasyonDao rezervasyonDao;

    public ResepsiyonService(ResepsiyonDao resepsiyonDao, RezervasyonDao rezervasyonDao) {
        this.resepsiyonDao = resepsiyonDao;
        this.rezervasyonDao = rezervasyonDao;
    }

    public List<Map<String, Object>> tumRezervasyonlar() {
        return resepsiyonDao.tumRezervasyonlar();
    }

    public void rezervasyonOnayla(Integer rezervasyonId) {
        int updated = rezervasyonDao.durumGuncelle(rezervasyonId, "onayli");
        if (updated == 0) {
            throw new NotFoundException("Rezervasyon bulunamadi.");
        }
    }

    public List<Map<String, Object>> odaDurumlari() {
        return resepsiyonDao.odaDurumlari();
    }

    public void odaDurumGuncelle(Integer odaId, String durum) {
        int updated = resepsiyonDao.odaDurumGuncelle(odaId, durum);
        if (updated == 0) {
            throw new NotFoundException("Oda bulunamadi.");
        }
    }
}
