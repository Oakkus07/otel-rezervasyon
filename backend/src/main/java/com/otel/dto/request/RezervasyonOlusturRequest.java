package com.otel.dto.request;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record RezervasyonOlusturRequest(
        @NotNull Integer odaId,
        @NotBlank String girisTarihi,
        @NotBlank String cikisTarihi,
        @Min(1) int kisiSayisi
) {
}
