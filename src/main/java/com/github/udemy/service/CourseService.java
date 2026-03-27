package com.github.udemy.service;

import com.github.udemy.domain.dto.*;
import com.github.udemy.domain.entity.*;
import com.github.udemy.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CourseService {

    private final CourseRepository courseRepository;
    private final SectionRepository sectionRepository;
    private final LessonRepository lessonRepository;
    private final MaterialLinkRepository materialLinkRepository;
    private final TestRepository testRepository;

    public List<OverviewCourseDTO> getAllCoursesOverview() {
        return courseRepository.findAll()
                .stream()
                .map(this::mapToOverviewDTO)
                .toList();
    }

    public List<OverviewCourseDTO> getCoursesOverviewByUserId(Integer userId, String role) {
        List<Course> courses;
        if (role.equalsIgnoreCase("Instructor")) {
            courses = courseRepository.findByInstructorId(userId);
        } else {
            courses = courseRepository.findByStudentId(userId);
        }

        return courses.stream()
                .map(this::mapToOverviewDTO)
                .toList();
    }

    public OverviewCourseDTO getCourseOverviewById(Integer courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("Course not found"));
        return mapToOverviewDTO(course);
    }

    private OverviewCourseDTO mapToOverviewDTO(Course course) {
        OverviewCourseDTO dto = new OverviewCourseDTO();
        dto.setCourseId(course.getCourseId());
        dto.setTitle(course.getTitle());
        dto.setDescription(course.getDescription());
        dto.setInstructorName(course.getInstructor().getName());
        dto.setPublishedDate(course.getPublishedDate());
        return dto;
    }

    public DetailedCourseDTO getDetailedCourse(Integer courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("Course not found"));

        List<Section> sections = sectionRepository.findByIdCourseIdOrderByIdSectionNo(courseId);

        List<SectionDTO> sectionDTOs = sections.stream()
                .map(section -> {
                    Integer sectionNo = section.getId().getSectionNo();

                    List<Lesson> lessons = lessonRepository.findByIdCourseIdAndIdSectionNo(courseId, sectionNo);

                    List<LessonDTO> lessonDTOs = lessons.stream()
                            .map(lesson -> {
                                Integer lessonNo = lesson.getId().getLessonNo();

                                List<MaterialLink> materials =
                                        materialLinkRepository.findByLessonComposite(
                                                courseId, sectionNo, lessonNo
                                        );

                                List<MaterialLinkDTO> materialDTOs = materials.stream()
                                        .map(m -> {
                                            MaterialLinkDTO mDto = new MaterialLinkDTO();
                                            mDto.setTitle(m.getTitle());
                                            mDto.setMaterialLink(m.getId().getMaterialLink());
                                            return mDto;
                                        })
                                        .toList();

                                LessonDTO lessonDTO = new LessonDTO();
                                lessonDTO.setLessonNo(lessonNo);
                                lessonDTO.setTitle(lesson.getTitle());
                                lessonDTO.setMaterialLinks(materialDTOs);
                                return lessonDTO;
                            })
                            .toList();

                    SectionDTO sectionDTO = new SectionDTO();
                    sectionDTO.setSectionNo(sectionNo);
                    sectionDTO.setTitle(section.getTitle());
                    sectionDTO.setLessons(lessonDTOs);
                    return sectionDTO;
                })
                .toList();

        List<Test> tests = testRepository.findByCourseId(courseId);
        List<TestOverviewDTO> testDTOs = tests.stream()
                .map(t -> {
                    TestOverviewDTO tDto = new TestOverviewDTO();
                    tDto.setTestId(t.getTestId());
                    tDto.setTitle(t.getTitle());
                    tDto.setTimeLimit(t.getTimeLimit());
                    return tDto;
                })
                .toList();

        DetailedCourseDTO detailedDTO = new DetailedCourseDTO();
        detailedDTO.setCourseId(course.getCourseId());
        detailedDTO.setTitle(course.getTitle());
        detailedDTO.setDescription(course.getDescription());
        detailedDTO.setInstructorName(course.getInstructor().getName());
        detailedDTO.setPublishedDate(course.getPublishedDate());
        detailedDTO.setForumId(course.getForum() != null ? course.getForum().getForumId() : null);
        detailedDTO.setSections(sectionDTOs);
        detailedDTO.setTests(testDTOs);

        return detailedDTO;
    }
}
