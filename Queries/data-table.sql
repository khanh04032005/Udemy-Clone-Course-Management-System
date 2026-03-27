-- USER: 10 students + 10 instructors
INSERT INTO [User] (Password, Name, Phone, Email, CreatedDate, Introduce, Role) VALUES
('123', N'Student 1','0900000001','s1@mail.com','2025-01-01',N'Student 1 intro','Student'),
('123', N'Student 2','0900000002','s2@mail.com','2025-01-02',N'Student 2 intro','Student'),
('123', N'Student 3','0900000003','s3@mail.com','2025-01-03',N'Student 3 intro','Student'),
('123', N'Student 4','0900000004','s4@mail.com','2025-01-04',N'Student 4 intro','Student'),
('123', N'Student 5','0900000005','s5@mail.com','2025-01-05',N'Student 5 intro','Student'),
('123', N'Student 6','0900000006','s6@mail.com','2025-01-06',N'Student 6 intro','Student'),
('123', N'Student 7','0900000007','s7@mail.com','2025-01-07',N'Student 7 intro','Student'),
('123', N'Student 8','0900000008','s8@mail.com','2025-01-08',N'Student 8 intro','Student'),
('123', N'Student 9','0900000009','s9@mail.com','2025-01-09',N'Student 9 intro','Student'),
('123', N'Student 10','0900000010','s10@mail.com','2025-01-10',N'Student 10 intro','Student'),

('123', N'Instructor 1','0910000001','i1@mail.com','2025-02-01',N'SQL Expert','Instructor'),
('123', N'Instructor 2','0910000002','i2@mail.com','2025-02-02',N'SQL Expert','Instructor'),
('123', N'Instructor 3','0910000003','i3@mail.com','2025-02-03',N'Java Expert','Instructor'),
('123', N'Instructor 4','0910000004','i4@mail.com','2025-02-04',N'Java Expert','Instructor'),
('123', N'Instructor 5','0910000005','i5@mail.com','2025-02-05',N'Python Expert','Instructor'),
('123', N'Instructor 6','0910000006','i6@mail.com','2025-02-06',N'Python Expert','Instructor'),
('123', N'Instructor 7','0910000007','i7@mail.com','2025-02-07',N'C# Expert','Instructor'),
('123', N'Instructor 8','0910000008','i8@mail.com','2025-02-08',N'Web Expert','Instructor'),
('123', N'Instructor 9','0910000009','i9@mail.com','2025-02-09',N'JavaScript Expert','Instructor'),
('123', N'Instructor 10','0910000010','i10@mail.com','2025-02-10',N'Full Stack','Instructor');
GO

-- STUDENT + INSTRUCTOR PROFILE
INSERT INTO Student(StudentId,TotalCourses,TotalCertificates)
SELECT Id,0,0 FROM [User] WHERE Role='Student';

INSERT INTO Instructor(InstructorId,Expertise,Rating)
SELECT Id,
 CASE 
   WHEN Id IN (11,12) THEN 'SQL'
   WHEN Id IN (13,14) THEN 'Java'
   WHEN Id IN (15,16) THEN 'Python'
   WHEN Id = 17 THEN 'C#'
   WHEN Id = 18 THEN 'Web'
   WHEN Id = 19 THEN 'JavaScript'
   ELSE 'Mixed'
 END,
 NULL
FROM [User]
WHERE Role='Instructor';
GO

