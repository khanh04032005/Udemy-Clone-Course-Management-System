package com.github.udemy.domain.dto;

import lombok.Data;

@Data
public class ForumPostResult {
    public int postId;
    public String title;
    public String content;
    public String createdAt;
    public int userId;
    public String userName;
    public int replyCount;

    public ForumPostResult(int postId, String title, String content,
            String createdAt, int userId, String userName, int replyCount) {
        this.postId = postId;
        this.title = title;
        this.content = content;
        this.createdAt = createdAt;
        this.userId = userId;
        this.userName = userName;
        this.replyCount = replyCount;
    }
}
