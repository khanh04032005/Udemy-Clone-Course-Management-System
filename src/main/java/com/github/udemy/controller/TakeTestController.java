package com.github.udemy.controller;

import com.github.udemy.domain.dto.TakeTestDTO;
import com.github.udemy.domain.dto.TakeTestRequest;
import com.github.udemy.service.TakeTestService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/tests")
public class TakeTestController {

    private final TakeTestService service;

    public TakeTestController(TakeTestService service) {
        this.service = service;
    }

    @PostMapping("/{testId}/take")
    public ResponseEntity<?> addTakeTest(@PathVariable Integer testId,
                                         @RequestBody TakeTestRequest request) {
        request.setTestId(testId);
        service.addTakeTest(request);
        return ResponseEntity.ok(Map.of("message", "TakeTest added successfully"));
    }

    @GetMapping("/{testId}/take/{studentId}")
    public ResponseEntity<Map<String, Object>> getStudentGrade(
            @PathVariable Integer testId,
            @PathVariable Integer studentId,
            @RequestParam(required = false) Integer courseId
    ) {
        Double grade = service.getGradeForStudent(testId, studentId, courseId);

        if (grade == null) {
            return ResponseEntity.status(404).body(Map.of("message", "Grade not found"));
        }
        else {
            Map<String, Object> response = new HashMap<>();
            response.put("testId", testId);
            response.put("studentId", studentId);
            response.put("courseId", courseId);
            response.put("grade", grade);
            return ResponseEntity.ok(response);
        }
    }


    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<TakeTestDTO>> getByStudent(
            @PathVariable Integer studentId,
            @RequestParam(required = false) Integer courseId
    ) {
        List<TakeTestDTO> list = service.getTakeTestsByStudent(studentId, courseId);
        return ResponseEntity.ok(list);
    }

    @GetMapping("/{testId}/takes")
    public ResponseEntity<List<TakeTestDTO>> getByTest(@PathVariable Integer testId) {
        List<TakeTestDTO> list = service.getTakeTestsByTest(testId);
        return ResponseEntity.ok(list);
    }
}
