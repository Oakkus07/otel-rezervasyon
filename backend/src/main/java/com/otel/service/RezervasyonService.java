package com.otel.service;

import com.otel.dao.RezervasyonDao;
import com.otel.dto.request.RezervasyonOlusturRequest;
import com.otel.exception.BusinessException;
import com.otel.exception.NotFoundException;
import com.otel.security.AppPrincipal;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class RezervasyonService {
    private final RezervasyonDao rezervasyonDao;

    public RezervasyonService(RezervasyonDao rezervasyonDao) {
        this.rezervasyonDao = rezervasyonDao;
    }

    public Map<String, Object> olustur(AppPrincipal principal, RezervasyonOlusturRequest request) {
        if (principal.misafirId() == null) {
            throw new BusinessException("MISAFIR_REQUIRED", "Sadece misafir hesabi ile rezervasyon olusturulabilir.");
        }
        Integer id = rezervasyonDao.olustur(
                principal.misafirId(),
                request.odaId(),
                request.girisTarihi(),
                request.cikisTarihi(),
                request.kisiSayisi()
        );
        return rezervasyonDao.bulById(id)
                .orElseThrow(() -> new NotFoundException("Rezervasyon bulunamadi."));
    }

    public List<Map<String, Object>> benimRezervasyonlarim(AppPrincipal principal) {
        if (principal.misafirId() == null) {
            throw new BusinessException("MISAFIR_REQUIRED", "Misafir kaydi bulunamadi.");
        }
        return rezervasyonDao.misafirRezervasyonlari(principal.misafirId());
    }

    public void iptalEt(AppPrincipal principal, Integer rezervasyonId) {
        var rez = rezervasyonDao.bulById(rezervasyonId)
                .orElseThrow(() -> new NotFoundException("Rezervasyon bulunamadi."));
        Integer sahipId = ((Number) rez.get("misafir_id")).intValue();
        if ("misafir".equals(principal.rol()) && !sahipId.equals(principal.misafirId())) {
            throw new BusinessException("FORBIDDEN", "Bu rezervasyonu iptal etme yetkiniz yok.");
        }
        rezervasyonDao.durumGuncelle(rezervasyonId, "iptal");
    }
}
