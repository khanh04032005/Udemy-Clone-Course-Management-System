package com.github.udemy.domain.dto;

public class CourseRatingResult {
    private int courseId;
    private String courseTitle;
    private String instructorName;
    private Double instructorRating;
    private Long totalEnrollments;
    private Double averageRating;
    private Long totalReviews;

    public CourseRatingResult(int courseId, String courseTitle, String instructorName, Double instructorRating,
            Long totalEnrollments, Double averageRating, Long totalReviews) {
        this.courseId = courseId;
        this.courseTitle = courseTitle;
        this.instructorName = instructorName;
        this.instructorRating = instructorRating;
        this.totalEnrollments = totalEnrollments;
        this.averageRating = averageRating;
        this.totalReviews = totalReviews;
    }

    public int getCourseId() {
        return courseId;
    }

    public void setCourseId(int courseId) {
        this.courseId = courseId;
    }

    public String getCourseTitle() {
        return courseTitle;
    }

    public void setCourseTitle(String courseTitle) {
        this.courseTitle = courseTitle;
    }

    public String getInstructorName() {
        return instructorName;
    }

    public void setInstructorName(String instructorName) {
        this.instructorName = instructorName;
    }

    public Double getInstructorRating() {
        return instructorRating;
    }

    public void setInstructorRating(Double instructorRating) {
        this.instructorRating = instructorRating;
    }

    public Long getTotalEnrollments() {
        return totalEnrollments;
    }

    public void setTotalEnrollments(Long totalEnrollments) {
        this.totalEnrollments = totalEnrollments;
    }

    public Double getAverageRating() {
        return averageRating;
    }

    public void setAverageRating(Double averageRating) {
        this.averageRating = averageRating;
    }

    public Long getTotalReviews() {
        return totalReviews;
    }

    public void setTotalReviews(Long totalReviews) {
        this.totalReviews = totalReviews;
    }

}
