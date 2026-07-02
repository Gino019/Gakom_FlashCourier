package com.flashcourier.util;

import com.flashcourier.model.Cliente;
import com.flashcourier.model.Envio;
import com.flashcourier.model.EstadoEnvio;
import com.flashcourier.model.EstadoEnvioEnum;
import com.flashcourier.model.Sucursal;
import com.flashcourier.repository.ClienteRepository;
import com.flashcourier.repository.EnvioRepository;
import com.flashcourier.repository.EstadoEnvioRepository;
import com.flashcourier.repository.SucursalRepository;
import java.time.LocalDateTime;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DataInitializer.class);

    private final ClienteRepository clienteRepository;
    private final SucursalRepository sucursalRepository;
    private final EnvioRepository envioRepository;
    private final EstadoEnvioRepository estadoEnvioRepository;

    public DataInitializer(ClienteRepository clienteRepository,
                           SucursalRepository sucursalRepository,
                           EnvioRepository envioRepository,
                           EstadoEnvioRepository estadoEnvioRepository) {
        this.clienteRepository = clienteRepository;
        this.sucursalRepository = sucursalRepository;
        this.envioRepository = envioRepository;
        this.estadoEnvioRepository = estadoEnvioRepository;
    }

    @Override
    public void run(String... args) throws Exception {

        if (envioRepository.count() > 0) {
            log.info("✔ Base de datos ya contiene datos. Omitiendo inicialización.");
            return;
        }

        log.info("🚀 Inicializando datos de prueba para Flash Courier...");

        // ─────────────────────────────────────────
        // 1. SUCURSALES
        // ─────────────────────────────────────────
        Sucursal origen = new Sucursal(
                "Sucursal Central Lima",
                "Lima",
                "Av. Javier Prado Este 4200, San Borja"
        );
        Sucursal destino = new Sucursal(
                "Sucursal Trujillo",
                "Trujillo",
                "Jr. Pizarro 830, Centro de Trujillo"
        );
        origen = sucursalRepository.save(origen);
        destino = sucursalRepository.save(destino);
        log.info("  ✔ Sucursales creadas: {} → {}", origen.getNombre(), destino.getNombre());

        // ─────────────────────────────────────────
        // 2. CLIENTE DE PRUEBA
        // ─────────────────────────────────────────
        Cliente cliente = new Cliente(
                "Juan García López",
                "test@mail.com",
                "+51 987 654 321"
        );
        cliente = clienteRepository.save(cliente);
        log.info("  ✔ Cliente creado: {} ({})", cliente.getNombre(), cliente.getEmail());

        // ─────────────────────────────────────────
        // 3. ENVÍO DE PRUEBA
        // ─────────────────────────────────────────
        LocalDateTime fechaBase = LocalDateTime.of(2026, 6, 9, 8, 0); // Lunes

        Envio envio = new Envio(
                "FLASH-12345",                      // Número de guía
                3.5,                                // Peso en kg
                "30x25x20 cm",                     // Dimensiones
                "Caja de cartón",                  // Tipo paquete
                45.90,                             // Costo de envío
                fechaBase,                         // Fecha de registro
                cliente,
                origen,
                destino
        );
        envio = envioRepository.save(envio);
        log.info("  ✔ Envío creado con guía: {}", envio.getNumeroGuia());

        // ─────────────────────────────────────────
        // 4. HISTORIAL DE ESTADOS (3 hitos)
        // ─────────────────────────────────────────

        // Estado 1: REGISTRADO — Lunes 09/06/2026 08:00
        EstadoEnvio estado1 = new EstadoEnvio(
                EstadoEnvioEnum.REGISTRADO,
                fechaBase,
                "Paquete recibido y registrado en sucursal de origen.",
                envio,
                origen
        );
        estadoEnvioRepository.save(estado1);

        // Estado 2: EN_TRANSITO — Martes 10/06/2026 07:30
        EstadoEnvio estado2 = new EstadoEnvio(
                EstadoEnvioEnum.EN_TRANSITO,
                fechaBase.plusDays(1).withHour(7).withMinute(30),
                "Paquete en tránsito hacia la ciudad destino. Vehículo: Placa ABC-123.",
                envio,
                null // sin sucursal específica durante tránsito
        );
        estadoEnvioRepository.save(estado2);

        // Estado 3: EN_OFICINA_DESTINO — Miércoles 11/06/2026 11:15
        EstadoEnvio estado3 = new EstadoEnvio(
                EstadoEnvioEnum.EN_OFICINA_DESTINO,
                fechaBase.plusDays(2).withHour(11).withMinute(15),
                "Paquete llegó a la sucursal de destino. Listo para entrega final.",
                envio,
                destino
        );
        estadoEnvioRepository.save(estado3);

        log.info("  ✔ Historial de 3 estados registrado correctamente.");
        log.info("─────────────────────────────────────────────────────");
        log.info("🎯 Datos de prueba cargados. Para rastrear el envío:");
        log.info("   URL: http://localhost:8080/rastreo");
        log.info("   Guía: FLASH-12345");
        log.info("   Email: test@mail.com");
        log.info("─────────────────────────────────────────────────────");
    }
}
