package com.otel.exception;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;

import java.sql.SQLException;

@Component
public class SqlErrorTranslator {
    public record TranslatedError(HttpStatus status, String message) {}

    public TranslatedError translate(Throwable ex) {
        SQLException sqlEx = findSqlException(ex);
        if (sqlEx == null) {
            return new TranslatedError(HttpStatus.INTERNAL_SERVER_ERROR, "Veritabani islemi sirasinda beklenmeyen hata olustu.");
        }

        String sqlState = sqlEx.getSQLState();
        int vendorCode = sqlEx.getErrorCode();
        String msg = sqlEx.getMessage() != null ? sqlEx.getMessage() : "Veritabani hatasi.";

        if ("45000".equals(sqlState)) {
            return new TranslatedError(HttpStatus.CONFLICT, msg);
        }
        if (vendorCode == 1062) {
            return new TranslatedError(HttpStatus.CONFLICT, "Bu kayit zaten mevcut (benzersiz alan ihlali).");
        }
        if (vendorCode == 1451 || vendorCode == 1452) {
            return new TranslatedError(HttpStatus.CONFLICT, "Iliskili kayit kisiti nedeniyle islem yapilamadi.");
        }
        if (vendorCode == 3819) {
            return new TranslatedError(HttpStatus.BAD_REQUEST, "Girilen deger tablo kisit kurallarina uymuyor.");
        }
        return new TranslatedError(HttpStatus.INTERNAL_SERVER_ERROR, msg);
    }

    private SQLException findSqlException(Throwable ex) {
        Throwable current = ex;
        while (current != null) {
            if (current instanceof SQLException sqlException) {
                return sqlException;
            }
            current = current.getCause();
        }
        return null;
    }
}
