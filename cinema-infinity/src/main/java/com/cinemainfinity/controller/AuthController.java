package com.cinemainfinity.controller;

import com.cinemainfinity.dto.LoginRequest;
import com.cinemainfinity.dto.RegisterRequest;
import com.cinemainfinity.entity.Utilisateur;
import com.cinemainfinity.repository.UtilisateurRepository;
import com.cinemainfinity.service.JwtService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
public class AuthController {

    private final UtilisateurRepository utilisateurRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthController(
            UtilisateurRepository utilisateurRepository,
            PasswordEncoder passwordEncoder,
            JwtService jwtService) {
        this.utilisateurRepository = utilisateurRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody RegisterRequest data) {

        if (utilisateurRepository.existsByEmail(data.getEmail())) {
            return ResponseEntity
                    .status(HttpStatus.CONFLICT)
                    .body(Map.of("message", "Cet email est deja utilise."));
        }

        Utilisateur utilisateur = new Utilisateur();
        utilisateur.setNom(data.getNom());
        utilisateur.setPrenom(data.getPrenom() != null ? data.getPrenom() : "");
        utilisateur.setEmail(data.getEmail());
        utilisateur.setMotDePasse(passwordEncoder.encode(data.getMotDePasse()));

        Utilisateur saved = utilisateurRepository.save(utilisateur);
        String token = jwtService.generateToken(saved.getEmail());

        return ResponseEntity.status(HttpStatus.CREATED).body(Map.of(
                "message", "Inscription reussie",
                "token", token,
                "user", Map.of(
                        "id", saved.getId(),
                        "nom", saved.getNom(),
                        "prenom", saved.getPrenom(),
                        "email", saved.getEmail()
                )
        ));
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody LoginRequest data) {

        Utilisateur utilisateur = utilisateurRepository.findByEmail(data.getEmail())
                .orElse(null);

        if (utilisateur == null || !passwordEncoder.matches(
                data.getMotDePasse(), utilisateur.getMotDePasse())) {
            return ResponseEntity
                    .status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("message", "Email ou mot de passe incorrect."));
        }

        String token = jwtService.generateToken(utilisateur.getEmail());

        return ResponseEntity.ok(Map.of(
                "message", "Connexion reussie",
                "token", token,
                "user", Map.of(
                        "id", utilisateur.getId(),
                        "nom", utilisateur.getNom(),
                        "prenom", utilisateur.getPrenom(),
                        "email", utilisateur.getEmail()
                )
        ));
    }

    @GetMapping("/profile")
    public ResponseEntity<?> profile(@RequestHeader("Authorization") String authHeader) {
        try {
            String token = authHeader.replace("Bearer ", "").trim();
            String email = jwtService.extractEmail(token);

            return utilisateurRepository.findByEmail(email)
                    .<ResponseEntity<?>>map(u -> ResponseEntity.ok(Map.of(
                            "id", u.getId(),
                            "nom", u.getNom(),
                            "prenom", u.getPrenom(),
                            "email", u.getEmail()
                    )))
                    .orElseGet(() -> ResponseEntity
                            .status(HttpStatus.NOT_FOUND)
                            .body(Map.of("message", "Utilisateur introuvable.")));
        } catch (Exception e) {
            return ResponseEntity
                    .status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("message", "Token invalide."));
        }
    }
}
