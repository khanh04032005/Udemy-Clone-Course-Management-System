USE ElearningDB;
GO

PRINT '=== TEST PROCEDURES Question & Option with CourseId ===';

DECLARE 
    @InstructorA INT, 
    @InstructorB INT, 
    @CourseId INT,
    @QuestionId INT,
    @OptionId1 INT,
    @OptionId2 INT;

-- Insert Instructor A
INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass123', N'Instructor A', '0901111111', 'instA@test.com', GETDATE(), N'Instructor A', 'Instructor');
SET @InstructorA = SCOPE_IDENTITY();
INSERT INTO Instructor(InstructorId, Expertise, Rating)
VALUES(@InstructorA, N'Test Expertise', 4.5);

-- Insert Instructor B (to test permission)
INSERT INTO [User](Password, Name, Phone, Email, CreatedDate, Introduce, Role)
VALUES('pass456', N'Instructor B', '0902222222', 'instB@test.com', GETDATE(), N'Instructor B', 'Instructor');
SET @InstructorB = SCOPE_IDENTITY();
INSERT INTO Instructor(InstructorId, Expertise, Rating)
VALUES(@InstructorB, N'Test Expertise B', 4.0);

PRINT '--- Instructors created ---';

-- Insert Course
INSERT INTO Course (Title, PublishedDate, Description, InstructorId)
VALUES (N'Test Course', GETDATE(), N'Test Course Description', @InstructorA);
SET @CourseId = SCOPE_IDENTITY();

PRINT '--- Course created ---';

-- === Test add_question ===
PRINT '=== TEST add_question ===';
EXEC add_question
    @InstructorId = @InstructorA,
    @CourseId = @CourseId,
    @Content = N'What is 2 + 2?',
    @NewQuestionId = @QuestionId OUTPUT;
PRINT 'QuestionId = ' + CAST(@QuestionId AS NVARCHAR);

SELECT * FROM Question WHERE QuestionId = @QuestionId;

-- === Test update_question by owner ===
PRINT '=== TEST update_question by owner ===';
EXEC update_question
    @QuestionId = @QuestionId,
    @InstructorId = @InstructorA,
    @Content = N'What is 3 + 3?';

SELECT * FROM Question WHERE QuestionId = @QuestionId;

-- === Test update_question by non-owner ===
PRINT '--- Attempt update_question by non-owner ---';
BEGIN TRY
    EXEC update_question
        @QuestionId = @QuestionId,
        @InstructorId = @InstructorB,
        @Content = N'Attempt by wrong instructor';
END TRY
BEGIN CATCH
    PRINT 'Expected error: ' + ERROR_MESSAGE();
END CATCH;

-- === Test add_option ===
PRINT '=== TEST add_option ===';
EXEC add_option
    @QuestionId = @QuestionId,
    @InstructorId = @InstructorA,
    @Content = N'5',
    @IsCorrect = 0,
    @NewOptionId = @OptionId1 OUTPUT;
PRINT 'OptionId1 = ' + CAST(@OptionId1 AS NVARCHAR);

EXEC add_option
    @QuestionId = @QuestionId,
    @InstructorId = @InstructorA,
    @Content = N'6',
    @IsCorrect = 1,
    @NewOptionId = @OptionId2 OUTPUT;
PRINT 'OptionId2 = ' + CAST(@OptionId2 AS NVARCHAR);

SELECT * FROM [Option] WHERE QuestionId = @QuestionId;

-- === Test update_option by owner ===
PRINT '=== TEST update_option by owner ===';
EXEC update_option
    @OptionId = @OptionId1,
    @InstructorId = @InstructorA,
    @Content = N'4',
    @IsCorrect = 1;

SELECT * FROM [Option] WHERE OptionId IN (@OptionId1, @OptionId2);

-- === Test update_option by non-owner ===
PRINT '--- Attempt update_option by non-owner ---';
BEGIN TRY
    EXEC update_option
        @OptionId = @OptionId1,
        @InstructorId = @InstructorB,
        @Content = N'Wrong Update',
        @IsCorrect = 0;
END TRY
BEGIN CATCH
    PRINT 'Expected error: ' + ERROR_MESSAGE();
END CATCH;

-- === Test delete_option by owner ===
PRINT '=== TEST delete_option by owner ===';
EXEC delete_option
    @OptionId = @OptionId1,
    @InstructorId = @InstructorA;

SELECT * FROM [Option] WHERE QuestionId = @QuestionId;

-- === Test delete_option by non-owner ===
PRINT '--- Attempt delete_option by non-owner ---';
BEGIN TRY
    EXEC delete_option
        @OptionId = @OptionId2,
        @InstructorId = @InstructorB;
END TRY
BEGIN CATCH
    PRINT 'Expected error: ' + ERROR_MESSAGE();
END CATCH;

-- === Test delete_question by owner ===
PRINT '=== TEST delete_question by owner ===';
EXEC delete_question
    @QuestionId = @QuestionId,
    @InstructorId = @InstructorA;

SELECT * FROM Question WHERE QuestionId = @QuestionId;
SELECT * FROM [Option] WHERE QuestionId = @QuestionId;

-- === Clean up instructors and course ===
DELETE FROM Course WHERE CourseId = @CourseId;
DELETE FROM Instructor WHERE InstructorId IN (@InstructorA, @InstructorB);
DELETE FROM [User] WHERE Id IN (@InstructorA, @InstructorB);

PRINT '=== TEST COMPLETED AND DATA CLEANED ===';
