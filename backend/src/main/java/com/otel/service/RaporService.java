package com.otel.service;

import com.otel.dao.RaporDao;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class RaporService {
    private final RaporDao raporDao;

    public RaporService(RaporDao raporDao) {
        this.raporDao = raporDao;
    }

    public Map<String, Object> aylikRapor(int yil, int ay) {
        return raporDao.aylikRapor(yil, ay);
    }

    public List<Map<String, Object>> sonLoglar(int limit) {
        return raporDao.sonLoglar(limit);
    }
}
