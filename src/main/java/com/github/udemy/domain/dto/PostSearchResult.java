package com.github.udemy.domain.dto;

import java.time.LocalDateTime;

public class PostSearchResult {

    private Integer postId;
    private int forumId;
    private String forumName;
    private int userId;
    private String userName;
    private String title;
    private String content;
    private LocalDateTime createdAt;
    private Long replyCount;

    public PostSearchResult(Integer postId, int forumId, String forumName,
            int userId, String userName,
            String title, String content,
            LocalDateTime createdAt, Long replyCount) {
        this.postId = postId;
        this.forumId = forumId;
        this.forumName = forumName;
        this.userId = userId;
        this.userName = userName;
        this.title = title;
        this.content = content;
        this.createdAt = createdAt;
        this.replyCount = replyCount;
    }

    public Integer getPostId() {
        return postId;
    }

    public void setPostId(Integer postId) {
        this.postId = postId;
    }

    public int getForumId() {
        return forumId;
    }

    public void setForumId(int forumId) {
        this.forumId = forumId;
    }

    public String getForumName() {
        return forumName;
    }

    public void setForumName(String forumName) {
        this.forumName = forumName;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public Long getReplyCount() {
        return replyCount;
    }

    public void setReplyCount(Long replyCount) {
        this.replyCount = replyCount;
    }

}
