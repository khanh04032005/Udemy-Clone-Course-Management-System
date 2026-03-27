package com.github.udemy.domain.dto;

public class CreateReplyRequest {
    private int postId;
    private int forumId;
    private int userId;
    private String content;

    public CreateReplyRequest(int postId, int forumId, int userId, String content) {
        this.postId = postId;
        this.forumId = forumId;
        this.userId = userId;
        this.content = content;
    }

    public int getPostId() {
        return postId;
    }

    public void setPostId(int postId) {
        this.postId = postId;
    }

    public int getForumId() {
        return forumId;
    }

    public void setForumId(int forumId) {
        this.forumId = forumId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

}
