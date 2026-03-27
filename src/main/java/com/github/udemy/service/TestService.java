package com.github.udemy.service;

import com.github.udemy.domain.dto.CreateTestRequest;
import com.github.udemy.domain.dto.UpdateTestRequest;
import com.github.udemy.domain.dto.TestDTO;
import com.github.udemy.domain.entity.Test;
import com.github.udemy.repository.TestRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class TestService {

    private final TestRepository repository;

    public TestService(TestRepository repository) {
        this.repository = repository;
    }

    @Transactional
    public Integer createTest(CreateTestRequest request) {
        return repository.addTest(
                request.getCourseId(),
                request.getTitle(),
                request.getDescription(),
                request.getTimeLimit(),
                request.getPassScore(),
                request.getWeight()
        );
    }

    @Transactional
    public void updateTest(UpdateTestRequest request) {
        repository.updateTest(
                request.getTestId(),
                request.getCourseId(),
                request.getTitle(),
                request.getDescription(),
                request.getTimeLimit(),
                request.getPassScore(),
                request.getWeight()
        );
    }

    @Transactional
    public void deleteTest(Integer testId, Integer courseId) {
        repository.deleteTest(testId, courseId);
    }

    public List<TestDTO> getTestsByCourseId(Integer courseId) {
        List<Test> tests = repository.getTestsByCourseId(courseId);

        return tests.stream().map(test -> {
            TestDTO dto = new TestDTO(); // khởi tạo rỗng
            dto.setTestId(test.getTestId());
            dto.setCourseId(test.getCourseId());
            dto.setTitle(test.getTitle());
            dto.setDescription(test.getDescription());
            dto.setTimeLimit(test.getTimeLimit());
            dto.setPassScore(test.getPassScore());
            dto.setWeight(test.getWeight());

            List<Integer> questionIds = repository.getQuestionIdsByTestId(test.getTestId());
            dto.setQuestionIds(questionIds);

            return dto;
        }).toList();
    }

    public Object getTestById(Integer testId) {
        Test test = repository.getTestById((testId));

        TestDTO dto = new TestDTO(); // khởi tạo rỗng
        dto.setTestId(test.getTestId());
        dto.setCourseId(test.getCourseId());
        dto.setTitle(test.getTitle());
        dto.setDescription(test.getDescription());
        dto.setTimeLimit(test.getTimeLimit());
        dto.setPassScore(test.getPassScore());
        dto.setWeight(test.getWeight());

        List<Integer> questionIds = repository.getQuestionIdsByTestId(test.getTestId());
        dto.setQuestionIds(questionIds);

        return dto;
    }
}
