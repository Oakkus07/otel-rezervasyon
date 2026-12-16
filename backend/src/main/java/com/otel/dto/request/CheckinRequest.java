package com.otel.dto.request;

import jakarta.validation.constraints.NotNull;

public record CheckinRequest(@NotNull Integer rezervasyonId) {
}
