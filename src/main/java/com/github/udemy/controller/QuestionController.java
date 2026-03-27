package com.github.udemy.controller;

import com.github.udemy.domain.dto.*;
import com.github.udemy.service.QuestionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/questions")
public class QuestionController {

    private final QuestionService service;

    public QuestionController(QuestionService service) {
        this.service = service;
    }

    // --- Question ---

    @PostMapping
    public ResponseEntity<?> createQuestion(@RequestBody CreateQuestionRequest request) {
        int questionId = service.createQuestion(request);
        return ResponseEntity.ok(Map.of(
                "message", "Question added successfully",
                "questionId", questionId));
    }

    @GetMapping
    public ResponseEntity<?> getQuestions(
            @RequestParam(required = false) Integer courseId,
            @RequestParam(required = false) Integer instructorId) {

        if (courseId != null) {
            return ResponseEntity.ok(service.getQuestionsByCourseId(courseId));
        } else if (instructorId != null) {
            return ResponseEntity.ok(service.getQuestionsByInstructorId(instructorId));
        } else {
            return ResponseEntity.badRequest().body(Map.of("message", "Missing parameters"));
        }
    }

    @GetMapping("/{id}")
    public ResponseEntity<QuestionDTO> getQuestion(@PathVariable("id") int questionId) {
        Optional<QuestionDTO> questionOpt = service.getQuestionById(questionId);
        return questionOpt.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> updateQuestion(
            @PathVariable("id") int questionId,
            @RequestBody UpdateQuestionRequest request) {
        request.setQuestionId(questionId);
        service.updateQuestion(request);
        return ResponseEntity.ok(Map.of("message", "Question updated successfully"));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteQuestion(@PathVariable("id") int questionId,
            @RequestParam int instructorId) {
        service.deleteQuestion(questionId, instructorId);
        return ResponseEntity.ok(Map.of("message", "Question deleted successfully"));
    }

    // --- Option ---

    @PostMapping("/{questionId}/options")
    public ResponseEntity<?> addOption(@PathVariable int questionId,
            @RequestBody AddOptionRequest request) {
        request.setQuestionId(questionId);
        int optionId = service.addOption(request);
        return ResponseEntity.ok(Map.of(
                "message", "Option added successfully",
                "optionId", optionId));
    }

    @PutMapping("/{questionId}/options/{optionId}")
    public ResponseEntity<?> updateOption(@PathVariable int questionId,
            @PathVariable int optionId,
            @RequestBody UpdateOptionRequest request) {
        request.setOptionId(optionId);
        service.updateOption(optionId, request.getInstructorId(), request.getContent(), request.isCorrect());
        return ResponseEntity.ok(Map.of("message", "Option updated successfully"));
    }

    @DeleteMapping("/{questionId}/options/{optionId}")
    public ResponseEntity<?> deleteOption(@PathVariable int questionId,
            @PathVariable int optionId,
            @RequestParam int instructorId) {
        service.deleteOption(optionId, instructorId);
        return ResponseEntity.ok(Map.of("message", "Option deleted successfully"));
    }
}
