package com.cinemainfinity.controller;

import com.cinemainfinity.entity.Film;
import com.cinemainfinity.service.FilmService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/films")
@CrossOrigin(origins = "*")
public class FilmController {

    private final FilmService filmService;

    public FilmController(FilmService filmService) {
        this.filmService = filmService;
    }

    // GET /api/films  ou  GET /api/films?statut=avoir|encours|vu  ou  ?favori=true
    @GetMapping
    public ResponseEntity<List<Film>> getFilms(
            @RequestParam(required = false) String statut,
            @RequestParam(required = false) Boolean favori,
            Authentication authentication) {
        String userUid = authentication != null ? authentication.getName() : null;

        if (userUid != null) {
            if (Boolean.TRUE.equals(favori)) {
                return ResponseEntity.ok(filmService.getFavoritesByUser(userUid));
            }
            if (statut != null && !statut.isBlank()) {
                return ResponseEntity.ok(filmService.getFilmsByUserAndStatut(userUid, statut));
            }
            return ResponseEntity.ok(filmService.getFilmsByUser(userUid));
        }

        if (statut != null && !statut.isBlank()) {
            return ResponseEntity.ok(filmService.getFilmsByStatut(statut));
        }
        return ResponseEntity.ok(filmService.getAllFilms());
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> getFilmById(@PathVariable Long id) {
        return filmService.getFilmById(id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("message", "Film introuvable.")));
    }

    @PostMapping
    public ResponseEntity<Film> addFilm(
            @RequestBody Film film,
            Authentication authentication) {
        String userUid = authentication != null ? authentication.getName() : null;
        Film saved = filmService.saveOrUpdateFilm(film, userUid);
        return ResponseEntity.status(HttpStatus.CREATED).body(saved);
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> updateFilm(
            @PathVariable Long id,
            @RequestBody Film film) {
        try {
            return ResponseEntity.ok(filmService.updateFilm(id, film));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("message", e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteFilm(@PathVariable Long id) {
        if (!filmService.deleteFilm(id)) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("message", "Film introuvable."));
        }
        return ResponseEntity.noContent().build();
    }

    // Garde aussi /api/films/filtrer?statut=... pour compatibilite Postman
    @GetMapping("/filtrer")
    public ResponseEntity<List<Film>> getFilmsByStatut(
            @RequestParam String statut,
            Authentication authentication) {
        String userUid = authentication != null ? authentication.getName() : null;
        if (userUid != null) {
            return ResponseEntity.ok(filmService.getFilmsByUserAndStatut(userUid, statut));
        }
        return ResponseEntity.ok(filmService.getFilmsByStatut(statut));
    }
}
