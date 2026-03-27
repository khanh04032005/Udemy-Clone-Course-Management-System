USE ElearningDB;
GO

CREATE OR ALTER PROCEDURE create_enrollment
    @CourseId INT,
    @StudentId INT,
    @Rating DECIMAL(2,1) = NULL,
    @Comment NVARCHAR(1000) = NULL,
    @Date DATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Course WHERE CourseId = @CourseId)
    BEGIN
        RAISERROR ('Course does not exist.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM Student WHERE StudentId = @StudentId)
    BEGIN
        RAISERROR ('Student does not exist.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Enrollment WHERE CourseId = @CourseId AND StudentId = @StudentId)
    BEGIN
        RAISERROR ('Student already enrolled in course.', 16, 1);
        RETURN;
    END

    INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date)
    VALUES (@CourseId, @StudentId, @Rating, @Comment, @Date);

    DECLARE @ForumId INT;

    SELECT @ForumId = ForumId
    FROM Forum
    WHERE CourseId = @CourseId;

    IF @ForumId IS NULL
    BEGIN
        RAISERROR ('Forum for this course does not exist.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (
        SELECT 1 FROM [Join]
        WHERE ForumId = @ForumId AND UserId = @StudentId
    )
    BEGIN
        INSERT INTO [Join] (ForumId, UserId)
        VALUES (@ForumId, @StudentId);
    END

    UPDATE Student
    SET TotalCourses = TotalCourses + 1
    WHERE StudentId = @StudentId;

END
GO

----------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE update_enrollment_feedback
    @CourseId INT,
    @StudentId INT,
    @Rating DECIMAL(2,1),
    @Comment NVARCHAR(1000) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1 FROM Enrollment 
        WHERE CourseId = @CourseId AND StudentId = @StudentId
    )
    BEGIN
        RAISERROR ('Enrollment does not exist.', 16, 1);
        RETURN;
    END

    UPDATE Enrollment
    SET Rating = @Rating,
        Comment = @Comment
    WHERE CourseId = @CourseId AND StudentId = @StudentId;

END
GO

----------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE delete_enrollment
    @CourseId INT,
    @StudentId INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1 FROM Enrollment WHERE CourseId=@CourseId AND StudentId=@StudentId
    )
    BEGIN
        RAISERROR ('Enrollment not found.', 16, 1);
        RETURN;
    END

    DELETE FROM Enrollment 
    WHERE CourseId=@CourseId AND StudentId=@StudentId;

END
GO