IF DB_ID('ElearningDB') IS NULL
BEGIN
    CREATE DATABASE ElearningDB;
END
GO

USE ElearningDB;
GO

-- User
CREATE TABLE [User] (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Password VARCHAR(50) NOT NULL,
    Name NVARCHAR(50) NOT NULL,
    Phone CHAR(10) UNIQUE,
    Email VARCHAR(50) UNIQUE NOT NULL,
    CreatedDate DATE NOT NULL,
    Introduce NVARCHAR(1000),
    Role VARCHAR(10) NOT NULL CHECK (Role IN ('Instructor', 'Student'))
);

-- Student
CREATE TABLE Student (
    StudentId INT PRIMARY KEY,
    TotalCourses INT,
    TotalCertificates INT,
    FOREIGN KEY (StudentId) REFERENCES [User](Id)
);

-- Instructor
CREATE TABLE Instructor (
    InstructorId INT PRIMARY KEY,
    Expertise NVARCHAR(50) NOT NULL,
    Rating DECIMAL(2,1),
    FOREIGN KEY (InstructorId) REFERENCES [User](Id)
);

-- InstructorCertificate
CREATE TABLE InstructorCertificate (
    InstructorId INT NOT NULL,
    Certificate VARCHAR(100) NOT NULL,
    PRIMARY KEY (InstructorId, Certificate),
    FOREIGN KEY (InstructorId) REFERENCES Instructor(InstructorId)
);

-- Course
CREATE TABLE Course (
    CourseId INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(100) NOT NULL,
    PublishedDate DATE NOT NULL,
    Description NVARCHAR(1000) NOT NULL,
    InstructorId INT NOT NULL,
    FOREIGN KEY (InstructorId) REFERENCES Instructor(InstructorId)
);

-- Category
CREATE TABLE Category (
    CourseId INT NOT NULL,
    Category NVARCHAR(100) NOT NULL,
    PRIMARY KEY (CourseId, Category),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- Prerequisite
CREATE TABLE Prerequisite (
    CourseId INT NOT NULL,
    RequiredCourseId INT NOT NULL,
    PRIMARY KEY (CourseId, RequiredCourseId),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId),
    FOREIGN KEY (RequiredCourseId) REFERENCES Course(CourseId)
);

