USE ElearningDB;
GO

CREATE OR ALTER PROCEDURE add_test
    @CourseId INT,
    @Title NVARCHAR(100),
    @Description NVARCHAR(1000),
    @TimeLimit INT,
    @PassScore INT,
    @Weight DECIMAL(3,2),
    @NewTestId INT OUTPUT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Course WHERE CourseId = @CourseId)
    BEGIN
        RAISERROR('Course does not exist.', 16, 1);
        RETURN;
    END

    IF (@Title IS NULL OR LEN(@Title) = 0)
    BEGIN
        RAISERROR('Title cannot be empty.', 16, 1);
        RETURN;
    END

    IF (@TimeLimit <= 0)
    BEGIN
        RAISERROR('TimeLimit must be positive.', 16, 1);
        RETURN;
    END

    IF (@PassScore < 0 OR @PassScore > 100)
    BEGIN
        RAISERROR('PassScore must be between 0 and 100.', 16, 1);
        RETURN;
    END

    IF (@Weight <= 0 OR @Weight > 1)
    BEGIN
        RAISERROR('Weight must be between 0.01 and 1.00.', 16, 1);
        RETURN;
    END

    INSERT INTO Test (CourseId, Title, Description, TimeLimit, PassScore, Weight)
    VALUES (@CourseId, @Title, @Description, @TimeLimit, @PassScore, @Weight);

    SET @NewTestId = SCOPE_IDENTITY();

    PRINT 'Test added successfully. TestId = ' + CAST(@NewTestId AS NVARCHAR(10));
END;
GO

CREATE OR ALTER PROCEDURE update_test
    @TestId INT,
    @CourseId INT,
    @Title NVARCHAR(100),
    @Description NVARCHAR(1000),
    @TimeLimit INT,
    @PassScore INT,
    @Weight DECIMAL(3,2)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Test WHERE TestId = @TestId AND CourseId = @CourseId)
    BEGIN
        RAISERROR('Test does not exist.', 16, 1);
        RETURN;
    END

    IF (@Title IS NULL OR LEN(@Title) = 0)
    BEGIN
        RAISERROR('Title cannot be empty.', 16, 1);
        RETURN;
    END

    IF (@TimeLimit <= 0)
    BEGIN
        RAISERROR('TimeLimit must be positive.', 16, 1);
        RETURN;
    END

    IF (@PassScore < 0 OR @PassScore > 100)
    BEGIN
        RAISERROR('PassScore must be between 0 and 100.', 16, 1);
        RETURN;
    END

    IF (@Weight <= 0 OR @Weight > 1)
    BEGIN
        RAISERROR('Weight must be between 0.01 and 1.00.', 16, 1);
        RETURN;
    END

    UPDATE Test
    SET Title = @Title,
        Description = @Description,
        TimeLimit = @TimeLimit,
        PassScore = @PassScore,
        Weight = @Weight
    WHERE TestId = @TestId AND CourseId = @CourseId;

    PRINT 'Test updated successfully.';
END;
GO

CREATE OR ALTER PROCEDURE delete_test
    @TestId INT,
    @CourseId INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Test WHERE TestId = @TestId AND CourseId = @CourseId)
    BEGIN
        RAISERROR('Test does not exist.', 16, 1);
        RETURN;
    END

    DELETE FROM TestQuestion WHERE TestId = @TestId AND CourseId = @CourseId;

    DELETE FROM TakeTest WHERE TestId = @TestId AND CourseId = @CourseId;

    DELETE FROM Test WHERE TestId = @TestId AND CourseId = @CourseId;

    PRINT 'Test deleted successfully.';
END;
GO

CREATE OR ALTER PROCEDURE add_test_question
    @TestId INT,
    @CourseId INT,
    @QuestionId INT,
    @InstructorId INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Test WHERE TestId = @TestId AND CourseId = @CourseId)
    BEGIN
        RAISERROR('Test does not exist.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (
        SELECT 1 
        FROM Question 
        WHERE QuestionId = @QuestionId 
          AND InstructorId = @InstructorId
    )
    BEGIN
        RAISERROR('Question does not exist or does not belong to this Instructor.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM TestQuestion WHERE TestId = @TestId AND CourseId = @CourseId AND QuestionId = @QuestionId)
    BEGIN
        RAISERROR('Question already added to this test.', 16, 1);
        RETURN;
    END

    INSERT INTO TestQuestion (TestId, CourseId, QuestionId)
    VALUES (@TestId, @CourseId, @QuestionId);

    PRINT 'Question added to Test successfully.';
END;
GO

CREATE OR ALTER PROCEDURE delete_test_question
    @TestId INT,
    @CourseId INT,
    @QuestionId INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM TestQuestion WHERE TestId = @TestId AND CourseId = @CourseId AND QuestionId = @QuestionId)
    BEGIN
        RAISERROR('Question not found in this test.', 16, 1);
        RETURN;
    END

    DELETE FROM TestQuestion WHERE TestId = @TestId AND CourseId = @CourseId AND QuestionId = @QuestionId;

    PRINT 'Question removed from Test successfully.';
END;
GO
