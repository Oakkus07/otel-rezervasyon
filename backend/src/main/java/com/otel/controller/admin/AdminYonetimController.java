package com.otel.controller.admin;

import com.otel.dto.request.EkHizmetRequest;
import com.otel.dto.request.PersonelRequest;
import com.otel.dto.request.SezonFiyatiRequest;
import com.otel.service.admin.AdminService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminYonetimController {
    private final AdminService adminService;

    public AdminYonetimController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping("/sezon-fiyatlari")
    public ResponseEntity<List<Map<String, Object>>> sezonFiyatlari() {
        return ResponseEntity.ok(adminService.sezonFiyatlari());
    }

    @PostMapping("/sezon-fiyatlari")
    public ResponseEntity<Void> sezonFiyatiEkle(@Valid @RequestBody SezonFiyatiRequest request) {
        adminService.sezonFiyatiEkle(request);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping("/sezon-fiyatlari/{id}")
    public ResponseEntity<Void> sezonFiyatiSil(@PathVariable Integer id) {
        adminService.sezonFiyatiSil(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/ek-hizmetler")
    public ResponseEntity<List<Map<String, Object>>> ekHizmetler() {
        return ResponseEntity.ok(adminService.ekHizmetler());
    }

    @PostMapping("/ek-hizmetler")
    public ResponseEntity<Void> ekHizmetEkle(@Valid @RequestBody EkHizmetRequest request) {
        adminService.ekHizmetEkle(request);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping("/ek-hizmetler/{id}")
    public ResponseEntity<Void> ekHizmetSil(@PathVariable Integer id) {
        adminService.ekHizmetSil(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/personel")
    public ResponseEntity<List<Map<String, Object>>> personeller() {
        return ResponseEntity.ok(adminService.personeller());
    }

    @PostMapping("/personel")
    public ResponseEntity<Void> personelEkle(@Valid @RequestBody PersonelRequest request) {
        adminService.personelEkle(request);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping("/personel/{id}")
    public ResponseEntity<Void> personelSil(@PathVariable Integer id) {
        adminService.personelSil(id);
        return ResponseEntity.noContent().build();
    }
}