-- Section
CREATE TABLE Section (
    SectionNo INT NOT NULL,
    CourseId INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    PRIMARY KEY (SectionNo, CourseId),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- Lesson
CREATE TABLE Lesson (
    LessonNo INT NOT NULL,
    SectionNo INT NOT NULL,
    CourseId INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    PRIMARY KEY (LessonNo, SectionNo, CourseId),
    FOREIGN KEY (SectionNo, CourseId) 
        REFERENCES Section(SectionNo, CourseId)
);

-- MaterialLink
CREATE TABLE MaterialLink (
    LessonNo INT NOT NULL,
    SectionNo INT NOT NULL,
    CourseId INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    MaterialLink VARCHAR(100) NOT NULL,
    PRIMARY KEY (LessonNo, SectionNo, CourseId, MaterialLink),
    FOREIGN KEY (LessonNo, SectionNo, CourseId)
        REFERENCES Lesson(LessonNo, SectionNo, CourseId)
);

-- Question
CREATE TABLE Question (
    QuestionId INT IDENTITY(1,1) PRIMARY KEY,
    Content NVARCHAR(1000) NOT NULL,
    InstructorId INT NOT NULL,
    CourseId INT NOT NULL,
    FOREIGN KEY (InstructorId) REFERENCES Instructor(InstructorId),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- Option
CREATE TABLE [Option] (
    OptionId INT IDENTITY(1,1) PRIMARY KEY,
    QuestionId INT NOT NULL,
    OptionText NVARCHAR(200) NOT NULL,
    IsCorrect BIT DEFAULT 0,
    FOREIGN KEY (QuestionId) REFERENCES Question(QuestionId)
);

-- Test
CREATE TABLE Test (
    TestId INT IDENTITY(1,1),
    CourseId INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    Description NVARCHAR(1000) NOT NULL,
    TimeLimit INT NOT NULL,
    PassScore INT NOT NULL,
    Weight DECIMAL(3,2) NOT NULL,
    PRIMARY KEY (TestId, CourseId),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- TestQuestion
CREATE TABLE TestQuestion (
    TestId INT NOT NULL,
    CourseId INT NOT NULL,
    QuestionId INT NOT NULL,
    PRIMARY KEY (TestId, CourseId, QuestionId),
    FOREIGN KEY (QuestionId) REFERENCES Question(QuestionId),
    FOREIGN KEY (TestId, CourseId) REFERENCES Test(TestId, CourseId)
);

-- TakeTest
CREATE TABLE TakeTest (
    StudentId INT NOT NULL,
    TestId INT NOT NULL,
    CourseId INT NOT NULL,
    Grade DECIMAL(4,1) NOT NULL,
    PRIMARY KEY (StudentId, TestId, CourseId),
    FOREIGN KEY (StudentId) REFERENCES Student(StudentId),
    FOREIGN KEY (TestId, CourseId) REFERENCES Test(TestId, CourseId)
);

-- Quiz
CREATE TABLE Quiz (
    QuizId INT IDENTITY(1,1),
    LessonNo INT NOT NULL,
    SectionNo INT NOT NULL,
    CourseId INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    TimeLimit INT NOT NULL,
    PRIMARY KEY (QuizId, LessonNo, SectionNo, CourseId),
    FOREIGN KEY (LessonNo, SectionNo, CourseId)
        REFERENCES Lesson(LessonNo, SectionNo, CourseId)
);

-- QuizQuestion
CREATE TABLE QuizQuestion (
    QuizId INT NOT NULL,
    LessonNo INT NOT NULL,
    SectionNo INT NOT NULL,
    CourseId INT NOT NULL,
    QuestionId INT NOT NULL,
    PRIMARY KEY (QuizId, LessonNo, SectionNo, CourseId, QuestionId),
    FOREIGN KEY (QuestionId) REFERENCES Question(QuestionId),
    FOREIGN KEY (QuizId, LessonNo, SectionNo, CourseId)
        REFERENCES Quiz(QuizId, LessonNo, SectionNo, CourseId)
);

-- TakeQuiz
CREATE TABLE TakeQuiz (
    StudentId INT NOT NULL,
    QuizId INT NOT NULL,
    LessonNo INT NOT NULL,
    SectionNo INT NOT NULL,
    CourseId INT NOT NULL,
    Grade DECIMAL(4,1) NOT NULL,
    PRIMARY KEY (QuizId, LessonNo, SectionNo, CourseId, StudentId),
    FOREIGN KEY (StudentId) REFERENCES Student(StudentId),
    FOREIGN KEY (QuizId, LessonNo, SectionNo, CourseId)
        REFERENCES Quiz(QuizId, LessonNo, SectionNo, CourseId)
);

-- Enrollment
CREATE TABLE Enrollment (
    CourseId INT NOT NULL,
    StudentId INT NOT NULL,
    Rating DECIMAL(2,1),
    Comment NVARCHAR(1000),
    Date DATE NOT NULL,
    PRIMARY KEY (CourseId, StudentId),
    FOREIGN KEY (StudentId) REFERENCES Student(StudentId),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- Certificate
CREATE TABLE Certificate (
    CertificateId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    DateOfIssue DATE NOT NULL,
    StudentId INT NOT NULL,
    CourseId INT NOT NULL,
    Rank VARCHAR(10) NOT NULL,
    FOREIGN KEY (StudentId) REFERENCES Student(StudentId),
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- Forum
CREATE TABLE Forum (
    ForumId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Description NVARCHAR(1000),
    CourseId INT UNIQUE NOT NULL,
    FOREIGN KEY (CourseId) REFERENCES Course(CourseId)
);

-- Join
CREATE TABLE [Join] (
    ForumId INT NOT NULL,
    UserId INT NOT NULL,
    PRIMARY KEY (ForumId, UserId),
    FOREIGN KEY (ForumId) REFERENCES Forum(ForumId),
    FOREIGN KEY (UserId) REFERENCES [User](Id)
);

-- Post
CREATE TABLE Post (
    PostId INT IDENTITY(1,1),
    ForumId INT NOT NULL,
    UserId INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    Content NVARCHAR(2000) NOT NULL,
    CreatedAt DATETIME NOT NULL,
    PRIMARY KEY (PostId, ForumId),
    FOREIGN KEY (ForumId) REFERENCES Forum(ForumId),
    FOREIGN KEY (UserId) REFERENCES [User](Id)
);

-- Reply
CREATE TABLE Reply (
    ReplyId INT IDENTITY(1,1),
    PostId INT NOT NULL,
    ForumId INT NOT NULL,
    UserId INT NOT NULL,
    Content NVARCHAR(2000) NOT NULL,
    Time DATETIME NOT NULL,
    PRIMARY KEY (ReplyId, PostId, ForumId),
    FOREIGN KEY (UserId) REFERENCES [User](Id),
    FOREIGN KEY (PostId, ForumId) REFERENCES Post(PostId, ForumId)
);
