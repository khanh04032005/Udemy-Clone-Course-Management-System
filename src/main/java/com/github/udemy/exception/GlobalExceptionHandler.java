package com.github.udemy.exception;

import org.springframework.dao.DataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.Map;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(DataAccessException.class)
    public ResponseEntity<?> handleDataAccessException(DataAccessException ex) {

        String message = ex.getMostSpecificCause().getMessage();

        if (message.contains("Invalid email or password"))
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("error", extractCleanSqlMessage(message)));

        if (message.contains("does not exist"))
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("error", extractCleanSqlMessage(message)));

        if (message.contains("cannot be empty"))
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("error", extractCleanSqlMessage(message)));

        if (message.contains("cannot create a post"))
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("error", extractCleanSqlMessage(message)));

        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(Map.of("error", "Database error: " + extractCleanSqlMessage(message)));
    }

    private String extractCleanSqlMessage(String raw) {
        if (raw == null)
            return "Unknown error";
        int idx = raw.indexOf("]");
        if (idx > 0 && idx + 2 < raw.length()) {
            return raw.substring(idx + 1).trim();
        }
        return raw;
    }
}
