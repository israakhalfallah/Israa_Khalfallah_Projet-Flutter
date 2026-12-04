package com.cinemainfinity.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import java.time.LocalDate;

@Entity
@Table(name = "films")
public class Film {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank
    private String titre;

    @Column(length = 2000)
    private String description;

    private String genre;

    private LocalDate dateSortie;

    private Integer duree;

    // Statut : "avoir", "encours", "vu" (ou null si uniquement favori)
    private String statut;

    // Champs pour la liaison avec Flutter & TMDB
    private Long tmdbId;

    // "movie" ou "tv"
    private String mediaType;

    private String posterPath;

    // Note publique TMDB
    private Double voteAverage;

    // Note personnelle de l'utilisateur (1.0 a 10.0)
    private Double notePersonnelle;

    private String commentaire;

    private Boolean favori = false;

    // UID Firebase ou email de l'utilisateur proprietaire
    private String userUid;

    private LocalDate dateAjout;

    public Film() {
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTitre() { return titre; }
    public void setTitre(String titre) { this.titre = titre; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }

    public LocalDate getDateSortie() { return dateSortie; }
    public void setDateSortie(LocalDate dateSortie) { this.dateSortie = dateSortie; }

    public Integer getDuree() { return duree; }
    public void setDuree(Integer duree) { this.duree = duree; }

    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }

    public Long getTmdbId() { return tmdbId; }
    public void setTmdbId(Long tmdbId) { this.tmdbId = tmdbId; }

    public String getMediaType() { return mediaType; }
    public void setMediaType(String mediaType) { this.mediaType = mediaType; }

    public String getPosterPath() { return posterPath; }
    public void setPosterPath(String posterPath) { this.posterPath = posterPath; }

    public Double getVoteAverage() { return voteAverage; }
    public void setVoteAverage(Double voteAverage) { this.voteAverage = voteAverage; }

    public Double getNotePersonnelle() { return notePersonnelle; }
    public void setNotePersonnelle(Double notePersonnelle) { this.notePersonnelle = notePersonnelle; }

    public String getCommentaire() { return commentaire; }
    public void setCommentaire(String commentaire) { this.commentaire = commentaire; }

    public Boolean getFavori() { return favori; }
    public void setFavori(Boolean favori) { this.favori = favori; }

    public String getUserUid() { return userUid; }
    public void setUserUid(String userUid) { this.userUid = userUid; }

    public LocalDate getDateAjout() { return dateAjout; }
    public void setDateAjout(LocalDate dateAjout) { this.dateAjout = dateAjout; }
}