package com.github.udemy.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import jakarta.persistence.ParameterMode;
import org.springframework.stereotype.Repository;

@Repository
@Transactional
public class QuestionRepository {

    @PersistenceContext
    private EntityManager em;

    public int addQuestion(int instructorId, int courseId, String content) {

        var query = em.createStoredProcedureQuery("add_question");

        query.registerStoredProcedureParameter("InstructorId", Integer.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("CourseId", Integer.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("Content", String.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("NewQuestionId", Integer.class, ParameterMode.OUT);

        query.setParameter("InstructorId", instructorId);
        query.setParameter("CourseId", courseId);
        query.setParameter("Content", content);

        query.execute();

        return (Integer) query.getOutputParameterValue("NewQuestionId");
    }

    public void updateQuestion(int questionId, int instructorId, String content) {
        em.createNativeQuery(
                        "EXEC update_question :questionId, :instructorId, :content")
                .setParameter("questionId", questionId)
                .setParameter("instructorId", instructorId)
                .setParameter("content", content)
                .executeUpdate();
    }

    public void deleteQuestion(int questionId, int instructorId) {
        em.createNativeQuery(
                        "EXEC delete_question :questionId, :instructorId")
                .setParameter("questionId", questionId)
                .setParameter("instructorId", instructorId)
                .executeUpdate();
    }

    public int addOption(int questionId, int instructorId, String content, boolean isCorrect) {

        var query = em.createStoredProcedureQuery("add_option");

        query.registerStoredProcedureParameter("QuestionId", Integer.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("InstructorId", Integer.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("Content", String.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("IsCorrect", Boolean.class, ParameterMode.IN);
        query.registerStoredProcedureParameter("NewOptionId", Integer.class, ParameterMode.OUT);

        query.setParameter("QuestionId", questionId);
        query.setParameter("InstructorId", instructorId);
        query.setParameter("Content", content);
        query.setParameter("IsCorrect", isCorrect);

        query.execute();

        return (Integer) query.getOutputParameterValue("NewOptionId");
    }

    public void updateOption(int optionId, int instructorId, String content, boolean isCorrect) {
        em.createNativeQuery(
                        "EXEC update_option :optionId, :instructorId, :content, :isCorrect")
                .setParameter("optionId", optionId)
                .setParameter("instructorId", instructorId)
                .setParameter("content", content)
                .setParameter("isCorrect", isCorrect)
                .executeUpdate();
    }

    public void deleteOption(int optionId, int instructorId) {
        em.createNativeQuery(
                        "EXEC delete_option :optionId, :instructorId")
                .setParameter("optionId", optionId)
                .setParameter("instructorId", instructorId)
                .executeUpdate();
    }
}
