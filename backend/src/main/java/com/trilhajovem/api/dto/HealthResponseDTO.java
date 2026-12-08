package com.trilhajovem.api.dto;

import java.time.OffsetDateTime;

public record HealthResponseDTO(
        String status,
        String service,
        String database,
        OffsetDateTime timestamp
) {
}
