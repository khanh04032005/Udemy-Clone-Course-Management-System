USE ElearningDB;
GO

-- ===============================================
-- Insert Users (Instructors + Students)
-- ===============================================
INSERT INTO [User] (Name, Password, Phone, Email, Role, CreatedDate)
VALUES 
('Instructor A', '123', '0123456789', 'instA@test.com', 'Instructor', GETDATE()),
('Instructor B', '123', '0987654321', 'instB@test.com', 'Instructor', GETDATE()),
('Student A', '123', '1111111111', 'studentA@test.com', 'Student', GETDATE()),
('Student B', '123', '2222222222', 'studentB@test.com', 'Student', GETDATE()),
('Student C', '123', '3333333333', 'studentC@test.com', 'Student', GETDATE());

-- ===============================================
-- Insert Instructors
-- ===============================================
INSERT INTO Instructor (InstructorId, Expertise, Rating)
VALUES 
((SELECT Id FROM [User] WHERE Name='Instructor A'), 'SQL', 4.5),
((SELECT Id FROM [User] WHERE Name='Instructor B'), 'Python', 4.0);

-- ===============================================
-- Insert Courses
-- ===============================================
INSERT INTO Course (Title, PublishedDate, Description, InstructorId)
VALUES 
('SQL Basics', GETDATE(), 'Learn SQL from scratch', (SELECT InstructorId FROM Instructor WHERE Expertise='SQL')),
('Python Basics', GETDATE(), 'Learn Python from scratch', (SELECT InstructorId FROM Instructor WHERE Expertise='Python'));

-- ===============================================
-- Insert Forum for SQL Basics course
-- ===============================================
INSERT INTO Forum (Name, Description, CourseId)
VALUES ('SQL Forum', 'Discuss SQL topics', (SELECT CourseId FROM Course WHERE Title='SQL Basics'));

-- ===============================================
-- Insert Posts dynamically using User IDs
-- ===============================================
INSERT INTO Post (ForumId, UserId, Title, Content, CreatedAt)
VALUES 
(
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Instructor A'),
    'Welcome to SQL Forum',
    'This is a post content',
    DATEADD(MINUTE, -120, GETDATE())
),
(
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student A'),
    'Question about SQL',
    'How do I join tables?',
    DATEADD(MINUTE, -90, GETDATE())
),
(
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student B'),
    'Another SQL Question',
    'What is a primary key?',
    DATEADD(MINUTE, -60, GETDATE())
),
(
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student C'),
    'Best Practices',
    'How to write efficient queries?',
    DATEADD(MINUTE, -30, GETDATE())
);

-- ===============================================
-- Insert Replies dynamically using Post IDs and User IDs
-- ===============================================
INSERT INTO Reply (PostId, ForumId, UserId, Content, Time)
VALUES
(
    (SELECT PostId FROM Post WHERE Title='Welcome to SQL Forum'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student A'),
    'Thanks for the welcome!',
    DATEADD(MINUTE, -110, GETDATE())
),
(
    (SELECT PostId FROM Post WHERE Title='Question about SQL'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student B'),
    'Hello everyone!',
    DATEADD(MINUTE, -100, GETDATE())
),
(
    (SELECT PostId FROM Post WHERE Title='Question about SQL'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Instructor A'),
    'You can use INNER JOIN',
    DATEADD(MINUTE, -80, GETDATE())
),
(
    (SELECT PostId FROM Post WHERE Title='Question about SQL'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student C'),
    'Also consider LEFT JOIN',
    DATEADD(MINUTE, -70, GETDATE())
),
(
    (SELECT PostId FROM Post WHERE Title='Another SQL Question'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Instructor A'),
    'A primary key uniquely identifies a record',
    DATEADD(MINUTE, -50, GETDATE())
),
(
    (SELECT PostId FROM Post WHERE Title='Best Practices'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student A'),
    'Use indexes to improve performance',
    DATEADD(MINUTE, -20, GETDATE())
),
(
    (SELECT PostId FROM Post WHERE Title='Best Practices'),
    (SELECT ForumId FROM Forum WHERE Name='SQL Forum'),
    (SELECT Id FROM [User] WHERE Name='Student B'),
    'Avoid SELECT * for large tables',
    DATEADD(MINUTE, -15, GETDATE())
);

-- ===============================================
-- Test Procedure: search_forum_posts
-- ===============================================
DECLARE @SQLCourseId INT;
SET @SQLCourseId = (SELECT CourseId FROM Course WHERE Title='SQL Basics');

-- 1. Search by CourseId
EXEC search_forum_posts @CourseId = @SQLCourseId;

-- 2. Search by Keyword
EXEC search_forum_posts @Keyword = 'SQL';

-- 3. Search by CourseId + Sort by newest
EXEC search_forum_posts @CourseId = @SQLCourseId, @SortType = 'newest';

-- 4. Search by CourseId + Sort by most replied
EXEC search_forum_posts @CourseId = @SQLCourseId, @SortType = 'most_replied';

