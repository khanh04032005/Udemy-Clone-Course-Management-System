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
-- Insert Students
-- ===============================================
INSERT INTO Student (StudentId, TotalCourses, TotalCertificates)
VALUES 
((SELECT Id FROM [User] WHERE Name='Student A'), 0, 0),
((SELECT Id FROM [User] WHERE Name='Student B'), 0, 0),
((SELECT Id FROM [User] WHERE Name='Student C'), 0, 0);

-- ===============================================
-- Insert Enrollments with Ratings and Comments
-- ===============================================
-- SQL Basics: 3 students with ratings
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date)
VALUES
((SELECT CourseId FROM Course WHERE Title='SQL Basics'), (SELECT StudentId FROM Student WHERE StudentId = (SELECT Id FROM [User] WHERE Name='Student A')), 5, 'Great course!', GETDATE()),
((SELECT CourseId FROM Course WHERE Title='SQL Basics'), (SELECT StudentId FROM Student WHERE StudentId = (SELECT Id FROM [User] WHERE Name='Student B')), 4, 'Good explanation', GETDATE()),
((SELECT CourseId FROM Course WHERE Title='SQL Basics'), (SELECT StudentId FROM Student WHERE StudentId = (SELECT Id FROM [User] WHERE Name='Student C')), 3, 'Average', GETDATE());

-- Python Basics: 2 students with ratings
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date)
VALUES
((SELECT CourseId FROM Course WHERE Title='Python Basics'), (SELECT StudentId FROM Student WHERE StudentId = (SELECT Id FROM [User] WHERE Name='Student A')), 4, 'Nice course', GETDATE()),
((SELECT CourseId FROM Course WHERE Title='Python Basics'), (SELECT StudentId FROM Student WHERE StudentId = (SELECT Id FROM [User] WHERE Name='Student B')), 5, 'Excellent', GETDATE());

-- ===============================================
-- Test Cases for course_rating_summary
-- ===============================================
-- 1. No filters (show all courses)
EXEC course_rating_summary;

-- 2. Minimum rating >= 4.0
EXEC course_rating_summary @MinRating = 4.0;

-- 3. Minimum rating >= 4.5
EXEC course_rating_summary @MinRating = 4.5;

-- 4. Minimum enrollments >= 3
EXEC course_rating_summary @MinEnrollments = 3;

-- 5. Minimum rating >= 4.0 AND minimum enrollments >= 3
EXEC course_rating_summary @MinRating = 4.0, @MinEnrollments = 3;
