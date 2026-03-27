package com.github.udemy.domain.dto;

public class StudentCourseResponse {
    private int courseId;
    private String title;
    private String instructorName;
    private String forumName;
    private boolean hasCertificate;
    private Double rating;
    private String comment;
    private String date;

    public StudentCourseResponse(int courseId, String title, String instructorName, String forumName,
            boolean hasCertificate, Double rating, String comment, String date) {
        this.courseId = courseId;
        this.title = title;
        this.instructorName = instructorName;
        this.forumName = forumName;
        this.hasCertificate = hasCertificate;
        this.rating = rating;
        this.comment = comment;
        this.date = date;
    }

    public int getCourseId() {
        return courseId;
    }

    public void setCourseId(int courseId) {
        this.courseId = courseId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getInstructorName() {
        return instructorName;
    }

    public void setInstructorName(String instructorName) {
        this.instructorName = instructorName;
    }

    public String getForumName() {
        return forumName;
    }

    public void setForumName(String forumName) {
        this.forumName = forumName;
    }

    public boolean isHasCertificate() {
        return hasCertificate;
    }

    public void setHasCertificate(boolean hasCertificate) {
        this.hasCertificate = hasCertificate;
    }

    public Double getRating() {
        return rating;
    }

    public void setRating(Double rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

}