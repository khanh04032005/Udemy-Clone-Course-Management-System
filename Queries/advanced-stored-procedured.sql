USE ElearningDB;
GO

-- SP1: Tìm kiếm bài đăng theo Course, keyword, thời gian (JOIN + WHERE + ORDER BY)
CREATE OR ALTER PROCEDURE search_forum_posts
    @CourseId INT = NULL,
    @Keyword NVARCHAR(100) = NULL,
    @SortType VARCHAR(20) = 'newest'
AS
BEGIN
    SELECT 
        p.PostId,
        p.ForumId,
        f.Name AS ForumName,
        p.UserId,
        u.Name AS UserName,
        p.Title,
        p.Content,
        p.CreatedAt,
        COUNT(r.UserId) AS ReplyCount
    FROM Post p
    INNER JOIN Forum f ON p.ForumId = f.ForumId
    INNER JOIN [User] u ON p.UserId = u.Id
    LEFT JOIN Reply r ON p.PostId = r.PostId AND p.ForumId = r.ForumId
    WHERE 
        (@CourseId IS NULL OR f.CourseId = @CourseId)
        AND (@Keyword IS NULL OR p.Title LIKE '%' + @Keyword + '%' OR p.Content LIKE '%' + @Keyword + '%')
    GROUP BY 
        p.PostId, p.ForumId, f.Name, p.UserId, u.Name, p.Title, p.Content, p.CreatedAt
    ORDER BY 
        CASE 
            WHEN @SortType = 'newest' THEN p.CreatedAt
            WHEN @SortType = 'oldest' THEN p.CreatedAt
        END DESC,
        CASE 
            WHEN @SortType = 'most_replied' THEN COUNT(r.UserId)
        END DESC;
END;
GO

----------------------------------------------------------------------------------------------------

-- SP2: Thống kê rating trung bình mỗi Course (JOIN + GROUP BY + HAVING + Aggregate)
CREATE OR ALTER PROCEDURE course_rating_summary
    @MinRating DECIMAL(2,1) = 0,
    @MinEnrollments INT = 0
AS
BEGIN
    SELECT 
        c.CourseId,
        c.Title AS CourseTitle,
        u.Name AS InstructorName,
        i.Rating AS InstructorRating,
        COUNT(e.StudentId) AS TotalEnrollments,
        AVG(e.Rating) AS AverageRating,
        COUNT(e.Comment) AS TotalReviews
    FROM Course c
    INNER JOIN Instructor i ON c.InstructorId = i.InstructorId
    INNER JOIN [User] u ON i.InstructorId = u.Id
    LEFT JOIN Enrollment e ON c.CourseId = e.CourseId
    WHERE e.Rating IS NOT NULL
    GROUP BY 
        c.CourseId, c.Title, u.Name, i.Rating
    HAVING 
        AVG(e.Rating) >= @MinRating 
        AND COUNT(e.StudentId) >= @MinEnrollments
    ORDER BY 
        AverageRating DESC, 
        TotalEnrollments DESC;
END;
GO

