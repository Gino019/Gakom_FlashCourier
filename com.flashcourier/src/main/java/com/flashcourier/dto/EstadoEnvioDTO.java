package com.flashcourier.dto;

import java.time.LocalDateTime;

public record EstadoEnvioDTO(
    String estado,
    LocalDateTime fecha,
    String descripcion,
    String sucursalNombre
) {
}
