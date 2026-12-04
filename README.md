CinéTrack – Projets Flutter et SOA

À propos du dépôt

Ce dépôt contient deux projets académiques réalisés dans le cadre de la formation DSI.

Les projets sont organisés dans deux dossiers distincts :

Projets

1. CinéTrack – Application Flutter

Dossier : CinéTrack_Project/my_app

CinéTrack est une application mobile conçue pour permettre aux utilisateurs de découvrir des films et des séries télévisées et de gérer leurs listes de visionnage personnelles.

Technologies utilisées :

Flutter

Dart

Firebase

API REST

Fonctionnalités principales :

Inscription et connexion des utilisateurs

Consultation des films et des séries télévisées

Recherche de contenus

Consultation des détails des films et des séries

Gestion des favoris et des listes de visionnage

Suivi des contenus déjà regardés

Consultation des statistiques

2. Cinema Infinity – Backend Spring Boot / SOA

Dossier : cinema_infinity

Ce projet contient la partie backend développée avec Spring Boot en utilisant une architecture orientée services (SOA).

Technologies utilisées :

Java

Spring Boot

Spring Data JPA

MySQL

Maven

Authentification JWT

Objectifs principaux :

Fournir des services backend

Gérer les données de l'application

Assurer l'authentification des utilisateurs

Exposer des API REST
remarque :
1. Configuration de la base de données

Démarrer MySQL et créer la base de données suivante :

CREATE DATABASE cinema_infinity;

Vérifier les paramètres de connexion dans src/main/resources/application.properties :

spring.datasource.url=jdbc:mysql://localhost:3306/cinema_infinity?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=

Adapter le nom d'utilisateur et le mot de passe selon la configuration MySQL locale.

2. Configuration de la clé secrète JWT

Pour des raisons de sécurité, la clé JWT n'est pas enregistrée dans le dépôt GitHub.

Dans le fichier application.properties, la configuration est :

jwt.secret=${JWT_SECRET}

Ouvrir CMD dans le dossier du projet cinema-infinity, puis générer une clé secrète aléatoire avec cette commande :

powershell -NoProfile -Command "$rng = [System.Security.Cryptography.RandomNumberGenerator]::Create(); $bytes = New-Object byte[] 32; $rng.GetBytes($bytes); [Convert]::ToBase64String($bytes)"

Copier la clé générée, puis définir la variable d'environnement dans la même fenêtre CMD :

set "JWT_SECRET=${JWT_SECRET}"

Remplacer ${JWT_SECRET} par la clé générée à l'étape précédente.

Important : garder cette fenêtre CMD ouverte pour conserver la variable d'environnement.

3. Lancement du backend

Structure du dépôt

Israa_Khalfallah_Projet-Flutter/
│
├── CinéTrack_Project/
│   └── my_app/
│
├── cinema_infinity/
│
└── README.md

Projet académique

Étudiante : Israa Khalfallah
