package com.github.udemy.domain.dto;

public class CourseResponse {
    private int courseId;
    private String title;
    private String description;
    private String publishedDate;

    private int instructorId;
    private String instructorName;

    private boolean isEnrolled; // 1 = enrolled
    private boolean hasCertificate; // 1 = certified

    public CourseResponse(
            int courseId,
            String title,
            String description,
            String publishedDate,
            int instructorId,
            String instructorName,
            boolean isEnrolled,
            boolean hasCertificate) {

        this.courseId = courseId;
        this.title = title;
        this.description = description;
        this.publishedDate = publishedDate;
        this.instructorId = instructorId;
        this.instructorName = instructorName;
        this.isEnrolled = isEnrolled;
        this.hasCertificate = hasCertificate;
    }

    // --- GETTER & SETTER ---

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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPublishedDate() {
        return publishedDate;
    }

    public void setPublishedDate(String publishedDate) {
        this.publishedDate = publishedDate;
    }

    public int getInstructorId() {
        return instructorId;
    }

    public void setInstructorId(int instructorId) {
        this.instructorId = instructorId;
    }

    public String getInstructorName() {
        return instructorName;
    }

    public void setInstructorName(String instructorName) {
        this.instructorName = instructorName;
    }

    public boolean isEnrolled() {
        return isEnrolled;
    }

    public void setEnrolled(boolean enrolled) {
        isEnrolled = enrolled;
    }

    public boolean isHasCertificate() {
        return hasCertificate;
    }

    public void setHasCertificate(boolean hasCertificate) {
        this.hasCertificate = hasCertificate;
    }
}
