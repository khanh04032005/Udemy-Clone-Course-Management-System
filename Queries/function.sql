USE ElearningDB;
GO

CREATE OR ALTER FUNCTION calculate_final_gpa_cursor
(
    @StudentId INT,
    @CourseId INT
)
RETURNS NVARCHAR(20)
AS
BEGIN
    DECLARE 
        @QuizScore FLOAT = 0,
        @QuizCount INT = 0,
        @QuizAvg FLOAT = 0,
        @FinalScore FLOAT = 0,
        @PassScore INT = 0,
        @FinalWeight FLOAT = 0,
        @QuizWeight FLOAT = 0,
        @FinalGPA FLOAT = 0,
        @Rank NVARCHAR(20),
        @TempGrade FLOAT;

    IF NOT EXISTS (SELECT 1 FROM Student WHERE StudentId = @StudentId)
        RETURN 'Invalid Student';

    IF NOT EXISTS (SELECT 1 FROM Course WHERE CourseId = @CourseId)
        RETURN 'Invalid Course';

    DECLARE quiz_cursor CURSOR FOR
        SELECT Grade
        FROM TakeQuiz
        WHERE StudentId = @StudentId AND CourseId = @CourseId;

    OPEN quiz_cursor;

    FETCH NEXT FROM quiz_cursor INTO @TempGrade;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        IF (@TempGrade IS NOT NULL AND @TempGrade < 10) 
        BEGIN
            CLOSE quiz_cursor;
            DEALLOCATE quiz_cursor;
            RETURN 'Failed';
        END

        SET @QuizScore = @QuizScore + @TempGrade;
        SET @QuizCount = @QuizCount + 1;

        FETCH NEXT FROM quiz_cursor INTO @TempGrade;
    END

    CLOSE quiz_cursor;
    DEALLOCATE quiz_cursor;

    IF (@QuizCount > 0)
        SET @QuizAvg = @QuizScore / @QuizCount;
    ELSE
        SET @QuizAvg = 0;

    SELECT 
        @FinalScore = tt.Grade,
        @PassScore = t.PassScore,
        @FinalWeight = t.Weight  
    FROM TakeTest tt
    JOIN Test t ON t.TestId = tt.TestId
    WHERE tt.StudentId = @StudentId
      AND tt.CourseId = @CourseId;

    IF (@FinalScore IS NULL OR @FinalScore < @PassScore)
        RETURN 'Failed';

    SET @QuizWeight = 1 - @FinalWeight;

    SET @FinalGPA =
          (@QuizAvg * @QuizWeight)
        + (@FinalScore * @FinalWeight);

    IF (@FinalGPA < 40)
        RETURN 'Failed';

    IF (@FinalGPA >= 85)
        SET @Rank = 'A';
    ELSE IF (@FinalGPA >= 70)
        SET @Rank = 'B';
    ELSE IF (@FinalGPA >= 40)
        SET @Rank = 'C';
    ELSE
        RETURN 'Failed';

    RETURN @Rank;
END;
GO

----------------------------------------------------------------------------------------------------

CREATE OR ALTER FUNCTION count_user_posts
(
    @UserId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @PostCount INT;

    IF @UserId IS NULL OR @UserId <= 0
    BEGIN
        RETURN 0;
    END

    DECLARE PostCursor CURSOR FOR
        SELECT PostId
        FROM Post
        WHERE UserId = @UserId;

    DECLARE @PostId INT;
    SET @PostCount = 0;

    OPEN PostCursor;
    FETCH NEXT FROM PostCursor INTO @PostId;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @PostCount = @PostCount + 1;
        FETCH NEXT FROM PostCursor INTO @PostId;
    END

    CLOSE PostCursor;
    DEALLOCATE PostCursor;

    RETURN @PostCount;
END
GO
