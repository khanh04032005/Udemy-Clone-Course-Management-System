USE ElearningDB;
GO


PRINT '=== TEST PROCEDURES add_post, update_post, delete_post ===';

DECLARE @InstructorId INT, @StudentJoin INT, @StudentNoJoin INT, @CourseId INT, @ForumId INT;

-- Instructor
INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass123', N'Instructor A', '0901111111', 'instA@test.com', GETDATE(), N'Instructor A', 'Instructor');
SET @InstructorId = SCOPE_IDENTITY();

INSERT INTO Instructor(InstructorId, Expertise, Rating)
VALUES(@InstructorId, N'Test Expertise', 4.5);

-- Course
INSERT INTO Course(Title, PublishedDate, Description, InstructorId)
VALUES(N'Test Course', GETDATE(), N'Description', @InstructorId);
SET @CourseId = SCOPE_IDENTITY();

-- Forum
INSERT INTO Forum(Name, Description, CourseId)
VALUES(N'Test Forum', N'Forum Description', @CourseId);
SET @ForumId = SCOPE_IDENTITY();

-- Student has joined the forum
INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass111', N'Student Join', '0902222222', 'student1@test.com', GETDATE(), N'Student Join', 'Student');
SET @StudentJoin = SCOPE_IDENTITY();

INSERT INTO Student(StudentId, TotalCourses, TotalCertificates)
VALUES(@StudentJoin, 0, 0);

INSERT INTO [Join](ForumId, UserId)
VALUES(@ForumId, @StudentJoin);

-- Student has not joined the forum
INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass222', N'Student NoJoin', '0903333333', 'student2@test.com', GETDATE(), N'Student NoJoin', 'Student');
SET @StudentNoJoin = SCOPE_IDENTITY();

INSERT INTO Student(StudentId, TotalCourses, TotalCertificates)
VALUES(@StudentNoJoin, 0, 0);

PRINT '--- Test data created ---';

-- Test add_post
PRINT '=== TEST add_post: Student has joined ===';
DECLARE @NewPostId INT;

EXEC add_post
    @ForumId = @ForumId,
    @UserId = @StudentJoin,
    @Title = N'Post by Student Join',
    @Content = N'This is a post by student who joined',
    @NewPostId = @NewPostId OUTPUT;

PRINT 'NewPostId = ' + CAST(@NewPostId AS NVARCHAR);

SELECT * FROM Post WHERE PostId = @NewPostId;

PRINT '=== TEST add_post: Student has not joined ===';
BEGIN TRY
    EXEC add_post
        @ForumId = @ForumId,
        @UserId = @StudentNoJoin,
        @Title = N'Post by Student NoJoin',
        @Content = N'This should fail',
        @NewPostId = @NewPostId OUTPUT;
END TRY
BEGIN CATCH
    PRINT 'Expected error: ' + ERROR_MESSAGE();
END CATCH;

-- Test update_post
PRINT '=== TEST update_post ===';
EXEC update_post
    @PostId = @NewPostId,
    @ForumId = @ForumId,
    @Title = N'Updated Title',
    @Content = N'Updated Content';

SELECT * FROM Post WHERE PostId = @NewPostId;

-- TEst delete_post
PRINT '=== TEST delete_post ===';
EXEC delete_post
    @PostId = @NewPostId,
    @ForumId = @ForumId;

SELECT * FROM Post WHERE PostId = @NewPostId;

-- Clean up
PRINT '=== CLEAN UP TEST DATA ===';

DELETE FROM [Join] WHERE ForumId = @ForumId;
DELETE FROM Forum WHERE ForumId = @ForumId;
DELETE FROM Course WHERE CourseId = @CourseId;
DELETE FROM Student WHERE StudentId IN (@StudentJoin, @StudentNoJoin);
DELETE FROM [User] WHERE Id IN (@StudentJoin, @StudentNoJoin);
DELETE FROM Instructor WHERE InstructorId = @InstructorId;
DELETE FROM [User] WHERE Id = @InstructorId;

PRINT '=== TEST COMPLETED AND DATA CLEANED ===';
