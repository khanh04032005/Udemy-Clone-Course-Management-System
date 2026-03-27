package com.github.udemy.domain.dto;

import java.util.ArrayList;
import java.util.List;

import lombok.Data;

@Data
public class ForumResult {
    public int forumId;
    public String name;
    public String description;
    public int courseId;

    public List<ForumPostResult> posts = new ArrayList<>();
}
