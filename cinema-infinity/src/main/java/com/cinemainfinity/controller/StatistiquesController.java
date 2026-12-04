package com.cinemainfinity.controller;

import com.cinemainfinity.service.StatistiquesService;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/statistiques")
@CrossOrigin(origins = "*")
public class StatistiquesController {

    private final StatistiquesService statistiquesService;

    public StatistiquesController(StatistiquesService statistiquesService) {
        this.statistiquesService = statistiquesService;
    }

    @GetMapping("/film/{filmId}")
    public Map<String, Object> getStatistiquesFilm(
            @PathVariable Long filmId) {
        return statistiquesService.getStatistiquesFilm(filmId);
    }
}