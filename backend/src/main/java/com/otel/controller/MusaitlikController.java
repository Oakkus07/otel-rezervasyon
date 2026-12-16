package com.otel.controller;

import com.otel.service.MusaitlikService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/musaitlik")
public class MusaitlikController {
    private final MusaitlikService musaitlikService;

    public MusaitlikController(MusaitlikService musaitlikService) {
        this.musaitlikService = musaitlikService;
    }

    @GetMapping
    public ResponseEntity<List<Map<String, Object>>> bosOdalar(
            @RequestParam String giris,
            @RequestParam String cikis,
            @RequestParam(required = false) Integer tipId
    ) {
        return ResponseEntity.ok(musaitlikService.bosOdalariGetir(giris, cikis, tipId));
    }
}