-- 15 COURSES (SQL/Java/Python/C#/Web)
INSERT INTO Course (Title, PublishedDate, Description, InstructorId) VALUES
(N'SQL Fundamentals', GETDATE(), N'Basics of SQL', 11),
(N'SQL Joins Mastery', GETDATE(), N'Deep dive into JOINS', 12),
(N'SQL Stored Procedures', GETDATE(), N'Write stored procedures', 12),

(N'Java Core', GETDATE(), N'Java syntax basics', 13),
(N'Java OOP', GETDATE(), N'Object oriented Java', 14),
(N'Java Spring Boot', GETDATE(), N'Spring Boot backend', 14),

(N'Python Basics', GETDATE(), N'Introduction to Python', 15),
(N'Python Web', GETDATE(), N'Web backend Python', 16),
(N'Python Data Analysis', GETDATE(), N'Data science fundamentals', 16),

(N'C# Core', GETDATE(), N'C# fundamentals', 17),
(N'C# Web API', GETDATE(), N'.NET Web API fundamentals', 17),

(N'HTML/CSS Basics', GETDATE(), N'Web layout design', 18),
(N'JavaScript Essentials', GETDATE(), N'Core JS syntax', 19),
(N'React Basics', GETDATE(), N'Frontend React', 19),
(N'NodeJS Fundamentals', GETDATE(), N'Backend NodeJS', 20);
GO

-- CATEGORY
INSERT INTO Category (CourseId, Category) VALUES
(1,'SQL'),(2,'SQL'),(3,'SQL'),
(4,'Java'),(5,'Java'),(6,'Java'),
(7,'Python'),(8,'Python'),(9,'Python'),
(10,'C#'),(11,'C#'),
(12,'Web'),(13,'JavaScript'),(14,'JavaScript'),(15,'JavaScript');
GO

-- PREREQUISITE
INSERT INTO Prerequisite (CourseId, RequiredCourseId) VALUES
(3,1),(3,2),  -- SQL SP requires Fundamentals + Joins
(5,4),        -- Java OOP requires Java Core
(6,5),        -- Spring Boot requires OOP
(9,7),        -- Data Analysis requires Basics
(11,10);      -- C# API requires C# Core
GO

-- SECTION & LESSON

-- COURSE 1 (full structure)
INSERT INTO Section (SectionNo, CourseId, Title) VALUES 
(1,1,'Section 1 - SQL Basics'),
(2,1,'Section 2 - SQL Logic');

INSERT INTO Lesson (LessonNo, SectionNo, CourseId, Title) VALUES
(1,1,1,'Intro to SQL'),
(2,1,1,'Basic SELECT'),
(3,2,1,'Filtering'),
(4,2,1,'Sorting');

-- COURSE 2–15 simple
DECLARE @ci INT = 2;
WHILE @ci <= 15
BEGIN
    INSERT INTO Section VALUES (1,@ci,'Section 1 of Course '+CAST(@ci AS NVARCHAR));
    INSERT INTO Lesson VALUES (1,1,@ci,'Lesson 1 of Course '+CAST(@ci AS NVARCHAR));
    SET @ci += 1;
END;
GO

INSERT INTO MaterialLink (LessonNo, SectionNo, CourseId, Title, MaterialLink) VALUES
(1,1,1,'SQL Tutorial for Beginners','https://www.youtube.com/watch?v=HXV3zeQKqGY'),
(2,1,1,'MySQL SELECT Statement','https://www.youtube.com/watch?v=9Pzj7Aj25lw'),
(3,2,1,'SQL WHERE Explained','https://www.youtube.com/watch?v=abPmZCZZrFA&list=RDabPmZCZZrFA'),
(4,2,1,'SQL ORDER BY Tutorial','https://www.youtube.com/watch?v=abPmZCZZrFA&list=RDabPmZCZZrFA');
GO

-- VIDEO MATERIALS FOR COURSE 2 → 15
INSERT INTO MaterialLink (LessonNo, SectionNo, CourseId, Title, MaterialLink) VALUES
(1,1,2,'Python Full Course','https://www.youtube.com/watch?v=rfscVS0vtbw'),
(1,1,3,'Java Full Course','https://www.youtube.com/watch?v=eIrMbAQSU34'),
(1,1,4,'C# Full Course','https://www.youtube.com/watch?v=GhQdlIFylQ8'),
(1,1,5,'JavaScript Full Course','https://www.youtube.com/watch?v=PkZNo7MFNFg'),
(1,1,6,'HTML & CSS Full Course','https://www.youtube.com/watch?v=mU6anWqZJcc'),
(1,1,7,'React Full Course','https://www.youtube.com/watch?v=bMknfKXIFA8'),
(1,1,8,'Node.js Full Course','https://www.youtube.com/watch?v=Oe421EPjeBE'),
(1,1,9,'Advanced SQL Tutorial','https://www.youtube.com/watch?v=7S_tz1z_5bA'),
(1,1,10,'Git & GitHub Crash Course','https://www.youtube.com/watch?v=RGOj5yH7evk'),
(1,1,11,'Docker Full Course','https://www.youtube.com/watch?v=fqMOX6JJhGo'),
(1,1,12,'Linux Tutorial for Beginners','https://www.youtube.com/watch?v=gd7BXuUQ91w'),
(1,1,13,'JavaScript Crash Course','https://www.youtube.com/watch?v=hdI2bqOjy3c'),
(1,1,14,'PHP Full Course','https://www.youtube.com/watch?v=OK_JCtrrv-c'),
(1,1,15,'TypeScript Full Course','https://www.youtube.com/watch?v=30LWjhZzg50');
GO


-- QUIZ

-- Course 1: 4 quizzes
INSERT INTO Quiz (LessonNo, SectionNo, CourseId, Title, TimeLimit) VALUES 
(1,1,1,'Quiz 1 SQL',10),
(2,1,1,'Quiz 2 SQL',10),
(3,2,1,'Quiz 3 SQL',10),
(4,2,1,'Quiz 4 SQL',10);

-- Course 2–15: 1 quiz each
DECLARE @cqi INT = 2;
WHILE @cqi <= 15
BEGIN
    INSERT INTO Quiz VALUES (1,1,@cqi,'Quiz 1 C'+CAST(@cqi AS NVARCHAR),10);
    SET @cqi += 1;
END;
GO

-- QUESTION + OPTIONS

-- Course 1: 8 questions
INSERT INTO Question(Content,InstructorId,CourseId)
VALUES
(N'What is SQL?',11,1),
(N'What is a table?',11,1),
(N'What is JOIN?',11,1),
(N'What is WHERE?',11,1),
(N'What is ORDER BY?',11,1),
(N'What is GROUP BY?',11,1),
(N'What is SELECT?',11,1),
(N'What is PRIMARY KEY?',11,1);

DECLARE @qid1 INT = 1;
WHILE @qid1 <= 8
BEGIN
    INSERT INTO [Option](QuestionId,OptionText,IsCorrect)
    VALUES(@qid1,'Correct',1),
          (@qid1,'Option B',0),
          (@qid1,'Option C',0),
          (@qid1,'Option D',0);
    SET @qid1 += 1;
END;

-- Course 2–15: 1 question each
DECLARE @qc2 INT = 2, @qnew INT;
WHILE @qc2 <= 15
BEGIN
    INSERT INTO Question(Content,InstructorId,CourseId)
    SELECT 'General Q for course '+CAST(@qc2 AS NVARCHAR), InstructorId, CourseId 
    FROM Course WHERE CourseId=@qc2;

    SET @qnew = SCOPE_IDENTITY();

    INSERT INTO [Option](QuestionId,OptionText,IsCorrect)
    VALUES(@qnew,'Correct',1),
          (@qnew,'Wrong 1',0),
          (@qnew,'Wrong 2',0),
          (@qnew,'Wrong 3',0);

    SET @qc2 += 1;
END;
GO

-- QUIZ_QUESTION 

DECLARE @q1 INT,@q2 INT,@q3 INT,@q4 INT;

SELECT @q1 = QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=1;
SELECT @q2 = QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=2;
SELECT @q3 = QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=3;
SELECT @q4 = QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=4;

INSERT INTO QuizQuestion (QuizId, LessonNo, SectionNo, CourseId, QuestionId) VALUES
(@q1,1,1,1,1),(@q1,1,1,1,2),
(@q2,2,1,1,3),(@q2,2,1,1,4),
(@q3,3,2,1,5),(@q3,3,2,1,6),
(@q4,4,2,1,7),(@q4,4,2,1,8);

-- Course 2–15
DECLARE @cq3 INT = 2, @quiz1 INT, @qqid INT;
WHILE @cq3 <= 15
BEGIN
    SELECT TOP 1 @quiz1 = QuizId FROM Quiz WHERE CourseId=@cq3;
    SELECT TOP 1 @qqid  = QuestionId FROM Question WHERE CourseId=@cq3;

    INSERT INTO QuizQuestion (QuizId, LessonNo, SectionNo, CourseId, QuestionId) VALUES
    (@quiz1,1,1,@cq3,@qqid);

    SET @cq3 += 1;
END;
GO

-- TEST
INSERT INTO Test (CourseId, Title, Description, TimeLimit, PassScore, Weight) VALUES
(1,'Final SQL Test','SQL Final',30,60,0.6);

DECLARE @ctest INT = 2;
WHILE @ctest <= 15
BEGIN
    INSERT INTO Test VALUES(@ctest,'Final Test C'+CAST(@ctest AS NVARCHAR),'Final exam',20,50,0.6);
    SET @ctest += 1;
END;
GO

-- TEST QUESTION
INSERT INTO TestQuestion (TestId, CourseId, QuestionId) VALUES(1,1,1),(1,1,2);

DECLARE @tc INT = 2, @qtest INT;
WHILE @tc <= 15
BEGIN
    SELECT TOP 1 @qtest = QuestionId FROM Question WHERE CourseId=@tc;
    INSERT INTO TestQuestion (TestId, CourseId, QuestionId) VALUES(@tc,@tc,@qtest);
    SET @tc += 1;
END;
GO

-- ENROLLMENT

-- S1 SQL specialist
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date) VALUES
(1,1,4.7,'S1 learning SQL Fundamentals',GETDATE()),
(2,1,3.6,'S1 learning SQL Joins',GETDATE());

