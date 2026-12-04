package com.cinemainfinity.dto;

import com.fasterxml.jackson.annotation.JsonAlias;

public class RegisterRequest {

    @JsonAlias({"nom", "name"})
    private String nom;

    private String prenom;

    private String email;

    @JsonAlias({"motDePasse", "password"})
    private String motDePasse;

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMotDePasse() { return motDePasse; }
    public void setMotDePasse(String motDePasse) { this.motDePasse = motDePasse; }
}