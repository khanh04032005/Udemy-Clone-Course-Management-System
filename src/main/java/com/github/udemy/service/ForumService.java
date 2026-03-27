package com.github.udemy.service;

import org.springframework.stereotype.Service;

import com.github.udemy.domain.dto.ForumResult;
import com.github.udemy.repository.ForumRepository;

@Service
public class ForumService {

    private final ForumRepository repo;

    public ForumService(ForumRepository repo) {
        this.repo = repo;
    }

    public ForumResult getForum(int forumId) {
        return repo.execGetForumDetail(forumId);
    }
}
