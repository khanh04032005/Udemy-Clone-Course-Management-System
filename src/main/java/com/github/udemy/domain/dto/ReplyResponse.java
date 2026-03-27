package com.github.udemy.domain.dto;

public class ReplyResponse {
    private int replyId;
    private int postId;
    private int forumId;
    private int userId;
    private String userName;
    private String content;
    private String time;

    public ReplyResponse(int replyId, int postId, int forumId, int userId, String userName, String content,
            String time) {
        this.replyId = replyId;
        this.postId = postId;
        this.forumId = forumId;
        this.userId = userId;
        this.userName = userName;
        this.content = content;
        this.time = time;
    }

    public int getReplyId() {
        return replyId;
    }

    public void setReplyId(int replyId) {
        this.replyId = replyId;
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

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getTime() {
        return time;
    }

    public void setTime(String time) {
        this.time = time;
    }

}
