package com.otel.dto.request;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;

public record KonaklamaHizmetEkleRequest(
        @NotNull Integer hizmetId,
        @Min(1) int adet
) {
}
