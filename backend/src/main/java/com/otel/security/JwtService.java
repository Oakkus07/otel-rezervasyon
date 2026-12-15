package com.otel.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;

@Service
public class JwtService {
    private final SecretKey key;
    private final long expirationMs;

    public JwtService(
            @Value("${app.jwt.secret}") String secret,
            @Value("${app.jwt.expiration-ms}") long expirationMs
    ) {
        this.key = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
        this.expirationMs = expirationMs;
    }

    public String generateToken(AppPrincipal principal) {
        Date now = new Date();
        Date exp = new Date(now.getTime() + expirationMs);
        var builder = Jwts.builder()
                .subject(principal.kullaniciAdi())
                .claim("uid", principal.kullaniciId())
                .claim("rol", principal.rol())
                .issuedAt(now)
                .expiration(exp);
        if (principal.misafirId() != null) {
            builder.claim("misafirId", principal.misafirId());
        }
        if (principal.personelId() != null) {
            builder.claim("personelId", principal.personelId());
        }
        return builder.signWith(key).compact();
    }

    public AppPrincipal parseToken(String token) {
        Claims claims = Jwts.parser()
                .verifyWith(key)
                .build()
                .parseSignedClaims(token)
                .getPayload();
        return new AppPrincipal(
                claims.get("uid", Integer.class),
                claims.getSubject(),
                claims.get("rol", String.class),
                claims.get("misafirId", Integer.class),
                claims.get("personelId", Integer.class)
        );
    }
}
