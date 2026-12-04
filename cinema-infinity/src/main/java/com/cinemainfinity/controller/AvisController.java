package com.cinemainfinity.controller;

import com.cinemainfinity.entity.Avis;
import com.cinemainfinity.repository.UtilisateurRepository;
import com.cinemainfinity.service.AvisService;
import com.cinemainfinity.service.JwtService;
import io.jsonwebtoken.Claims;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/avis")
@CrossOrigin(origins = "*")
public class AvisController {

    private final AvisService avisService;
    private final UtilisateurRepository utilisateurRepository;
    private final JwtService jwtService;

    public AvisController(
            AvisService avisService,
            UtilisateurRepository utilisateurRepository,
            JwtService jwtService) {
        this.avisService = avisService;
        this.utilisateurRepository = utilisateurRepository;
        this.jwtService = jwtService;
    }

    @GetMapping
    public List<Avis> getAllAvis() {
        return avisService.getAllAvis();
    }

    @GetMapping("/film/{filmId}")
    public List<Avis> getAvisByFilm(@PathVariable Long filmId) {
        return avisService.getAvisByFilm(filmId);
    }

    @GetMapping("/utilisateur/{utilisateurId}")
    public List<Avis> getAvisByUtilisateur(@PathVariable Long utilisateurId) {
        return avisService.getAvisByUtilisateur(utilisateurId);
    }

    @PostMapping
    public Avis addAvis(
            @RequestBody Avis avis,
            @RequestHeader(value = "Authorization", required = false) String authHeader,
            Authentication authentication) {
        if (authentication != null && (avis.getUserUid() == null || avis.getUserUid().isBlank())) {
            avis.setUserUid(authentication.getName());
        }
        if (avis.getUtilisateurId() == null && authHeader != null && authHeader.startsWith("Bearer ")) {
            try {
                String token = authHeader.substring(7);
                Claims fbClaims = jwtService.extractFirebaseClaims(token);
                String email = fbClaims != null
                        ? fbClaims.get("email", String.class)
                        : jwtService.extractEmail(token);
                if (email != null) {
                    utilisateurRepository.findByEmail(email)
                            .ifPresent(u -> avis.setUtilisateurId(u.getId()));
                }
            } catch (Exception ignored) {}
        }
        return avisService.addAvis(avis);
    }

    @PutMapping("/{id}")
    public Avis updateAvis(@PathVariable Long id, @RequestBody Avis avis) {
        return avisService.updateAvis(id, avis);
    }

    @DeleteMapping("/{id}")
    public void deleteAvis(@PathVariable Long id) {
        avisService.deleteAvis(id);
    }
}