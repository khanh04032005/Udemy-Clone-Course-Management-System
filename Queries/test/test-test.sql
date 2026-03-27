USE ElearningDB;
GO

PRINT '=== TEST PROCEDURES add_test, update_test, delete_test, add_test_question, delete_test_question with CourseId ===';

DECLARE @InstructorId INT, @OtherInstructorId INT, @CourseId INT;
DECLARE @TestId INT, @QuestionId INT, @WrongQuestionId INT;

-- Create instructor, course
INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass123', N'Instructor A', '0901111111', 'instA@test.com', GETDATE(), N'Instructor A', 'Instructor');
SET @InstructorId = SCOPE_IDENTITY();

INSERT INTO Instructor(InstructorId, Expertise, Rating)
VALUES(@InstructorId, N'Test Expertise', 4.5);

INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass456', N'Instructor B', '0904444444', 'instB@test.com', GETDATE(), N'Instructor B', 'Instructor');
SET @OtherInstructorId = SCOPE_IDENTITY();

INSERT INTO Instructor(InstructorId, Expertise, Rating)
VALUES(@OtherInstructorId, N'Test Expertise B', 4.0);

-- Course
INSERT INTO Course(Title, PublishedDate, Description, InstructorId)
VALUES(N'Test Course', GETDATE(), N'Description', @InstructorId);
SET @CourseId = SCOPE_IDENTITY();

PRINT '--- Test data created ---';

-- Add test
PRINT '=== TEST add_test: valid ===';
EXEC add_test
    @CourseId = @CourseId,
    @Title = N'Test 1',
    @Description = N'Description',
    @TimeLimit = 60,
    @PassScore = 70,
    @Weight = 0.5,
    @NewTestId = @TestId OUTPUT;

PRINT 'New TestId = ' + CAST(@TestId AS NVARCHAR);
SELECT * FROM Test WHERE TestId = @TestId;

-- Add question
PRINT '=== TEST add_question: valid ===';
EXEC add_question
    @InstructorId = @InstructorId,
    @CourseId = @CourseId,
    @Content = N'Question 1 content',
    @NewQuestionId = @QuestionId OUTPUT;

PRINT 'New QuestionId = ' + CAST(@QuestionId AS NVARCHAR);

EXEC add_question
    @InstructorId = @OtherInstructorId,
    @CourseId = @CourseId,
    @Content = N'Other Instructor Question',
    @NewQuestionId = @WrongQuestionId OUTPUT;

PRINT '=== TEST add_test_question: valid ===';
EXEC add_test_question
    @TestId = @TestId,
    @CourseId = @CourseId,
    @QuestionId = @QuestionId,
    @InstructorId = @InstructorId;

SELECT * FROM TestQuestion WHERE TestId = @TestId;

PRINT '=== TEST add_test_question: wrong instructor ===';
BEGIN TRY
    EXEC add_test_question
        @TestId = @TestId,
        @CourseId = @CourseId,
        @QuestionId = @WrongQuestionId,
        @InstructorId = @InstructorId;
END TRY
BEGIN CATCH
    PRINT 'Expected error: ' + ERROR_MESSAGE();
END CATCH;

-- Delete test question
PRINT '=== TEST delete_test_question: valid ===';
EXEC delete_test_question
    @TestId = @TestId,
    @CourseId = @CourseId,
    @QuestionId = @QuestionId;

SELECT * FROM TestQuestion WHERE TestId = @TestId;

-- Delete non-existent test question
PRINT '=== TEST delete_test_question: non-existent ===';
BEGIN TRY
    EXEC delete_test_question
        @TestId = @TestId,
        @CourseId = @CourseId,
        @QuestionId = @QuestionId;
END TRY
BEGIN CATCH
    PRINT 'Expected error: ' + ERROR_MESSAGE();
END CATCH;

-- Update test
PRINT '=== TEST update_test ===';
EXEC update_test
    @TestId = @TestId,
    @CourseId = @CourseId,
    @Title = N'Test Updated',
    @Description = N'Updated Description',
    @TimeLimit = 90,
    @PassScore = 80,
    @Weight = 0.6;

SELECT * FROM Test WHERE TestId = @TestId;

-- Delete test
PRINT '=== TEST delete_test ===';
EXEC delete_test
    @TestId = @TestId,
    @CourseId = @CourseId;

SELECT * FROM Test WHERE TestId = @TestId;

-- CLEAN UP
PRINT '=== CLEAN UP ===';
DELETE FROM Question WHERE QuestionId IN (@QuestionId, @WrongQuestionId);
DELETE FROM Course WHERE CourseId = @CourseId;
DELETE FROM Instructor WHERE InstructorId IN (@InstructorId, @OtherInstructorId);
DELETE FROM [User] WHERE Id IN (@InstructorId, @OtherInstructorId);

PRINT '=== TEST COMPLETED AND DATA CLEANED ===';
