package com.cinemainfinity.service;

import com.cinemainfinity.entity.Avis;
import com.cinemainfinity.repository.AvisRepository;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class StatistiquesService {

    private final AvisRepository avisRepository;

    public StatistiquesService(AvisRepository avisRepository) {
        this.avisRepository = avisRepository;
    }

    public Map<String, Object> getStatistiquesFilm(Long filmId) {

        List<Avis> avis = avisRepository.findByFilmId(filmId);

        double moyenne = avis.stream()
                .filter(a -> a.getNote() != null)
                .mapToDouble(Avis::getNote)
                .average()
                .orElse(0.0);

        Map<String, Object> statistiques = new HashMap<>();

        statistiques.put("filmId", filmId);
        statistiques.put("nombreAvis", avis.size());
        statistiques.put("noteMoyenne", moyenne);

        return statistiques;
    }
}