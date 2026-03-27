USE ElearningDB;
GO


CREATE OR ALTER TRIGGER check_prerequisite_certificate
ON Enrollment
FOR INSERT
AS
BEGIN
    DECLARE @StudentId INT,
            @CourseId INT;

    SELECT @StudentId = StudentId,
           @CourseId = CourseId
    FROM inserted;

    IF EXISTS (
        SELECT 1
        FROM Prerequisite
        WHERE CourseId = @CourseId
    )
    BEGIN
        IF EXISTS (
            SELECT p.RequiredCourseId
            FROM Prerequisite p
            LEFT JOIN Certificate c
                ON c.CourseId = p.RequiredCourseId
               AND c.StudentId = @StudentId
            WHERE p.CourseId = @CourseId
              AND c.CertificateId IS NULL
        )
        BEGIN
            RAISERROR (
                'Enrollment denied: the student has not passed all prerequisite courses.',
                16, 1
            );
            ROLLBACK TRANSACTION;
            RETURN;
        END
    END
END;
GO

----------------------------------------------------------------------------------------------------

CREATE OR ALTER TRIGGER update_instructor_rating
ON Enrollment
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH ChangedCourses AS (
        SELECT CourseId FROM inserted
        UNION
        SELECT CourseId FROM deleted
    ),
    ChangedInstructors AS (
        SELECT DISTINCT c.InstructorId
        FROM Course c
        JOIN ChangedCourses cc ON cc.CourseId = c.CourseId
    )
    UPDATE Instructor
    SET Rating =
    (
        SELECT AVG(e.Rating)
        FROM Enrollment e
        JOIN Course c ON c.CourseId = e.CourseId
        WHERE c.InstructorId = Instructor.InstructorId
          AND e.Rating IS NOT NULL
    )
    WHERE InstructorId IN (SELECT InstructorId FROM ChangedInstructors);
END;
GO


----------------------------------------------------------------------------------------------------

CREATE OR ALTER TRIGGER trg_issue_certificate_after_final_test
ON TakeTest
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH Changed AS (
        SELECT StudentId, CourseId
        FROM inserted
    )
    SELECT DISTINCT c.StudentId, c.CourseId
    INTO #ChangedRows
    FROM Changed c;

    DECLARE @StudentId INT, @CourseId INT;
    DECLARE cur CURSOR FOR
        SELECT StudentId, CourseId FROM #ChangedRows;

    OPEN cur;
    FETCH NEXT FROM cur INTO @StudentId, @CourseId;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        DECLARE @Result NVARCHAR(20);

        SELECT @Result = dbo.calculate_final_gpa_cursor(@StudentId, @CourseId);

        IF (@Result = 'Failed')
        BEGIN
            EXEC cleanup_student_course_data @StudentId, @CourseId;

            FETCH NEXT FROM cur INTO @StudentId, @CourseId;
            CONTINUE;
        END

        BEGIN
            INSERT INTO Certificate (Name, DateOfIssue, StudentId, CourseId, Rank)
            VALUES (
                CONCAT('Course ', @CourseId, ' Certificate'),
                GETDATE(),
                @StudentId,
                @CourseId,
                @Result  
            );
            UPDATE Student
            SET TotalCertificates = TotalCertificates + 1
            WHERE StudentId = @StudentId;
        END

        FETCH NEXT FROM cur INTO @StudentId, @CourseId;
    END

    CLOSE cur;
    DEALLOCATE cur;
END;
GO
