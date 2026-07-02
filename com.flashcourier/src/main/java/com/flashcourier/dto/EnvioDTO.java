package com.flashcourier.dto;

import java.time.LocalDateTime;
import java.util.List;

public record EnvioDTO(
    String numeroGuia,
    Double peso,
    String dimensiones,
    String tipoPaquete,
    LocalDateTime fechaRegistro,
    String nombreCliente,
    String ciudadOrigen,
    String ciudadDestino,
    List<EstadoEnvioDTO> historialEstados
) {
}