-- S2 Java backend
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date) VALUES
(4,2,4.9,'Java Core',GETDATE());

-- S3 Python data
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date) VALUES
(7,3,2.8,'Python Basics',GETDATE());

-- S4 C#
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date) VALUES
(10,4,4.2,'C# Core',GETDATE());

-- S5 Web/JS
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date) VALUES
(12,5,4.8,'HTML Basics',GETDATE()),
(13,5,3.9,'JS Essentials',GETDATE()),
(14,5,3.7,'React Basics',GETDATE());
GO

-- TAKE_QUIZ
DECLARE 
 @z1 INT, @z2 INT, @z3 INT, @z4 INT;

SELECT @z1=QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=1;
SELECT @z2=QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=2;
SELECT @z3=QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=3;
SELECT @z4=QuizId FROM Quiz WHERE CourseId=1 AND LessonNo=4;

-- S1 (course 1)
INSERT INTO TakeQuiz (StudentId, QuizId, LessonNo, SectionNo, CourseId, Grade) VALUES 
(1,@z1,1,1,1,80),
(1,@z2,2,1,1,85),
(1,@z3,3,2,1,88),
(1,@z4,4,2,1,90);

-- S2 Java Core
DECLARE @qJavaCore INT;
SELECT TOP 1 @qJavaCore = QuizId FROM Quiz WHERE CourseId=4;
INSERT INTO TakeQuiz VALUES (2,@qJavaCore,1,1,4,85);

