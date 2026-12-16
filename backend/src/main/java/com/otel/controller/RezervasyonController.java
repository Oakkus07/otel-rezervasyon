package com.otel.controller;

import com.otel.dto.request.RezervasyonOlusturRequest;
import com.otel.security.AppPrincipal;
import com.otel.service.RezervasyonService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/rezervasyonlar")
public class RezervasyonController {
    private final RezervasyonService rezervasyonService;

    public RezervasyonController(RezervasyonService rezervasyonService) {
        this.rezervasyonService = rezervasyonService;
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> olustur(
            @AuthenticationPrincipal AppPrincipal principal,
            @Valid @RequestBody RezervasyonOlusturRequest request
    ) {
        return ResponseEntity.ok(rezervasyonService.olustur(principal, request));
    }

    @GetMapping("/benim")
    public ResponseEntity<List<Map<String, Object>>> benim(
            @AuthenticationPrincipal AppPrincipal principal
    ) {
        return ResponseEntity.ok(rezervasyonService.benimRezervasyonlarim(principal));
    }

    @PatchMapping("/{id}/iptal")
    public ResponseEntity<Void> iptal(
            @AuthenticationPrincipal AppPrincipal principal,
            @PathVariable Integer id
    ) {
        rezervasyonService.iptalEt(principal, id);
        return ResponseEntity.noContent().build();
    }
}
