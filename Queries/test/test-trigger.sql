USE ElearningDB;
GO

-- Thêm user
INSERT INTO [User] (Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES
('123456','Student 1','0900000001','s1@mail.com','2025-01-01','S1','Student'),
('123456','Student 2','0900000002','s2@mail.com','2025-01-02','S2','Student'),
('123456','Student 3','0900000003','s3@mail.com','2025-01-03','S3','Student'),
('123456','Student 4','0900000004','s4@mail.com','2025-01-04','S4','Student'),
('123456','Student 5','0900000005','s5@mail.com','2025-01-05','S5','Student'),

('123456','Instructor 1','0910000001','i1@mail.com','2025-02-01','I1','Instructor'),
('123456','Instructor 2','0910000002','i2@mail.com','2025-02-02','I2','Instructor'),
('123456','Instructor 3','0910000003','i3@mail.com','2025-02-03','I3','Instructor'),
('123456','Instructor 4','0910000004','i4@mail.com','2025-02-04','I4','Instructor'),
('123456','Instructor 5','0910000005','i5@mail.com','2025-02-05','I5','Instructor');

-- Thêm student
INSERT INTO Student(StudentId,TotalCourses,TotalCertificates)
VALUES
(1,0,0),(2,0,0),(3,0,0),(4,0,0),(5,0,0);

-- Thêm instructor domain
INSERT INTO Instructor(InstructorId,Expertise,Rating)
VALUES
(6,'SQL',NULL),
(7,'Python',NULL),
(8,'Java',NULL),
(9,'C#',NULL),
(10,'JavaScript',NULL);

-- Chứng chỉ instructor
INSERT INTO InstructorCertificate(InstructorId,Certificate)
VALUES
(6,'Cert SQL 1'),(6,'Cert SQL 2'),
(7,'Cert Py 1'),(7,'Cert Py 2'),
(8,'Cert Java 1'),(8,'Cert Java 2'),
(9,'Cert C# 1'),
(10,'Cert JS 1');

-- Biến student / instructor
DECLARE @S1 INT = 1; 
DECLARE @S2 INT = 2; 
DECLARE @S3 INT = 3; 

DECLARE @InstrA INT = 6; 
DECLARE @InstrC INT = 7; 
DECLARE @InstrB INT = 8; 

---------------------------------------------------------
-- COURSE A – cấu trúc đầy đủ
---------------------------------------------------------

-- Course A
INSERT INTO Course(Title, PublishedDate, Description, InstructorId)
VALUES (N'Course A', GETDATE(), N'Base course A for prerequisite test', @InstrA);
DECLARE @CourseA INT = SCOPE_IDENTITY();

-- Section A
INSERT INTO Section(SectionNo, CourseId, Title)
VALUES
(1, @CourseA, N'A - Section 1'),
(2, @CourseA, N'A - Section 2');

-- Lesson A
INSERT INTO Lesson(LessonNo, SectionNo, CourseId, Title)
VALUES
(1, 1, @CourseA, N'A - Lesson 1'),
(1, 2, @CourseA, N'A - Lesson 2');

-- Quiz A
INSERT INTO Quiz(LessonNo, SectionNo, CourseId, Title, TimeLimit)
VALUES (1, 1, @CourseA, N'Quiz A1', 15);
DECLARE @QuizA1 INT = SCOPE_IDENTITY();

INSERT INTO Quiz(LessonNo, SectionNo, CourseId, Title, TimeLimit)
VALUES (1, 2, @CourseA, N'Quiz A2', 15);
DECLARE @QuizA2 INT = SCOPE_IDENTITY();

-- Câu hỏi quiz A
INSERT INTO Question(Content, InstructorId, CourseId)
VALUES (N'Question for Quiz A1', @InstrA, @CourseA);
DECLARE @Q_A1 INT = SCOPE_IDENTITY();

INSERT INTO Question(Content, InstructorId, CourseId)
VALUES (N'Question for Quiz A2', @InstrA, @CourseA);
DECLARE @Q_A2 INT = SCOPE_IDENTITY();

INSERT INTO QuizQuestion(QuizId, LessonNo, SectionNo, CourseId, QuestionId)
VALUES
(@QuizA1, 1, 1, @CourseA, @Q_A1),
(@QuizA2, 1, 2, @CourseA, @Q_A2);


-- Enrollment A
INSERT INTO Enrollment(CourseId, StudentId, Rating, Comment, Date)
VALUES
(@CourseA, @S1, NULL, N'Enroll A - S1', GETDATE()),
(@CourseA, @S2, NULL, N'Enroll A - S2', GETDATE()),
(@CourseA, @S3, NULL, N'Enroll A - S3', GETDATE());

-- TakeQuiz A
INSERT INTO TakeQuiz(StudentId, QuizId, LessonNo, SectionNo, CourseId, Grade)
VALUES
(@S1, @QuizA1, 1, 1, @CourseA, 80),
(@S1, @QuizA2, 1, 2, @CourseA, 85),

(@S2, @QuizA1, 1, 1, @CourseA, 78),
(@S2, @QuizA2, 1, 2, @CourseA, 82),

(@S3, @QuizA1, 1, 1, @CourseA, 5),
(@S3, @QuizA2, 1, 2, @CourseA, 0);

-- Final Test A
INSERT INTO Test(CourseId, Title, Description, TimeLimit, PassScore, Weight)
VALUES (@CourseA, N'Final Test A', N'Final exam for A', 45, 60, 0.6);
DECLARE @TestA INT = SCOPE_IDENTITY();

INSERT INTO Question(Content, InstructorId, CourseId)
VALUES (N'Final Question A', @InstrA, @CourseA);
DECLARE @QFinalA INT = SCOPE_IDENTITY();

INSERT INTO TestQuestion(TestId, CourseId, QuestionId)
VALUES (@TestA, @CourseA, @QFinalA);


-- TakeTest A
INSERT INTO TakeTest(StudentId, TestId, CourseId, Grade)
VALUES
(@S1, @TestA, @CourseA, 85),
(@S2, @TestA, @CourseA, 80),
(@S3, @TestA, @CourseA, 70);

-- Review A
BEGIN TRY
    EXEC update_enrollment_feedback @CourseA, @S1, 4.8, N'S1: Great course A!';
    PRINT 'S1 review A: success';
END TRY
BEGIN CATCH
    PRINT 'S1 review A: failed';
END CATCH;

BEGIN TRY
    EXEC update_enrollment_feedback @CourseA, @S2, 4.5, N'S2: Very useful!';
    PRINT 'S2 review A: success';
END TRY
BEGIN CATCH
    PRINT 'S2 review A: failed';
END CATCH;

BEGIN TRY
    EXEC update_enrollment_feedback @CourseA, @S3, 1.0, N'S3 should fail';
    PRINT 'S3 review A: success (unexpected)';
END TRY
BEGIN CATCH
    PRINT 'S3 review A: failed (expected)';
END CATCH;


---------------------------------------------------------
-- COURSE C – prerequisite = A
---------------------------------------------------------

INSERT INTO Course(Title, PublishedDate, Description, InstructorId)
VALUES (N'Course C', GETDATE(), N'Course C requires A', @InstrC);
DECLARE @CourseC INT = SCOPE_IDENTITY();

INSERT INTO Prerequisite(CourseId, RequiredCourseId)
VALUES (@CourseC, @CourseA);

INSERT INTO Section(SectionNo, CourseId, Title)
VALUES (1, @CourseC, N'C - Section 1');

INSERT INTO Lesson(LessonNo, SectionNo, CourseId, Title)
VALUES (1, 1, @CourseC, N'C - Lesson 1');

INSERT INTO Quiz(LessonNo, SectionNo, CourseId, Title, TimeLimit)
VALUES (1, 1, @CourseC, N'Quiz C1', 15);
DECLARE @QuizC1 INT = SCOPE_IDENTITY();


INSERT INTO Question(Content, InstructorId, CourseId)
VALUES (N'Question for Quiz C1', @InstrC, @CourseC);
DECLARE @Q_C1 INT = SCOPE_IDENTITY();


INSERT INTO QuizQuestion(QuizId, LessonNo, SectionNo, CourseId, QuestionId)
VALUES (@QuizC1, 1, 1, @CourseC, @Q_C1);


-- Enroll C
INSERT INTO Enrollment(CourseId, StudentId, Rating, Comment, Date)
VALUES (@CourseC, @S1, NULL, N'Enroll C - S1', GETDATE());

INSERT INTO TakeQuiz(StudentId, QuizId, LessonNo, SectionNo, CourseId, Grade)
VALUES (@S1, @QuizC1, 1, 1, @CourseC, 88);

-- Final test C
INSERT INTO Test(CourseId, Title, Description, TimeLimit, PassScore, Weight)
VALUES (@CourseC, N'Final Test C', N'Final exam for C', 45, 60, 0.6);
DECLARE @TestC INT = SCOPE_IDENTITY();

INSERT INTO Question(Content, InstructorId, CourseId)
VALUES (N'Final Question C', @InstrC, @CourseC);
DECLARE @QFinalC INT = SCOPE_IDENTITY();

INSERT INTO TestQuestion(TestId, CourseId, QuestionId)
VALUES (@TestC, @CourseC, @QFinalC);

INSERT INTO TakeTest(StudentId, TestId, CourseId, Grade)
VALUES (@S1, @TestC, @CourseC, 90);

BEGIN TRY
    EXEC update_enrollment_feedback @CourseC, @S1, 4.0, N'S1: Great course C!';
    PRINT 'S1 review C: success';
END TRY
BEGIN CATCH
    PRINT 'S1 review C: failed';
END CATCH;


---------------------------------------------------------
-- COURSE B – prerequisite = A + C
---------------------------------------------------------

INSERT INTO Course(Title, PublishedDate, Description, InstructorId)
VALUES (N'Course B', GETDATE(), N'Course B requires A and C', @InstrB);
DECLARE @CourseB INT = SCOPE_IDENTITY();

INSERT INTO Prerequisite(CourseId, RequiredCourseId)
VALUES
(@CourseB, @CourseA),
(@CourseB, @CourseC);

-- Enroll B

-- S1 OK
INSERT INTO Enrollment(CourseId, StudentId, Rating, Comment, Date)
VALUES (@CourseB, @S1, NULL, N'S1 enroll B', GETDATE());

-- S2 thiếu C
BEGIN TRY
    INSERT INTO Enrollment(CourseId, StudentId, Rating, Comment, Date)
    VALUES (@CourseB, @S2, NULL, N'S2 try B', GETDATE());
END TRY
BEGIN CATCH
    PRINT 'Enroll B - S2 blocked by prerequisite';
END CATCH;

-- S3 fail A
BEGIN TRY
    INSERT INTO Enrollment(CourseId, StudentId, Rating, Comment, Date)
    VALUES (@CourseB, @S3, NULL, N'S3 try B', GETDATE());
END TRY
BEGIN CATCH
    PRINT 'Enroll B - S3 blocked by prerequisite';
END CATCH;


