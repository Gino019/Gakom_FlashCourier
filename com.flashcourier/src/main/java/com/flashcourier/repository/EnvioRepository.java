package com.flashcourier.repository;

import com.flashcourier.model.Envio;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface EnvioRepository extends JpaRepository<Envio, Long> {

    Optional<Envio> findByNumeroGuiaAndClienteEmail(String numeroGuia, String email);
}
