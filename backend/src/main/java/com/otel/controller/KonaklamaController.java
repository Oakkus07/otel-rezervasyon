package com.otel.controller;

import com.otel.dto.request.CheckinRequest;
import com.otel.dto.request.CheckoutRequest;
import com.otel.dto.request.KonaklamaHizmetEkleRequest;
import com.otel.security.AppPrincipal;
import com.otel.service.KonaklamaService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/konaklama")
public class KonaklamaController {
    private final KonaklamaService konaklamaService;

    public KonaklamaController(KonaklamaService konaklamaService) {
        this.konaklamaService = konaklamaService;
    }

    @GetMapping("/aktif")
    public ResponseEntity<List<Map<String, Object>>> aktifler() {
        return ResponseEntity.ok(konaklamaService.aktifKonaklamalar());
    }

    @GetMapping("/{id}/hesap")
    public ResponseEntity<Map<String, Object>> hesap(@PathVariable Integer id) {
        return ResponseEntity.ok(konaklamaService.hesapGetir(id));
    }

    @PostMapping("/{id}/hizmet")
    public ResponseEntity<Void> hizmetEkle(
            @PathVariable Integer id,
            @Valid @RequestBody KonaklamaHizmetEkleRequest request
    ) {
        konaklamaService.hizmetEkle(id, request);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/checkin")
    public ResponseEntity<Void> checkin(
            @AuthenticationPrincipal AppPrincipal principal,
            @Valid @RequestBody CheckinRequest request
    ) {
        konaklamaService.checkin(request.rezervasyonId(), principal.personelId());
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{id}/checkout")
    public ResponseEntity<Void> checkout(
            @PathVariable Integer id,
            @Valid @RequestBody CheckoutRequest request
    ) {
        konaklamaService.checkout(id, request);
        return ResponseEntity.noContent().build();
    }
}
