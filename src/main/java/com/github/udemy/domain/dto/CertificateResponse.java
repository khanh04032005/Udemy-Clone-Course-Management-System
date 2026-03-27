package com.github.udemy.domain.dto;

public class CertificateResponse {
    private int certificateId;
    private int courseId;
    private String courseName;
    private String rank;
    private String dateOfIssue;

    public CertificateResponse(int certificateId, int courseId, String courseName, String rank, String dateOfIssue) {
        this.certificateId = certificateId;
        this.courseId = courseId;
        this.courseName = courseName;
        this.rank = rank;
        this.dateOfIssue = dateOfIssue;
    }

    public int getCertificateId() {
        return certificateId;
    }

    public void setCertificateId(int certificateId) {
        this.certificateId = certificateId;
    }

    public int getCourseId() {
        return courseId;
    }

    public void setCourseId(int courseId) {
        this.courseId = courseId;
    }

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public String getRank() {
        return rank;
    }

    public void setRank(String rank) {
        this.rank = rank;
    }

    public String getDateOfIssue() {
        return dateOfIssue;
    }

    public void setDateOfIssue(String dateOfIssue) {
        this.dateOfIssue = dateOfIssue;
    }

}
