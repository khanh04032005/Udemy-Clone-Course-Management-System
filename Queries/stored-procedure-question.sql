USE ElearningDB;
GO

-- Add question
CREATE OR ALTER PROCEDURE add_question
    @InstructorId INT,
    @CourseId INT,
    @Content NVARCHAR(1000),
    @NewQuestionId INT OUTPUT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Instructor WHERE InstructorId = @InstructorId)
        RAISERROR('Instructor not found.', 16, 1);

    IF NOT EXISTS (SELECT 1 FROM Course WHERE CourseId = @CourseId)
        RAISERROR('Course not found.', 16, 1);

    IF (@Content IS NULL OR LEN(@Content) = 0)
        RAISERROR('Content cannot be empty.', 16, 1);

    INSERT INTO Question (Content, InstructorId, CourseId)
    VALUES (@Content, @InstructorId, @CourseId);

    SET @NewQuestionId = SCOPE_IDENTITY();
END;
GO

-- Update question
CREATE OR ALTER PROCEDURE update_question
    @QuestionId INT,
    @InstructorId INT,
    @Content NVARCHAR(1000)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM Question
        WHERE QuestionId = @QuestionId
          AND InstructorId = @InstructorId
    )
        RAISERROR('Question not found or permission denied.', 16, 1);

    IF (@Content IS NULL OR LEN(@Content) = 0)
        RAISERROR('Content cannot be empty.', 16, 1);

    UPDATE Question
    SET Content = @Content
    WHERE QuestionId = @QuestionId;
END;
GO

-- Delete question
CREATE OR ALTER PROCEDURE delete_question
    @QuestionId INT,
    @InstructorId INT
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM Question
        WHERE QuestionId = @QuestionId
          AND InstructorId = @InstructorId
    )
        RAISERROR('Question not found or permission denied.', 16, 1);

    DELETE FROM [Option] WHERE QuestionId = @QuestionId;
    DELETE FROM TestQuestion WHERE QuestionId = @QuestionId;
    DELETE FROM QuizQuestion WHERE QuestionId = @QuestionId;

    DELETE FROM Question WHERE QuestionId = @QuestionId;
END;
GO

---------------------------------------------------------------------------------------------------------

-- Add option
CREATE OR ALTER PROCEDURE add_option
    @QuestionId INT,
    @InstructorId INT,
    @Content NVARCHAR(200),
    @IsCorrect BIT,
    @NewOptionId INT OUTPUT
AS
BEGIN
    -- Validate content
    IF (@Content IS NULL OR LTRIM(RTRIM(@Content)) = '')
    BEGIN
        RAISERROR('Option content cannot be empty.', 16, 1);
        RETURN;
    END

    -- Check ownership
    IF NOT EXISTS (
        SELECT 1 FROM Question 
        WHERE QuestionId = @QuestionId 
          AND InstructorId = @InstructorId
    )
    BEGIN
        RAISERROR('Permission denied: You are not the owner of this question.', 16, 1);
        RETURN;
    END

    -- Insert option
    INSERT INTO [Option] (QuestionId, OptionText, IsCorrect)
    VALUES (@QuestionId, @Content, @IsCorrect);

    SET @NewOptionId = SCOPE_IDENTITY();
END
GO

-- Update option
CREATE OR ALTER PROCEDURE update_option
    @OptionId INT,
    @InstructorId INT,
    @Content NVARCHAR(200),
    @IsCorrect BIT
AS
BEGIN
    -- Validate content
    IF (@Content IS NULL OR LTRIM(RTRIM(@Content)) = '')
    BEGIN
        RAISERROR('Option content cannot be empty.', 16, 1);
        RETURN;
    END

    -- Check ownership
    IF NOT EXISTS (
        SELECT 1
        FROM [Option] O
        JOIN Question Q ON Q.QuestionId = O.QuestionId
        WHERE O.OptionId = @OptionId
          AND Q.InstructorId = @InstructorId
    )
    BEGIN
        RAISERROR('Permission denied: You cannot update this option.', 16, 1);
        RETURN;
    END

    -- Update option
    UPDATE [Option]
    SET OptionText = @Content,
        IsCorrect = @IsCorrect
    WHERE OptionId = @OptionId;
END
GO

-- Deleted option
CREATE OR ALTER PROCEDURE delete_option
    @OptionId INT,
    @InstructorId INT
AS
BEGIN
    -- Check ownership
    IF NOT EXISTS (
        SELECT 1
        FROM [Option] O
        JOIN Question Q ON Q.QuestionId = O.QuestionId
        WHERE O.OptionId = @OptionId
          AND Q.InstructorId = @InstructorId
    )
    BEGIN
        RAISERROR('Permission denied: You cannot delete this option.', 16, 1);
        RETURN;
    END

    DELETE FROM [Option] WHERE OptionId = @OptionId;
END
GO
