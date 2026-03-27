USE ElearningDB;
GO


CREATE OR ALTER PROCEDURE add_post
    @ForumId INT,
    @UserId INT,
    @Title NVARCHAR(100),
    @Content NVARCHAR(2000),
    @NewPostId INT OUTPUT
AS
BEGIN
    -- Validate user existence
    IF NOT EXISTS (SELECT 1 FROM [User] WHERE Id = @UserId)
    BEGIN
        RAISERROR ('User does not exist.', 16, 1);
        RETURN;
    END

    -- Validate forum existence
    IF NOT EXISTS (SELECT 1 FROM Forum WHERE ForumId = @ForumId)
    BEGIN
        RAISERROR ('Forum does not exist.', 16, 1);
        RETURN;
    END

    -- Validate user has joined the forum
    IF NOT EXISTS (SELECT 1 FROM [Join] WHERE ForumId = @ForumId AND UserId = @UserId)
    BEGIN
        RAISERROR ('User has not joined this forum and cannot create a post.', 16, 1);
        RETURN;
    END

    -- Validate input
    IF (@Title IS NULL OR LEN(@Title) = 0)
    BEGIN
        RAISERROR ('Title cannot be empty.', 16, 1);
        RETURN;
    END

    IF (@Content IS NULL OR LEN(@Content) = 0)
    BEGIN
        RAISERROR ('Content cannot be empty.', 16, 1);
        RETURN;
    END

    -- Insert new post
    INSERT INTO Post(ForumId, UserId, Title, Content, CreatedAt)
    VALUES(@ForumId, @UserId, @Title, @Content, GETDATE());

    SET @NewPostId = SCOPE_IDENTITY();

    PRINT 'Post added successfully. PostId = ' + CAST(@NewPostId AS NVARCHAR(10));
END;
GO

---------------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE update_post
    @PostId INT,
    @ForumId INT,
    @Title NVARCHAR(100),
    @Content NVARCHAR(2000)
AS
BEGIN
    -- Check if post exists
    IF NOT EXISTS (SELECT 1 FROM Post WHERE PostId = @PostId AND ForumId = @ForumId)
    BEGIN
        RAISERROR ('Post does not exist.', 16, 1);
        RETURN;
    END

    -- Validate input
    IF (@Title IS NULL OR LEN(@Title) = 0)
    BEGIN
        RAISERROR ('Title cannot be empty.', 16, 1);
        RETURN;
    END

    IF (@Content IS NULL OR LEN(@Content) = 0)
    BEGIN
        RAISERROR ('Content cannot be empty.', 16, 1);
        RETURN;
    END

    -- Update post
    UPDATE Post
    SET Title = @Title,
        Content = @Content
    WHERE PostId = @PostId AND ForumId = @ForumId;

    PRINT 'Post updated successfully.';
END;
GO

--------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE delete_post
    @PostId INT,
    @ForumId INT
AS
BEGIN
    -- Validate post existence
    IF NOT EXISTS (SELECT 1 FROM Post WHERE PostId = @PostId AND ForumId = @ForumId)
    BEGIN
        RAISERROR ('Cannot delete: Post does not exist.', 16, 1);
        RETURN;
    END

    -- Delete replies first (FK constraint)
    DELETE FROM Reply 
    WHERE PostId = @PostId AND ForumId = @ForumId;

    -- Delete post
    DELETE FROM Post 
    WHERE PostId = @PostId AND ForumId = @ForumId;

    PRINT 'Post deleted successfully.';
END;
GO

---------------------------------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE add_reply
    @PostId INT,
    @ForumId INT,
    @UserId INT,
    @Content NVARCHAR(2000)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM Post WHERE PostId=@PostId AND ForumId=@ForumId
    )
    BEGIN
        RAISERROR('Post not found.',16,1);
        RETURN;
    END

    IF NOT EXISTS (
        SELECT 1 FROM [Join] WHERE ForumId=@ForumId AND UserId=@UserId
    )
    BEGIN
        RAISERROR('User must join forum to reply.',16,1);
        RETURN;
    END

    INSERT INTO Reply(PostId, ForumId, UserId, Content, Time)
    VALUES(@PostId, @ForumId, @UserId, @Content, GETDATE());
END
GO

--------------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE delete_reply
    @ReplyId INT,
    @PostId INT,
    @ForumId INT
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM Reply 
        WHERE ReplyId=@ReplyId 
          AND PostId=@PostId 
          AND ForumId=@ForumId
    )
    BEGIN
        RAISERROR('Reply not found.',16,1);
        RETURN;
    END

    DELETE FROM Reply 
    WHERE ReplyId=@ReplyId 
      AND PostId=@PostId 
      AND ForumId=@ForumId;
END
GO

-------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE get_replies_by_post
    @PostId INT,
    @ForumId INT
AS
BEGIN
    SELECT 
        r.ReplyId,
        r.PostId,
        r.ForumId,
        r.UserId,
        u.Name AS UserName,
        r.Content,
        r.Time
    FROM Reply r
    INNER JOIN [User] u ON r.UserId = u.Id
    WHERE r.PostId = @PostId
      AND r.ForumId = @ForumId
    ORDER BY r.Time ASC;
END;
GO

-----------------------------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE get_forum_detail
    @ForumId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- 1) Lấy thông tin forum
    SELECT 
        f.ForumId,
        f.Name AS ForumName,
        f.Description,
        f.CourseId
    FROM Forum f
    WHERE f.ForumId = @ForumId;


    -- 2) Lấy danh sách bài post trong forum
    SELECT 
        p.PostId,
        p.Title,
        p.Content,
        p.CreatedAt,
        u.Id AS UserId,
        u.Name AS UserName,
        COUNT(r.ReplyId) AS ReplyCount
    FROM Post p
    INNER JOIN [User] u ON p.UserId = u.Id
    LEFT JOIN Reply r 
        ON r.PostId = p.PostId AND r.ForumId = p.ForumId
    WHERE p.ForumId = @ForumId
    GROUP BY 
        p.PostId, p.Title, p.Content, p.CreatedAt, u.Id, u.Name
    ORDER BY p.CreatedAt DESC;
END;
GO


