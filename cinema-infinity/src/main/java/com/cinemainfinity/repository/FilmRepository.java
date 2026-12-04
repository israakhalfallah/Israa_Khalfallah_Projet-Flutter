package com.cinemainfinity.repository;

import com.cinemainfinity.entity.Film;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FilmRepository extends JpaRepository<Film, Long> {
    List<Film> findByStatut(String statut);

    List<Film> findByUserUid(String userUid);

    List<Film> findByUserUidAndStatut(String userUid, String statut);

    List<Film> findByUserUidAndFavoriTrue(String userUid);

    Optional<Film> findByUserUidAndTmdbIdAndMediaType(
            String userUid,
            Long tmdbId,
            String mediaType
    );
}