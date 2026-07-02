package com.flashcourier.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

public class RastreoForm {

    @NotBlank(message = "El número de guía no puede estar vacío")
    private String numeroGuia;

    @NotBlank(message = "El correo electrónico no puede estar vacío")
    @Email(message = "Debe proporcionar una dirección de correo válida")
    private String emailCliente;

    public RastreoForm() {
    }

    public RastreoForm(String numeroGuia, String emailCliente) {
        this.numeroGuia = numeroGuia;
        this.emailCliente = emailCliente;
    }

    public String getNumeroGuia() {
        return numeroGuia;
    }

    public void setNumeroGuia(String numeroGuia) {
        this.numeroGuia = numeroGuia;
    }

    public String getEmailCliente() {
        return emailCliente;
    }

    public void setEmailCliente(String emailCliente) {
        this.emailCliente = emailCliente;
    }
}
