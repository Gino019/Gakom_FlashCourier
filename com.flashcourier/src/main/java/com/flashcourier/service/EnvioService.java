package com.flashcourier.service;

import com.flashcourier.model.Envio;
import com.flashcourier.model.EstadoEnvio;
import com.flashcourier.repository.EnvioRepository;
import com.flashcourier.repository.EstadoEnvioRepository;
import java.util.Optional;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class EnvioService {

    private final EnvioRepository envioRepository;
    private final EstadoEnvioRepository estadoEnvioRepository;

    public EnvioService(EnvioRepository envioRepository, EstadoEnvioRepository estadoEnvioRepository) {
        this.envioRepository = envioRepository;
        this.estadoEnvioRepository = estadoEnvioRepository;
    }

    public Optional<Envio> obtenerEnvioParaRastreo(String numeroGuia, String email) {
        return envioRepository.findByNumeroGuiaAndClienteEmail(numeroGuia, email);
    }

    @Transactional
    public Envio agregarEstado(Long envioId, EstadoEnvio estado) {
        Envio envio = envioRepository.findById(envioId)
            .orElseThrow(() -> new IllegalArgumentException("Envío no encontrado con ID: " + envioId));
        
        estado.setEnvio(envio);
        estadoEnvioRepository.save(estado);
        
        // Sync bidirectional association
        envio.getHistorialEstados().add(estado);
        
        return envio;
    }
}
