package com.github.udemy.service;

import com.github.udemy.domain.entity.TakeTest;
import com.github.udemy.domain.dto.TakeTestDTO;
import com.github.udemy.domain.dto.TakeTestRequest;
import com.github.udemy.domain.entity.TakeTestKey;
import com.github.udemy.repository.TakeTestRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class TakeTestService {

    private final TakeTestRepository repository;

    public TakeTestService(TakeTestRepository repository) {
        this.repository = repository;
    }

    @Transactional
    public void addTakeTest(TakeTestRequest request) {
        TakeTest entity = new TakeTest();
        TakeTestKey key = new TakeTestKey();
        key.setStudentId(request.getStudentId());
        key.setTestId(request.getTestId());
        key.setCourseId(request.getCourseId());
        entity.setId(key);
        entity.setGrade(request.getGrade());
        repository.save(entity);
    }

    public List<TakeTestDTO> getTakeTestsByStudent(Integer studentId, Integer courseId) {
        return repository.getTakeTestsByStudent(studentId, courseId)
                .stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    public List<TakeTestDTO> getTakeTestsByTest(Integer testId) {
        return repository.getTakeTestsByTest(testId)
                .stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    public Double getGradeForStudent(Integer testId, Integer studentId, Integer courseId) {
        if(courseId != null) {
            return repository.findGradeByTestStudentAndCourse(testId, studentId, courseId);
        } else {
            return repository.findGradeByTestAndStudent(testId, studentId);
        }
    }

    private TakeTestDTO convertToDTO(TakeTest entity) {
        TakeTestDTO dto = new TakeTestDTO();
        dto.setStudentId(entity.getId().getStudentId());
        dto.setTestId(entity.getId().getTestId());
        dto.setCourseId(entity.getId().getCourseId());
        dto.setGrade(entity.getGrade());
        return dto;
    }
}
