package com.otel.security;

public record AppPrincipal(
        Integer kullaniciId,
        String kullaniciAdi,
        String rol,
        Integer misafirId,
        Integer personelId
) {
}
