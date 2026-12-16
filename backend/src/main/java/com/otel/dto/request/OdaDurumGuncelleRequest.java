package com.otel.dto.request;

import jakarta.validation.constraints.NotBlank;

public record OdaDurumGuncelleRequest(@NotBlank String durum) {
}
