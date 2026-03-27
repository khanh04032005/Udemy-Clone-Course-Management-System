package com.github.udemy.service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.github.udemy.domain.dto.CourseRatingResult;
import com.github.udemy.repository.ReportRepository;

@Service
public class ReportService {

    private final ReportRepository reportRepository;

    public ReportService(ReportRepository reportRepository) {
        this.reportRepository = reportRepository;
    }

    public List<CourseRatingResult> courseRatingSummary(double minRating, int minEnrollments) {
        List<Object[]> rows = reportRepository.getCourseRatingSummary(minRating, minEnrollments);
        List<CourseRatingResult> results = new ArrayList<>();

        for (Object[] r : rows) {
            results.add(new CourseRatingResult(
                    (Integer) r[0],
                    (String) r[1],
                    (String) r[2],
                    r[3] == null ? 0 : ((BigDecimal) r[3]).doubleValue(),
                    ((Number) r[4]).longValue(),
                    r[5] == null ? 0 : ((BigDecimal) r[5]).doubleValue(),
                    ((Number) r[6]).longValue()));
        }

        return results;
    }
}
