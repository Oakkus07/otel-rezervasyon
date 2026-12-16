package com.otel.controller;

import com.otel.dto.request.OdaDurumGuncelleRequest;
import com.otel.service.ResepsiyonService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/resepsiyon")
public class ResepsiyonController {
    private final ResepsiyonService resepsiyonService;

    public ResepsiyonController(ResepsiyonService resepsiyonService) {
        this.resepsiyonService = resepsiyonService;
    }

    @GetMapping("/rezervasyonlar")
    public ResponseEntity<List<Map<String, Object>>> rezervasyonlar() {
        return ResponseEntity.ok(resepsiyonService.tumRezervasyonlar());
    }

    @PatchMapping("/rezervasyonlar/{id}/onayla")
    public ResponseEntity<Void> onayla(@PathVariable Integer id) {
        resepsiyonService.rezervasyonOnayla(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/odalar")
    public ResponseEntity<List<Map<String, Object>>> odalar() {
        return ResponseEntity.ok(resepsiyonService.odaDurumlari());
    }

    @PatchMapping("/odalar/{id}/durum")
    public ResponseEntity<Void> odaDurumGuncelle(
            @PathVariable Integer id,
            @Valid @RequestBody OdaDurumGuncelleRequest request
    ) {
        resepsiyonService.odaDurumGuncelle(id, request.durum());
        return ResponseEntity.noContent().build();
    }
}
