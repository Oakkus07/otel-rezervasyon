package com.otel.dto.request;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

public record RegisterRequest(
        @NotBlank String kullaniciAdi,
        @NotBlank String sifre,
        @NotBlank String ad,
        @NotBlank String soyad,
        @NotBlank String kimlikNo,
        String telefon,
        @Email @NotBlank String eposta,
        @NotBlank String dogumTarihi
) {
}
