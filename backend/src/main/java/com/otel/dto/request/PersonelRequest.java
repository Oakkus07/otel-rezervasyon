package com.otel.dto.request;

import jakarta.validation.constraints.NotBlank;

public record PersonelRequest(
        @NotBlank String ad,
        @NotBlank String soyad,
        @NotBlank String gorev,
        @NotBlank String iseGirisTarihi
) {
}
