package com.cinemainfinity.config;

import com.cinemainfinity.entity.Utilisateur;
import com.cinemainfinity.repository.UtilisateurRepository;
import com.cinemainfinity.service.JwtService;
import io.jsonwebtoken.Claims;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.List;

public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtService jwtService;
    private final UtilisateurRepository utilisateurRepository;
    private final PasswordEncoder passwordEncoder;

    public JwtAuthenticationFilter(
            JwtService jwtService,
            UtilisateurRepository utilisateurRepository,
            PasswordEncoder passwordEncoder) {
        this.jwtService = jwtService;
        this.utilisateurRepository = utilisateurRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain)
            throws ServletException, IOException {

        String header = request.getHeader("Authorization");

        if (header != null && header.startsWith("Bearer ")) {
            String token = header.substring(7);

            try {
                Claims firebaseClaims = jwtService.extractFirebaseClaims(token);
                String principal = null;

                if (firebaseClaims != null) {
                    principal = firebaseClaims.getSubject();
                    String email = firebaseClaims.get("email", String.class);
                    String fullName = firebaseClaims.get("name", String.class);
                    syncFirebaseUserByEmail(email, fullName);
                } else {
                    principal = jwtService.extractEmail(token);
                }

                if (principal != null &&
                        SecurityContextHolder.getContext().getAuthentication() == null) {

                    UsernamePasswordAuthenticationToken authentication =
                            new UsernamePasswordAuthenticationToken(
                                    principal, null, List.of());

                    authentication.setDetails(
                            new WebAuthenticationDetailsSource()
                                    .buildDetails(request));

                    SecurityContextHolder.getContext()
                            .setAuthentication(authentication);
                }

            } catch (Exception e) {
                SecurityContextHolder.clearContext();
            }
        }

        filterChain.doFilter(request, response);
    }

    private void syncFirebaseUserByEmail(String email, String fullName) {
        if (email == null || email.isBlank()) return;
        if (utilisateurRepository.existsByEmail(email)) return;

        String cleanName = (fullName != null && !fullName.isBlank())
                ? fullName.trim()
                : email.split("@")[0];
        String[] parts = cleanName.split("\\s+", 2);
        String prenom = parts[0];
        String nom = parts.length > 1 ? parts[1] : prenom;

        Utilisateur u = new Utilisateur();
        u.setEmail(email.trim());
        u.setPrenom(prenom);
        u.setNom(nom);
        u.setMotDePasse(passwordEncoder.encode("FIREBASE_AUTH"));
        utilisateurRepository.save(u);
    }
}