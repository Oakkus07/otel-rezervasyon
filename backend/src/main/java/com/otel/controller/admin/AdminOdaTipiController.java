package com.otel.controller.admin;

import com.otel.dto.request.OdaTipiRequest;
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
@RequestMapping("/api/admin/oda-tipleri")
public class AdminOdaTipiController {
    private final AdminService adminService;

    public AdminOdaTipiController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping
    public ResponseEntity<List<Map<String, Object>>> listele() {
        return ResponseEntity.ok(adminService.odaTipleri());
    }

    @PostMapping
    public ResponseEntity<Void> ekle(@Valid @RequestBody OdaTipiRequest request) {
        adminService.odaTipiEkle(request);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> sil(@PathVariable Integer id) {
        adminService.odaTipiSil(id);
        return ResponseEntity.noContent().build();
    }
}
