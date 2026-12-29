package com.otel.unit;

import com.otel.exception.SqlErrorTranslator;
import org.junit.jupiter.api.Test;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;

import java.sql.SQLException;

import static org.junit.jupiter.api.Assertions.assertEquals;

class SqlErrorTranslatorTest {
    private final SqlErrorTranslator translator = new SqlErrorTranslator();

    @Test
    void sqlState45000ShouldMapToConflict() {
        SQLException sqlEx = new SQLException("Cakisan rezervasyon mevcut.", "45000", 1644);
        DataIntegrityViolationException ex = new DataIntegrityViolationException("error", sqlEx);

        SqlErrorTranslator.TranslatedError result = translator.translate(ex);
        assertEquals(HttpStatus.CONFLICT, result.status());
        assertEquals("Cakisan rezervasyon mevcut.", result.message());
    }

    @Test
    void duplicateKey1062ShouldMapToConflict() {
        SQLException sqlEx = new SQLException("Duplicate entry", "23000", 1062);
        DataIntegrityViolationException ex = new DataIntegrityViolationException("error", sqlEx);

        SqlErrorTranslator.TranslatedError result = translator.translate(ex);
        assertEquals(HttpStatus.CONFLICT, result.status());
    }

    @Test
    void checkViolation3819ShouldMapToBadRequest() {
        SQLException sqlEx = new SQLException("Check constraint violated", "HY000", 3819);
        DataIntegrityViolationException ex = new DataIntegrityViolationException("error", sqlEx);

        SqlErrorTranslator.TranslatedError result = translator.translate(ex);
        assertEquals(HttpStatus.BAD_REQUEST, result.status());
    }
}
