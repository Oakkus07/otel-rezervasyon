package com.otel.service;

import com.otel.dao.AuthDao;
import com.otel.dto.request.LoginRequest;
import com.otel.dto.request.RegisterRequest;
import com.otel.dto.response.AuthResponse;
import com.otel.exception.BusinessException;
import com.otel.security.AppPrincipal;
import com.otel.security.JwtService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {
    private final AuthDao authDao;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthService(AuthDao authDao, PasswordEncoder passwordEncoder, JwtService jwtService) {
        this.authDao = authDao;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    public AuthResponse login(LoginRequest request) {
        var row = authDao.findByKullaniciAdi(request.kullaniciAdi())
                .orElseThrow(() -> new BusinessException("INVALID_CREDENTIALS", "Kullanici adi veya sifre hatali."));

        String hash = (String) row.get("sifre_hash");
        if (!passwordEncoder.matches(request.sifre(), hash)) {
            throw new BusinessException("INVALID_CREDENTIALS", "Kullanici adi veya sifre hatali.");
        }

        AppPrincipal principal = new AppPrincipal(
                ((Number) row.get("kullanici_id")).intValue(),
                (String) row.get("kullanici_adi"),
                (String) row.get("rol"),
                row.get("misafir_id") != null ? ((Number) row.get("misafir_id")).intValue() : null,
                row.get("personel_id") != null ? ((Number) row.get("personel_id")).intValue() : null
        );
        String token = jwtService.generateToken(principal);
        return new AuthResponse(token, principal.kullaniciAdi(), principal.rol(), principal.misafirId(), principal.personelId());
    }

    @Transactional
    public AuthResponse register(RegisterRequest request) {
        if (authDao.findByKullaniciAdi(request.kullaniciAdi()).isPresent()) {
            throw new BusinessException("USERNAME_TAKEN", "Bu kullanici adi zaten kullaniliyor.");
        }
        Integer misafirId = authDao.createMisafir(
                request.ad(),
                request.soyad(),
                request.kimlikNo(),
                request.telefon(),
                request.eposta(),
                request.dogumTarihi()
        );
        String hash = passwordEncoder.encode(request.sifre());
        Integer kullaniciId = authDao.createKullaniciMisafir(request.kullaniciAdi(), hash, misafirId);
        AppPrincipal principal = new AppPrincipal(kullaniciId, request.kullaniciAdi(), "misafir", misafirId, null);
        String token = jwtService.generateToken(principal);
        return new AuthResponse(token, principal.kullaniciAdi(), principal.rol(), misafirId, null);
    }
}
