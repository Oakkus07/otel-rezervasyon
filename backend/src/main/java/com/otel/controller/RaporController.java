package com.otel.controller;

import com.otel.service.RaporService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class RaporController {
    private final RaporService raporService;

    public RaporController(RaporService raporService) {
        this.raporService = raporService;
    }

    @GetMapping("/rapor")
    public ResponseEntity<Map<String, Object>> aylikRapor(
            @RequestParam int yil,
            @RequestParam int ay
    ) {
        return ResponseEntity.ok(raporService.aylikRapor(yil, ay));
    }

    @GetMapping("/loglar")
    public ResponseEntity<List<Map<String, Object>>> loglar(
            @RequestParam(defaultValue = "50") int limit
    ) {
        return ResponseEntity.ok(raporService.sonLoglar(limit));
    }
}
