package com.otel.controller;

import com.otel.service.TemizlikService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/temizlik")
public class TemizlikController {
    private final TemizlikService temizlikService;

    public TemizlikController(TemizlikService temizlikService) {
        this.temizlikService = temizlikService;
    }

    @GetMapping
    public ResponseEntity<List<Map<String, Object>>> listele() {
        return ResponseEntity.ok(temizlikService.listele());
    }

    @PostMapping
    public ResponseEntity<Void> ekle(
            @RequestParam Integer odaId,
            @RequestParam Integer personelId,
            @RequestParam(defaultValue = "bekliyor") String durum
    ) {
        temizlikService.kayitEkle(odaId, personelId, durum);
        return ResponseEntity.noContent().build();
    }

    @PatchMapping("/{id}")
    public ResponseEntity<Void> guncelle(
            @PathVariable Integer id,
            @RequestParam String durum
    ) {
        temizlikService.durumGuncelle(id, durum);
        return ResponseEntity.noContent().build();
    }
}
