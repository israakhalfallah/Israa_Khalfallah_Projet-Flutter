package com.cinemainfinity.service;

import com.cinemainfinity.entity.Avis;
import com.cinemainfinity.repository.AvisRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class AvisService {

    private final AvisRepository avisRepository;

    public AvisService(AvisRepository avisRepository) {
        this.avisRepository = avisRepository;
    }

    public List<Avis> getAllAvis() {
        return avisRepository.findAll();
    }

    public List<Avis> getAvisByFilm(Long filmId) {
        return avisRepository.findByFilmId(filmId);
    }

    public List<Avis> getAvisByUtilisateur(Long utilisateurId) {
        return avisRepository.findByUtilisateurId(utilisateurId);
    }

    public Avis addAvis(Avis avis) {
        if (avis.getFilmId() != null && avis.getUserUid() != null) {
            Optional<Avis> existingOpt = avisRepository.findByFilmIdAndUserUid(
                    avis.getFilmId(),
                    avis.getUserUid()
            );
            if (existingOpt.isPresent()) {
                Avis existing = existingOpt.get();
                existing.setNote(avis.getNote());
                if (avis.getCommentaire() != null) {
                    existing.setCommentaire(avis.getCommentaire());
                }
                return avisRepository.save(existing);
            }
        }
        avis.setId(null);
        return avisRepository.save(avis);
    }

    public Avis updateAvis(Long id, Avis avis) {
        Avis existing = avisRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Avis introuvable"));

        existing.setNote(avis.getNote());
        existing.setCommentaire(avis.getCommentaire());

        return avisRepository.save(existing);
    }

    public void deleteAvis(Long id) {
        avisRepository.deleteById(id);
    }
}