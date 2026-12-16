package com.otel.dto.request;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;

public record OdaTipiRequest(
        @NotBlank String tipAdi,
        @Min(1) int kapasite,
        String aciklama,
        @NotNull BigDecimal temelFiyat
) {
}
