USE ElearningDB;
GO

-- Create user: 1 Instructor, 1 Student
INSERT INTO [User] (Name, Password, Phone, Email, CreatedDate, Introduce, Role)
VALUES
('TestUser1', '123', '0900000001', 'testuser1@example.com', GETDATE(), 'Test user 1', 'Student'),
('TestUser2', '123', '0900000002', 'testuser2@example.com', GETDATE(), 'Test user 2', 'Instructor');

DECLARE @User1Id INT = SCOPE_IDENTITY() - 1; -- TestUser1
DECLARE @User2Id INT = SCOPE_IDENTITY();     -- TestUser2

-- Create course and forum
INSERT INTO Instructor (InstructorId, Expertise, Rating) VALUES (@User2Id, 'SQL', 4.5);

INSERT INTO Course (Title, PublishedDate, Description, InstructorId)
VALUES ('Test Course', GETDATE(), 'Demo course', @User2Id);

DECLARE @CourseId INT = SCOPE_IDENTITY();

INSERT INTO Forum (Name, Description, CourseId)
VALUES ('Test Forum', 'Demo forum', @CourseId);

DECLARE @ForumId INT = SCOPE_IDENTITY();

-- Create posts
INSERT INTO Post (ForumId, UserId, Title, Content, CreatedAt)
VALUES
(@ForumId, @User1Id, 'Post 1', 'Content 1', GETDATE()),
(@ForumId, @User1Id, 'Post 2', 'Content 2', GETDATE()),
(@ForumId, @User1Id, 'Post 3', 'Content 3', GETDATE()),
(@ForumId, @User2Id, 'Post A', 'Content A', GETDATE()),
(@ForumId, @User2Id, 'Post B', 'Content B', GETDATE());

SELECT dbo.count_user_posts(@User1Id) AS User1_PostCount;
SELECT dbo.count_user_posts(@User2Id) AS User2_PostCount;
SELECT dbo.count_user_posts(9999) AS NonExistentUser_PostCount;

DELETE FROM Reply;
DELETE FROM Post;
DELETE FROM [Join];
DELETE FROM Forum;
DELETE FROM Course;
DELETE FROM Instructor;
DELETE FROM [User];
