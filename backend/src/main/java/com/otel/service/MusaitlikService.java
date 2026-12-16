package com.otel.service;

import com.otel.dao.MusaitlikDao;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class MusaitlikService {
    private final MusaitlikDao musaitlikDao;

    public MusaitlikService(MusaitlikDao musaitlikDao) {
        this.musaitlikDao = musaitlikDao;
    }

    public List<Map<String, Object>> bosOdalariGetir(String giris, String cikis, Integer tipId) {
        return musaitlikDao.bosOdalariGetir(giris, cikis, tipId);
    }
}
