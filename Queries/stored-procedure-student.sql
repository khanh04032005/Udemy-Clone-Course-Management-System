CREATE OR ALTER PROCEDURE get_student_courses
    @StudentId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        e.CourseId,
        c.Title AS CourseTitle,
        u.Name AS InstructorName,
        f.Name AS ForumName,
        CASE 
            WHEN cert.CertificateId IS NULL THEN 0
            ELSE 1
        END AS HasCertificate,
        e.Rating,
        e.Comment,
        e.Date AS EnrollDate
    FROM Enrollment e
    JOIN Course c ON c.CourseId = e.CourseId
    JOIN Instructor i ON i.InstructorId = c.InstructorId
    JOIN [User] u ON u.Id = i.InstructorId
    LEFT JOIN Certificate cert 
        ON cert.CourseId = e.CourseId AND cert.StudentId = e.StudentId
    LEFT JOIN Forum f ON f.CourseId = c.CourseId
    WHERE e.StudentId = @StudentId
    ORDER BY e.Date DESC;
END;
GO

-------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE get_student_certificates
    @StudentId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        cert.CertificateId,
        cert.CourseId,
        c.Title AS CourseTitle,
        cert.Rank,
        cert.DateOfIssue
    FROM Certificate cert
    JOIN Course c ON c.CourseId = cert.CourseId
    WHERE cert.StudentId = @StudentId
    ORDER BY cert.DateOfIssue DESC;
END;
GO

-------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE get_available_courses_for_student
    @StudentId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        c.CourseId,
        c.Title,
        c.Description,
        c.PublishedDate,
        i.InstructorId,
        u.Name AS InstructorName,

        CASE 
            WHEN e.StudentId IS NULL THEN 0
            ELSE 1
        END AS IsEnrolled,

        CASE
            WHEN cert.CertificateId IS NULL THEN 0
            ELSE 1
        END AS HasCertificate

    FROM Course c
    INNER JOIN Instructor i 
        ON c.InstructorId = i.InstructorId
    INNER JOIN [User] u 
        ON i.InstructorId = u.Id

    LEFT JOIN Enrollment e 
        ON e.CourseId = c.CourseId 
       AND e.StudentId = @StudentId

    LEFT JOIN Certificate cert
        ON cert.CourseId = c.CourseId
       AND cert.StudentId = @StudentId

    ORDER BY c.CourseId;
END;
GO

---------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE login_user
    @Email VARCHAR(50),
    @Password VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        Id,
        Name,
        Role
    FROM [User]
    WHERE Email = @Email
      AND Password = @Password;
END;
GO

---------------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE cleanup_student_course_data
    @StudentId INT,
    @CourseId INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @ForumId INT;
    SELECT @ForumId = ForumId
    FROM Forum
    WHERE CourseId = @CourseId;

    DELETE FROM Reply
    WHERE ForumId = @ForumId
      AND UserId = @StudentId;

    DELETE FROM Post
    WHERE ForumId = @ForumId
      AND UserId = @StudentId;

    DELETE FROM [Join]
    WHERE ForumId = @ForumId
      AND UserId = @StudentId;

    DELETE FROM TakeQuiz
    WHERE StudentId = @StudentId
      AND CourseId = @CourseId;

    DELETE FROM TakeTest
    WHERE StudentId = @StudentId
      AND CourseId = @CourseId;

    DELETE FROM Enrollment
    WHERE StudentId = @StudentId
      AND CourseId = @CourseId;

    DELETE FROM Certificate
    WHERE StudentId = @StudentId
      AND CourseId = @CourseId;

END;
GO

