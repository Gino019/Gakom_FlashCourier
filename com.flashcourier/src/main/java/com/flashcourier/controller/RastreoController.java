package com.flashcourier.controller;

import com.flashcourier.dto.EnvioDTO;
import com.flashcourier.dto.EstadoEnvioDTO;
import com.flashcourier.dto.RastreoForm;
import com.flashcourier.model.Envio;
import com.flashcourier.service.EnvioService;
import jakarta.validation.Valid;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/rastreo")
public class RastreoController {

    private final EnvioService envioService;

    public RastreoController(EnvioService envioService) {
        this.envioService = envioService;
    }

    @GetMapping
    public String mostrarFormularioBuscar(Model model) {
        model.addAttribute("rastreoForm", new RastreoForm());
        return "rastreo/buscar";
    }

    @PostMapping("/consultar")
    public String consultarEnvio(
            @Valid @ModelAttribute("rastreoForm") RastreoForm form,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {
            return "rastreo/buscar";
        }

        Optional<Envio> envioOpt = envioService.obtenerEnvioParaRastreo(form.getNumeroGuia(), form.getEmailCliente());

        if (envioOpt.isEmpty()) {
            result.rejectValue("numeroGuia", "notFound", "No se encontró ningún envío con esos datos");
            return "rastreo/buscar";
        }

        Envio envio = envioOpt.get();
        
        // Map history logs list to EstadoEnvioDTO (lazy-safe mapping)
        List<EstadoEnvioDTO> estadosDTO = envio.getHistorialEstados().stream()
                .map(estado -> new EstadoEnvioDTO(
                        estado.getEstado().name(),
                        estado.getFecha(),
                        estado.getDescripcion(),
                        estado.getSucursal() != null ? estado.getSucursal().getNombre() : "En tránsito"
                ))
                .collect(Collectors.toList());

        EnvioDTO envioDTO = new EnvioDTO(
                envio.getNumeroGuia(),
                envio.getPeso(),
                envio.getDimensiones(),
                envio.getTipoPaquete(),
                envio.getFechaRegistro(),
                envio.getCliente().getNombre(),
                envio.getSucursalOrigen().getCiudad(),
                envio.getSucursalDestino().getCiudad(),
                estadosDTO
        );

        model.addAttribute("envio", envioDTO);
        return "rastreo/resultado";
    }
}
