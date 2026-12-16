package com.otel.dto.request;

import jakarta.validation.constraints.NotBlank;

public record LoginRequest(
        @NotBlank String kullaniciAdi,
        @NotBlank String sifre
) {
}
