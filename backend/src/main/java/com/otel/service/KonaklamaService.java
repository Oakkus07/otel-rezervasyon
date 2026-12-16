package com.otel.service;

import com.otel.dao.KonaklamaDao;
import com.otel.dto.request.CheckoutRequest;
import com.otel.dto.request.KonaklamaHizmetEkleRequest;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class KonaklamaService {
    private final KonaklamaDao konaklamaDao;

    public KonaklamaService(KonaklamaDao konaklamaDao) {
        this.konaklamaDao = konaklamaDao;
    }

    public List<Map<String, Object>> aktifKonaklamalar() {
        return konaklamaDao.aktifKonaklamalar();
    }

    public Map<String, Object> hesapGetir(Integer konaklamaId) {
        return konaklamaDao.tutarHesapla(konaklamaId);
    }

    public void hizmetEkle(Integer konaklamaId, KonaklamaHizmetEkleRequest request) {
        konaklamaDao.ekHizmetEkle(konaklamaId, request.hizmetId(), request.adet());
    }

    public void checkin(Integer rezervasyonId, Integer personelId) {
        konaklamaDao.checkin(rezervasyonId, personelId);
    }

    public void checkout(Integer konaklamaId, CheckoutRequest request) {
        konaklamaDao.checkout(konaklamaId, request.tutar(), request.odemeTuru());
    }
}
