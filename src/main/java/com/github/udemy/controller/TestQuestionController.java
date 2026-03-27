package com.github.udemy.controller;

import com.github.udemy.domain.dto.*;
import com.github.udemy.service.TestQuestionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/tests/{testId}/questions")
public class TestQuestionController {

    private final TestQuestionService service;

    public TestQuestionController(TestQuestionService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<?> addQuestion(@PathVariable Integer testId,
                                         @RequestBody AddTestQuestionRequest request) {
        request.setTestId(testId);
        service.addQuestionToTest(request);
        return ResponseEntity.ok(Map.of("message", "Question added to test successfully"));
    }

    @DeleteMapping("/{questionId}")
    public ResponseEntity<?> deleteQuestion(@PathVariable Integer testId,
                                            @PathVariable Integer questionId,
                                            @RequestParam Integer courseId) {
        DeleteTestQuestionRequest request = new DeleteTestQuestionRequest();
        request.setTestId(testId);
        request.setCourseId(courseId);
        request.setQuestionId(questionId);
        service.deleteQuestionFromTest(request);
        return ResponseEntity.ok(Map.of("message", "Question removed from test successfully"));
    }

    @GetMapping
    public ResponseEntity<List<Integer>> getQuestionIds(@PathVariable Integer testId) {
        List<Integer> questionIds = service.getQuestionIdsByTestId(testId);
        return ResponseEntity.ok(questionIds);
    }
}
