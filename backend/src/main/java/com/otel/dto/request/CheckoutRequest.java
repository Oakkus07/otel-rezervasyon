package com.otel.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;

public record CheckoutRequest(
        @NotNull BigDecimal tutar,
        @NotBlank String odemeTuru
) {
}
