package com.cinemainfinity.service;

import com.cinemainfinity.entity.Film;
import com.cinemainfinity.repository.FilmRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class FilmService {

    private final FilmRepository filmRepository;

    public FilmService(FilmRepository filmRepository) {
        this.filmRepository = filmRepository;
    }

    public List<Film> getAllFilms() {
        return filmRepository.findAll();
    }

    public List<Film> getFilmsByUser(String userUid) {
        return filmRepository.findByUserUid(userUid);
    }

    public List<Film> getFilmsByUserAndStatut(String userUid, String statut) {
        return filmRepository.findByUserUidAndStatut(userUid, statut);
    }

    public List<Film> getFavoritesByUser(String userUid) {
        return filmRepository.findByUserUidAndFavoriTrue(userUid);
    }

    public Optional<Film> getFilmById(Long id) {
        return filmRepository.findById(id);
    }

    public List<Film> getFilmsByStatut(String statut) {
        return filmRepository.findByStatut(statut);
    }

    /**
     * Ajoute un film ou met a jour celui existant pour le meme (userUid, tmdbId, mediaType)
     * afin d'eviter les doublons quand l'utilisateur change de statut ou ajoute une note.
     */
    public Film saveOrUpdateFilm(Film film, String userUid) {
        if (film.getTmdbId() != null && userUid != null) {
            String mediaType = film.getMediaType() != null ? film.getMediaType() : "movie";
            Optional<Film> existingOpt = filmRepository.findByUserUidAndTmdbIdAndMediaType(
                    userUid,
                    film.getTmdbId(),
                    mediaType
            );
            if (existingOpt.isPresent()) {
                Film existing = existingOpt.get();
                if (film.getTitre() != null && !film.getTitre().isBlank()) {
                    existing.setTitre(film.getTitre());
                }
                if (film.getDescription() != null) existing.setDescription(film.getDescription());
                if (film.getGenre() != null) existing.setGenre(film.getGenre());
                if (film.getDateSortie() != null) existing.setDateSortie(film.getDateSortie());
                if (film.getDuree() != null) existing.setDuree(film.getDuree());
                if (film.getPosterPath() != null) existing.setPosterPath(film.getPosterPath());
                if (film.getVoteAverage() != null) existing.setVoteAverage(film.getVoteAverage());

                // Mise a jour selective du statut / favori / note
                if (film.getStatut() != null) {
                    existing.setStatut(film.getStatut().isBlank() ? null : film.getStatut());
                }
                if (film.getFavori() != null) {
                    existing.setFavori(film.getFavori());
                }
                if (film.getNotePersonnelle() != null) {
                    existing.setNotePersonnelle(film.getNotePersonnelle());
                }
                if (film.getCommentaire() != null) {
                    existing.setCommentaire(film.getCommentaire());
                }
                return filmRepository.save(existing);
            }
        }

        film.setId(null);
        film.setUserUid(userUid);
        if (film.getMediaType() == null || film.getMediaType().isBlank()) {
            film.setMediaType("movie");
        }
        if (film.getFavori() == null) {
            film.setFavori(false);
        }
        if (film.getDateAjout() == null) {
            film.setDateAjout(LocalDate.now());
        }
        return filmRepository.save(film);
    }

    public Film updateFilm(Long id, Film film) {
        Film existingFilm = filmRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Film introuvable"));

        if (film.getTitre() != null && !film.getTitre().isBlank()) {
            existingFilm.setTitre(film.getTitre());
        }
        if (film.getDescription() != null) existingFilm.setDescription(film.getDescription());
        if (film.getGenre() != null) existingFilm.setGenre(film.getGenre());
        if (film.getDateSortie() != null) existingFilm.setDateSortie(film.getDateSortie());
        if (film.getDuree() != null) existingFilm.setDuree(film.getDuree());
        existingFilm.setStatut(film.getStatut());
        if (film.getTmdbId() != null) existingFilm.setTmdbId(film.getTmdbId());
        if (film.getMediaType() != null) existingFilm.setMediaType(film.getMediaType());
        if (film.getPosterPath() != null) existingFilm.setPosterPath(film.getPosterPath());
        if (film.getVoteAverage() != null) existingFilm.setVoteAverage(film.getVoteAverage());
        if (film.getNotePersonnelle() != null) existingFilm.setNotePersonnelle(film.getNotePersonnelle());
        if (film.getCommentaire() != null) existingFilm.setCommentaire(film.getCommentaire());
        if (film.getFavori() != null) existingFilm.setFavori(film.getFavori());

        return filmRepository.save(existingFilm);
    }

    public boolean deleteFilm(Long id) {
        if (!filmRepository.existsById(id)) {
            return false;
        }
        filmRepository.deleteById(id);
        return true;
    }
}
