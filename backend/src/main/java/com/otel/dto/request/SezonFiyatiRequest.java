package com.otel.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;

public record SezonFiyatiRequest(
        @NotNull Integer tipId,
        @NotBlank String baslangic,
        @NotBlank String bitis,
        @NotNull BigDecimal gecelikFiyat
) {
}
