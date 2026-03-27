package com.github.udemy.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.github.udemy.domain.dto.CreateEnrollRequest;
import com.github.udemy.domain.dto.UpdateEnrollRequest;
import com.github.udemy.service.EnrollmentService;
import com.github.udemy.service.StudentService;

@RestController
@RequestMapping("/student")
public class StudentController {
    private final EnrollmentService service;
    private final StudentService studentService;

    public StudentController(EnrollmentService service, StudentService studentService) {
        this.service = service;
        this.studentService = studentService;
    }

    @PostMapping("/enroll")
    public ResponseEntity<?> create(@RequestBody CreateEnrollRequest req) {
        service.createEnrollment(req.getCourseId(), req.getStudentId(), req.getRating(), req.getComment(),
                req.getDate());
        return ResponseEntity.ok("Enrollment created");
    }

    @PutMapping("/review-course")
    public ResponseEntity<?> update(@RequestBody UpdateEnrollRequest req) {
        service.updateFeedback(req.getCourseId(), req.getStudentId(), req.getRating(), req.getComment());
        return ResponseEntity.ok("Enrollment updated");
    }

    @DeleteMapping("/delete-enrollment")
    public ResponseEntity<?> delete(
            @RequestParam int courseId,
            @RequestParam int studentId) {
        service.deleteEnrollment(courseId, studentId);
        return ResponseEntity.ok("Enrollment deleted");
    }

    @GetMapping("/{studentId}/my-courses")
    public ResponseEntity<?> myCourses(@PathVariable int studentId) {
        return ResponseEntity.ok(studentService.getMyCourses(studentId));
    }

    @GetMapping("/{studentId}/certificates")
    public ResponseEntity<?> certificates(@PathVariable int studentId) {
        return ResponseEntity.ok(studentService.getCertificates(studentId));
    }

    @GetMapping("/{studentId}/courses")
    public ResponseEntity<?> getAllCourses(
            @PathVariable int studentId) {
        return ResponseEntity.ok(studentService.getCourses(studentId));
    }

}
