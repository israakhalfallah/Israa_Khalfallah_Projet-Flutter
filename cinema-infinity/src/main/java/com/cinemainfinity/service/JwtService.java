package com.cinemainfinity.service;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.io.ByteArrayInputStream;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.security.PublicKey;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.time.Duration;
import java.util.Base64;
import java.util.Date;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Service
public class JwtService {

    private static final String FIREBASE_CERTS_URL =
            "https://www.googleapis.com/robot/v1/metadata/x509/securetoken@system.gserviceaccount.com";
    private static final long CERTS_CACHE_TTL_MS = 3600_000L; // 1 heure

    @Value("${jwt.secret}")
    private String secret;

    @Value("${firebase.project-id:cinetrack-1a299}")
    private String firebaseProjectId;

    private final Map<String, PublicKey> firebaseKeysCache = new ConcurrentHashMap<>();
    private volatile long lastCertsFetchMs = 0L;
    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(5))
            .build();

    private SecretKey getSigningKey() {
        return Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
    }

    public String generateToken(String email) {
        long maintenant = System.currentTimeMillis();
        return Jwts.builder()
                .subject(email)
                .issuedAt(new Date(maintenant))
                .expiration(new Date(maintenant + 86400000))
                .signWith(getSigningKey())
                .compact();
    }

    /**
     * Verifie soit un token Firebase Authentication (RS256),
     * soit un token JWT local genere par /api/auth/login (HS256),
     * et retourne l'identifiant utilisateur (UID Firebase ou email).
     */
    public Claims extractFirebaseClaims(String token) {
        String kid = extractKidFromHeader(token);
        if (kid != null) {
            return verifyFirebaseToken(token, kid);
        }
        return null;
    }

    public String extractEmail(String token) {
        String kid = extractKidFromHeader(token);
        if (kid != null) {
            Claims firebaseClaims = verifyFirebaseToken(token, kid);
            if (firebaseClaims != null) {
                return firebaseClaims.getSubject();
            }
        }

        Claims claims = Jwts.parser()
                .verifyWith(getSigningKey())
                .build()
                .parseSignedClaims(token)
                .getPayload();

        return claims.getSubject();
    }

    private Claims verifyFirebaseToken(String token, String kid) {
        try {
            PublicKey publicKey = getFirebasePublicKey(kid);
            if (publicKey == null) {
                return null;
            }
            return Jwts.parser()
                    .verifyWith(publicKey)
                    .requireIssuer("https://securetoken.google.com/" + firebaseProjectId)
                    .requireAudience(firebaseProjectId)
                    .build()
                    .parseSignedClaims(token)
                    .getPayload();
        } catch (Exception e) {
            return null;
        }
    }

    private String extractKidFromHeader(String token) {
        try {
            String[] parts = token.split("\\.");
            if (parts.length < 2) return null;
            String headerJson = new String(
                    Base64.getUrlDecoder().decode(parts[0]),
                    StandardCharsets.UTF_8
            );
            Matcher m = Pattern.compile("\"kid\"\\s*:\\s*\"([^\"]+)\"").matcher(headerJson);
            return m.find() ? m.group(1) : null;
        } catch (Exception e) {
            return null;
        }
    }

    private PublicKey getFirebasePublicKey(String kid) {
        long now = System.currentTimeMillis();
        if (!firebaseKeysCache.containsKey(kid) || (now - lastCertsFetchMs) > CERTS_CACHE_TTL_MS) {
            refreshFirebaseCerts();
        }
        return firebaseKeysCache.get(kid);
    }

    private synchronized void refreshFirebaseCerts() {
        try {
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(FIREBASE_CERTS_URL))
                    .timeout(Duration.ofSeconds(5))
                    .GET()
                    .build();

            HttpResponse<String> response = httpClient.send(
                    request,
                    HttpResponse.BodyHandlers.ofString()
            );

            if (response.statusCode() == 200 && response.body() != null) {
                CertificateFactory cf = CertificateFactory.getInstance("X.509");
                Pattern p = Pattern.compile(
                        "\"([^\"]+)\"\\s*:\\s*\"(-----BEGIN CERTIFICATE-----[^\"]+)\""
                );
                Matcher m = p.matcher(response.body());
                Map<String, PublicKey> freshKeys = new ConcurrentHashMap<>();

                while (m.find()) {
                    String keyId = m.group(1);
                    String pem = m.group(2).replace("\\n", "\n");
                    X509Certificate cert = (X509Certificate) cf.generateCertificate(
                            new ByteArrayInputStream(pem.getBytes(StandardCharsets.UTF_8))
                    );
                    freshKeys.put(keyId, cert.getPublicKey());
                }

                if (!freshKeys.isEmpty()) {
                    firebaseKeysCache.clear();
                    firebaseKeysCache.putAll(freshKeys);
                    lastCertsFetchMs = System.currentTimeMillis();
                }
            }
        } catch (Exception ignored) {
            // Garde l'ancien cache si le rafraichissement echoue
        }
    }
}