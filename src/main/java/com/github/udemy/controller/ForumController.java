package com.github.udemy.controller;

import java.util.Map;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.github.udemy.domain.dto.ForumResult;
import com.github.udemy.service.ForumService;

@RestController
@RequestMapping("/forum")
public class ForumController {

    private final ForumService service;

    public ForumController(ForumService service) {
        this.service = service;
    }

    @GetMapping("/{forumId}")
    public ResponseEntity<?> getForum(@PathVariable int forumId) {
        ForumResult res = service.getForum(forumId);
        if (res.getForumId() == 0 || res.getName() == null) {
            return ResponseEntity.status(404).body(Map.of(
                    "message", "Forum not found"));
        }
        return ResponseEntity.ok(res);
    }
}