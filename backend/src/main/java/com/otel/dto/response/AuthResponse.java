package com.otel.dto.response;

public record AuthResponse(
        String token,
        String kullaniciAdi,
        String rol,
        Integer misafirId,
        Integer personelId
) {
}
