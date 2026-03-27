package com.github.udemy.service;

import com.github.udemy.repository.AuthRepository;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class AuthService {

    private final AuthRepository repo;

    public AuthService(AuthRepository repo) {
        this.repo = repo;
    }

    public Map<String, Object> login(String email, String password) {

        Object[] row = repo.login(email, password);

        if (row == null) {
            throw new RuntimeException("Invalid email or password");
        }

        return Map.of(
                "id", (int) row[0],
                "name", (String) row[1],
                "role", (String) row[2]);
    }
}