-- S3 Python Basics
DECLARE @qPyBasics INT;
SELECT TOP 1 @qPyBasics = QuizId FROM Quiz WHERE CourseId=7;
INSERT INTO TakeQuiz VALUES (3,@qPyBasics,1,1,7,78);

-- S4 C# Core
DECLARE @qCSharp INT;
SELECT TOP 1 @qCSharp = QuizId FROM Quiz WHERE CourseId=10;
INSERT INTO TakeQuiz VALUES (4,@qCSharp,1,1,10,90);

-- S5 HTML basics
DECLARE @qHTML INT;
SELECT TOP 1 @qHTML = QuizId FROM Quiz WHERE CourseId=12;
INSERT INTO TakeQuiz VALUES (5,@qHTML,1,1,12,88);
GO

-- TAKE TEST

-- S1 SQL Final 
INSERT INTO TakeTest VALUES (1,1,1,85);
-- S2 Java Core Final
INSERT INTO TakeTest VALUES (2,4,4,82);
-- S3 Python Basics (
INSERT INTO TakeTest VALUES (3,7,7,79);
-- S3 Data Analysis
INSERT INTO TakeTest VALUES (3,9,9,88);
-- S4 C# Core
INSERT INTO TakeTest VALUES (4,10,10,90);
-- S5 HTML
INSERT INTO TakeTest VALUES (5,12,12,80);
-- FAIL CASE TO TEST TRIGGER
INSERT INTO TakeTest VALUES (5,13,13,5);
GO

-- FORUM (15 forums)
INSERT INTO Forum (Name, Description, CourseId) VALUES 
('Forum SQL Fundamentals','Discuss SQL',1),
('Forum SQL Joins','Discuss Joins',2),
('Forum SQL SP','Stored Procedure talk',3),
('Forum Java Core','Discuss Java Core',4),
('Forum Java OOP','Java OOP talk',5),
('Forum Spring Boot','Discuss Spring',6),
('Forum Python Basics','Python chat',7),
('Forum Python Web','Django/Flask',8),
('Forum Data Analysis','Data science talk',9),
('Forum C# Core','Discuss C#',10),
('Forum C# API','.NET API talk',11),
('Forum HTML','HTML/CSS talk',12),
('Forum JavaScript','JS talk',13),
('Forum React','React talk',14),
('Forum NodeJS','Node talk',15);
GO

-- JOIN FORUM
INSERT INTO [Join] (ForumId, UserId) VALUES
-- S1 → course 1,2
(1,1),(2,1),
-- S2 → Java 4
(4,2),
-- S3 → Python 7
(7,3),
-- S4 → C# 10
(10,4),
-- S5 → Web/JS 12,13,14
(12,5),(13,5),(14,5);
GO


-- POST
INSERT INTO Post (ForumId, UserId, Title, Content, CreatedAt) VALUES
(1,1,'Help SQL','How to SELECT?',GETDATE()),
(2,1,'SP Issue','How to write SP?',GETDATE()),
(4,2,'Java Core Question','What is JVM?',GETDATE()),
(7,3,'Python Q','What is pip?',GETDATE()),
(13,5,'JS Scope','Why let is block scoped?',GETDATE());
GO

-- REPLY
INSERT INTO Reply(PostId, ForumId, UserId, Content, Time) VALUES
(1, 1, 11, N'Try SELECT * first', GETDATE()),
(1, 1, 12, N'Use WHERE', GETDATE()),
(2, 2, 12, N'Procedure syntax is...', GETDATE()),
(3, 4, 13, N'JVM = Java Virtual Machine', GETDATE()),
(4, 7, 15, N'pip install flask', GETDATE());



