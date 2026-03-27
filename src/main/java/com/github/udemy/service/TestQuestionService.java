package com.github.udemy.service;

import com.github.udemy.domain.dto.AddTestQuestionRequest;
import com.github.udemy.domain.dto.DeleteTestQuestionRequest;
import com.github.udemy.repository.TestRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class TestQuestionService {

    private final TestRepository repository;

    public TestQuestionService(TestRepository repository) {
        this.repository = repository;
    }

    @Transactional
    public void addQuestionToTest(AddTestQuestionRequest request) {
        repository.addTestQuestion(
                request.getTestId(),
                request.getCourseId(),
                request.getQuestionId(),
                request.getInstructorId()
        );
    }

    @Transactional
    public void deleteQuestionFromTest(DeleteTestQuestionRequest request) {
        repository.deleteTestQuestion(
                request.getTestId(),
                request.getCourseId(),
                request.getQuestionId()
        );
    }

    public List<Integer> getQuestionIdsByTestId(Integer testId) {
        return repository.getQuestionIdsByTestId(testId);
    }
}
