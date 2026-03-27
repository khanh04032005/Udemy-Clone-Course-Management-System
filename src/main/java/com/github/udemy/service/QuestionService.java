package com.github.udemy.service;

import com.github.udemy.domain.dto.*;
import com.github.udemy.domain.entity.Option;
import com.github.udemy.domain.entity.Question;
import com.github.udemy.repository.JpaQuestionRepository;
import com.github.udemy.repository.QuestionRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class QuestionService {

    private final QuestionRepository spRepository;  // StoredProcedure repo
    private final JpaQuestionRepository jpaRepository;  // JPA repo

    public QuestionService(QuestionRepository spRepository,
                           JpaQuestionRepository jpaRepository) {
        this.spRepository = spRepository;
        this.jpaRepository = jpaRepository;
    }

    @Transactional
    public int createQuestion(CreateQuestionRequest request) {
        int questionId = spRepository.addQuestion(
                request.getInstructorId(),
                request.getCourseId(),
                request.getContent()
        );

        if (request.getOptions() != null) {
            for (OptionDTO opt : request.getOptions()) {
                spRepository.addOption(
                        questionId,
                        request.getInstructorId(),
                        opt.getContent(),
                        opt.isCorrect()
                );
            }
        }
        return questionId;
    }

    @Transactional
    public void updateQuestion(UpdateQuestionRequest request) {
        spRepository.updateQuestion(
                request.getQuestionId(),
                request.getInstructorId(),
                request.getContent()
        );
    }

    @Transactional
    public void deleteQuestion(int questionId, int instructorId) {
        spRepository.deleteQuestion(questionId, instructorId);
    }

    @Transactional
    public int addOption(AddOptionRequest request) {
        return spRepository.addOption(
                request.getQuestionId(),
                request.getInstructorId(),
                request.getContent(),
                request.isCorrect()
        );
    }

    @Transactional
    public void updateOption(int optionId, int instructorId, String content, boolean isCorrect) {
        spRepository.updateOption(optionId, instructorId, content, isCorrect);
    }

    @Transactional
    public void deleteOption(int optionId, int instructorId) {
        spRepository.deleteOption(optionId, instructorId);
    }

    public Optional<QuestionDTO> getQuestionById(Integer questionId) {
        return jpaRepository.findByQuestionId(questionId)
                .map(this::convertToDTO);
    }

    public List<QuestionDTO> getQuestionsByInstructorId(Integer instructorId) {
        return jpaRepository.findByInstructorId(instructorId)
                .stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    public List<QuestionDTO> getQuestionsByCourseId(Integer courseId) {
        return jpaRepository.findByCourseId(courseId)
                .stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    private QuestionDTO convertToDTO(Question question) {
        QuestionDTO dto = new QuestionDTO();
        dto.setQuestionId(question.getQuestionId());
        dto.setContent(question.getContent());
        dto.setCourseId(question.getCourseId());
        dto.setInstructorId(question.getInstructorId());

        if (question.getCourse() != null) {
            dto.setCourseTitle(question.getCourse().getTitle());
        }

        List<OptionDTO> optionDTOs = question.getOptions()
                .stream()
                .map(this::convertOptionToDTO)
                .collect(Collectors.toList());
        dto.setOptions(optionDTOs);

        return dto;
    }

    private OptionDTO convertOptionToDTO(Option option) {
        OptionDTO dto = new OptionDTO();
        dto.setOptionId(option.getOptionId());
        dto.setContent(option.getContent());
        dto.setCorrect(option.isCorrect());
        return dto;
    }
}
