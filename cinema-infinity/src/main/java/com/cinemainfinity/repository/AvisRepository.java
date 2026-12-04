package com.cinemainfinity.repository;

import com.cinemainfinity.entity.Avis;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface AvisRepository extends JpaRepository<Avis, Long> {

    List<Avis> findByFilmId(Long filmId);

    List<Avis> findByUtilisateurId(Long utilisateurId);

    Optional<Avis> findByFilmIdAndUserUid(Long filmId, String userUid);
}