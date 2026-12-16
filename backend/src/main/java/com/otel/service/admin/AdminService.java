package com.otel.service.admin;

import com.otel.dao.AdminDao;
import com.otel.dto.request.EkHizmetRequest;
import com.otel.dto.request.OdaRequest;
import com.otel.dto.request.OdaTipiRequest;
import com.otel.dto.request.PersonelRequest;
import com.otel.dto.request.SezonFiyatiRequest;
import com.otel.exception.NotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class AdminService {
    private final AdminDao adminDao;

    public AdminService(AdminDao adminDao) {
        this.adminDao = adminDao;
    }

    public List<Map<String, Object>> odaTipleri() {
        return adminDao.odaTipleri();
    }

    public void odaTipiEkle(OdaTipiRequest req) {
        adminDao.odaTipiEkle(req.tipAdi(), req.kapasite(), req.aciklama(), req.temelFiyat());
    }

    public void odaTipiSil(Integer id) {
        if (adminDao.odaTipiSil(id) == 0) {
            throw new NotFoundException("Oda tipi bulunamadi.");
        }
    }

    public List<Map<String, Object>> odalar() {
        return adminDao.odalar();
    }

    public void odaEkle(OdaRequest req) {
        adminDao.odaEkle(req.odaNo(), req.kat(), req.tipId());
    }

    public void odaSil(Integer id) {
        if (adminDao.odaSil(id) == 0) {
            throw new NotFoundException("Oda bulunamadi.");
        }
    }

    public List<Map<String, Object>> sezonFiyatlari() {
        return adminDao.sezonFiyatlari();
    }

    public void sezonFiyatiEkle(SezonFiyatiRequest req) {
        adminDao.sezonFiyatiEkle(req.tipId(), req.baslangic(), req.bitis(), req.gecelikFiyat());
    }

    public void sezonFiyatiSil(Integer id) {
        if (adminDao.sezonFiyatiSil(id) == 0) {
            throw new NotFoundException("Sezon fiyati bulunamadi.");
        }
    }

    public List<Map<String, Object>> ekHizmetler() {
        return adminDao.ekHizmetler();
    }

    public void ekHizmetEkle(EkHizmetRequest req) {
        adminDao.ekHizmetEkle(req.hizmetAdi(), req.birimFiyat());
    }

    public void ekHizmetSil(Integer id) {
        if (adminDao.ekHizmetSil(id) == 0) {
            throw new NotFoundException("Ek hizmet bulunamadi.");
        }
    }

    public List<Map<String, Object>> personeller() {
        return adminDao.personeller();
    }

    public void personelEkle(PersonelRequest req) {
        adminDao.personelEkle(req.ad(), req.soyad(), req.gorev(), req.iseGirisTarihi());
    }

    public void personelSil(Integer id) {
        if (adminDao.personelSil(id) == 0) {
            throw new NotFoundException("Personel bulunamadi.");
        }
    }
}
