package com.otel.unit;

import com.otel.security.AppPrincipal;
import com.otel.security.JwtService;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

class JwtServiceTest {
    private static final String TEST_SECRET = "otel-rezervasyon-test-gizli-anahtar-2026-en-az-32";

    @Test
    void tokenCreateAndParseShouldPreservePrincipal() {
        JwtService jwtService = new JwtService(TEST_SECRET, 3600000L);
        AppPrincipal principal = new AppPrincipal(1, "yonetici", "yonetici", null, 1);

        String token = jwtService.generateToken(principal);
        assertNotNull(token);

        AppPrincipal parsed = jwtService.parseToken(token);
        assertEquals("yonetici", parsed.kullaniciAdi());
        assertEquals("yonetici", parsed.rol());
        assertEquals(1, parsed.personelId());
    }

    @Test
    void invalidTokenShouldThrowException() {
        JwtService jwtService = new JwtService(TEST_SECRET, 3600000L);
        assertThrows(Exception.class, () -> jwtService.parseToken("gecersiz.jwt.token"));
    }
}
