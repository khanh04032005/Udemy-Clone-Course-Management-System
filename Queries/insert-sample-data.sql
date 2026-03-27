USE ElearningDB;
GO

EXEC sp_msforeachtable "ALTER TABLE ? NOCHECK CONSTRAINT all";
GO

-- Insert Users (Instructors)
INSERT INTO [User] (Password, Name, Phone, Email, CreatedDate, Introduce, Role) VALUES
('pass123', N'Nguyễn Văn An', '0901234567', 'nguyenvanan@udemy.com', '2023-01-15', N'Giảng viên lập trình với 10 năm kinh nghiệm trong phát triển web và mobile', 'Instructor'),
('pass456', N'Trần Thị Bình', '0902345678', 'tranthibinh@udemy.com', '2023-02-20', N'Chuyên gia về Machine Learning và AI, từng làm việc tại các công ty công nghệ lớn', 'Instructor'),
('pass789', N'Lê Hoàng Cường', '0903456789', 'lehoangcuong@udemy.com', '2023-03-10', N'Giảng viên về Database và Cloud Computing, có kinh nghiệm tư vấn cho nhiều dự án lớn', 'Instructor'),
('pass101', N'Phạm Minh Đức', '0904567890', 'phamminhduc@udemy.com', '2023-04-05', N'Chuyên gia về DevOps và System Architecture với 8 năm kinh nghiệm', 'Instructor');

-- Insert Users (Students)
INSERT INTO [User] (Password, Name, Phone, Email, CreatedDate, Introduce, Role) VALUES
('student01', N'Hoàng Văn Em', '0905678901', 'hoangvanem@student.com', '2024-01-10', N'Sinh viên năm 3 ngành CNTT, đam mê lập trình web', 'Student'),
('student02', N'Đặng Thị Phương', '0906789012', 'dangthiphuong@student.com', '2024-01-15', N'Lập trình viên junior, muốn nâng cao kỹ năng backend', 'Student'),
('student03', N'Võ Minh Giang', '0907890123', 'vominhgiang@student.com', '2024-02-01', N'Chuyển ngành sang IT, đang học lại từ đầu', 'Student'),
('student04', N'Bùi Thị Hà', '0908901234', 'buithiha@student.com', '2024-02-10', N'Data analyst muốn học thêm về AI và ML', 'Student'),
('student05', N'Trương Văn Khánh', '0909012345', 'truongvankhanh@student.com', '2024-03-01', N'Fresh graduate, đang tìm hiểu về Cloud và DevOps', 'Student');

-- Insert Instructors (using IDs from User table)
INSERT INTO Instructor (InstructorId, Expertise, Rating) VALUES
(1, N'Web Development', 4.8),
(2, N'Machine Learning', 4.9),
(3, N'Database & Cloud', 4.7),
(4, N'DevOps', 4.6);

-- Insert Instructor Certificates
INSERT INTO InstructorCertificate (InstructorId, Certificate) VALUES
(1, 'AWS Certified Solutions Architect'),
(1, 'Google Cloud Professional'),
(2, 'TensorFlow Developer Certificate'),
(2, 'Microsoft Azure AI Engineer'),
(3, 'Oracle Database Administrator'),
(3, 'AWS Certified Database Specialty'),
(4, 'Kubernetes Administrator'),
(4, 'Docker Certified Associate');

-- Insert Students (using IDs from User table)
INSERT INTO Student (StudentId, TotalCourses, TotalCertificates) VALUES
(5, 3, 1),
(6, 5, 2),
(7, 2, 0),
(8, 4, 1),
(9, 1, 0);

-- Insert Courses
INSERT INTO Course (Title, PublishedDate, Description, InstructorId) VALUES
(N'Java Spring Boot - Từ Cơ Bản Đến Nâng Cao', '2024-01-20', N'Khóa học toàn diện về Spring Boot, bao gồm REST API, JPA, Security và microservices. Phù hợp cho người mới bắt đầu và có kinh nghiệm.', 1),
(N'Machine Learning với Python', '2024-02-15', N'Học Machine Learning từ cơ bản đến nâng cao với Python, scikit-learn và TensorFlow. Bao gồm nhiều project thực tế.', 2),
(N'SQL Server và Database Design', '2024-03-10', N'Khóa học về thiết kế database, SQL Server, stored procedures, triggers và optimization. Kèm theo nhiều bài tập thực hành.', 3),
(N'React JS - Xây Dựng Ứng Dụng Web Hiện Đại', '2024-04-05', N'Học React từ đầu, bao gồm Hooks, Redux, Router và best practices. Xây dựng các ứng dụng web thực tế.', 1),
(N'Docker và Kubernetes cho Beginners', '2024-05-01', N'Khóa học về containerization với Docker và orchestration với Kubernetes. Phù hợp cho DevOps engineers.', 4),
(N'Python Programming Fundamentals', '2024-06-15', N'Khóa học Python cơ bản cho người mới bắt đầu lập trình. Bao gồm syntax, data structures và OOP.', 2);

-- Insert Categories
INSERT INTO Category (CourseId, Category) VALUES
(1, N'Programming'),
(1, N'Backend Development'),
(1, N'Java'),
(2, N'Data Science'),
(2, N'Machine Learning'),
(2, N'Python'),
(3, N'Database'),
(3, N'SQL'),
(4, N'Frontend Development'),
(4, N'React'),
(4, N'JavaScript'),
(5, N'DevOps'),
(5, N'Cloud Computing'),
(6, N'Programming'),
(6, N'Python');

-- Insert Prerequisites
INSERT INTO Prerequisite (CourseId, RequiredCourseId) VALUES
(2, 6),  -- Machine Learning requires Python Fundamentals
(5, 1);  -- Docker & Kubernetes course benefits from Spring Boot knowledge

-- Insert Sections for Course 1 (Spring Boot)
INSERT INTO Section (SectionNo, CourseId, Title) VALUES
(1, 1, N'Giới Thiệu về Spring Boot'),
(2, 1, N'Spring Boot Core Concepts'),
(3, 1, N'Spring Data JPA'),
(4, 1, N'RESTful API Development'),
(5, 1, N'Spring Security');

-- Insert Sections for Course 2 (Machine Learning)
INSERT INTO Section (SectionNo, CourseId, Title) VALUES
(1, 2, N'Introduction to Machine Learning'),
(2, 2, N'Supervised Learning'),
(3, 2, N'Unsupervised Learning'),
(4, 2, N'Deep Learning Basics');

-- Insert Sections for Course 3 (SQL Server)
INSERT INTO Section (SectionNo, CourseId, Title) VALUES
(1, 3, N'Database Design Fundamentals'),
(2, 3, N'Advanced SQL Queries'),
(3, 3, N'Stored Procedures and Functions'),
(4, 3, N'Performance Optimization');

-- Insert Lessons for Course 1, Section 1
INSERT INTO Lesson (LessonNo, SectionNo, CourseId, Title) VALUES
(1, 1, 1, N'Spring Boot là gì?'),
(2, 1, 1, N'Cài đặt môi trường phát triển'),
(3, 1, 1, N'Tạo project Spring Boot đầu tiên');

-- Insert Lessons for Course 1, Section 2
INSERT INTO Lesson (LessonNo, SectionNo, CourseId, Title) VALUES
(1, 2, 1, N'Dependency Injection'),
(2, 2, 1, N'Spring Beans và ApplicationContext'),
(3, 2, 1, N'Configuration với @Configuration');

-- Insert Lessons for Course 2, Section 1
INSERT INTO Lesson (LessonNo, SectionNo, CourseId, Title) VALUES
(1, 1, 2, N'What is Machine Learning?'),
(2, 1, 2, N'Types of Machine Learning'),
(3, 1, 2, N'Setting up Python Environment');

-- Insert Lessons for Course 2, Section 2
INSERT INTO Lesson (LessonNo, SectionNo, CourseId, Title) VALUES
(1, 2, 2, N'Linear Regression'),
(2, 2, 2, N'Logistic Regression'),
(3, 2, 2, N'Decision Trees');

-- Insert Lessons for Course 3, Section 1
INSERT INTO Lesson (LessonNo, SectionNo, CourseId, Title) VALUES
(1, 1, 3, N'Introduction to Database Design'),
(2, 1, 3, N'Normalization'),
(3, 1, 3, N'Entity Relationship Diagrams');

-- Insert MaterialLinks with YouTube links
INSERT INTO MaterialLink (LessonNo, SectionNo, CourseId, Title, MaterialLink) VALUES
-- Course 1 Material Links
(1, 1, 1, N'Spring Boot Tutorial Video', 'https://www.youtube.com/watch?v=9SGDpanrc8U'),
(2, 1, 1, N'IDE Setup Guide', 'https://www.youtube.com/watch?v=2WXWLB94eEg'),
(3, 1, 1, N'First Spring Boot Project', 'https://www.youtube.com/watch?v=vtPkZShrvXQ'),
(1, 2, 1, N'Dependency Injection Explained', 'https://www.youtube.com/watch?v=GB8k2-Egfv0'),
(2, 2, 1, N'Spring Beans Overview', 'https://www.youtube.com/watch?v=xlWwMSu5I70'),
(3, 2, 1, N'Spring Configuration', 'https://www.youtube.com/watch?v=GXEqJa6v7jk'),

-- Course 2 Material Links
(1, 1, 2, N'Machine Learning Introduction', 'https://www.youtube.com/watch?v=aircAruvnKk'),
(2, 1, 2, N'ML Types Explained', 'https://www.youtube.com/watch?v=yN7ypxC7838'),
(3, 1, 2, N'Python Setup for ML', 'https://www.youtube.com/watch?v=rfscVS0vtbw'),
(1, 2, 2, N'Linear Regression Tutorial', 'https://www.youtube.com/watch?v=7ArmBVF2dCs'),
(2, 2, 2, N'Logistic Regression Explained', 'https://www.youtube.com/watch?v=yIYKR4sgzI8'),
(3, 2, 2, N'Decision Trees in ML', 'https://www.youtube.com/watch?v=7VeUPuFGJHk'),

-- Course 3 Material Links
(1, 1, 3, N'Database Design Basics', 'https://www.youtube.com/watch?v=ztHopE5Wnpc'),
(2, 1, 3, N'Database Normalization', 'https://www.youtube.com/watch?v=GFQaEYEc8_8'),
(3, 1, 3, N'ER Diagram Tutorial', 'https://www.youtube.com/watch?v=QpdhBUYk7Kk');

-- Insert Enrollments
INSERT INTO Enrollment (CourseId, StudentId, Rating, Comment, Date) VALUES
(1, 5, 4.5, N'Khóa học rất hay và chi tiết, giảng viên nhiệt tình', '2024-01-25'),
(1, 6, 5.0, N'Xuất sắc! Đây là khóa học Spring Boot tốt nhất tôi từng học', '2024-02-01'),
(2, 6, 4.8, N'Nội dung phong phú, nhiều bài tập thực hành', '2024-03-01'),
(2, 8, 4.7, N'Khóa học Machine Learning rất dễ hiểu cho người mới', '2024-03-15'),
(3, 5, 4.6, N'Học được nhiều về database design và SQL', '2024-04-01'),
(4, 6, 5.0, N'React được giảng dạy rất rõ ràng và dễ hiểu', '2024-05-01'),
(6, 7, 4.5, N'Khóa Python cho beginners rất phù hợp với tôi', '2024-06-20'),
(5, 9, 4.3, N'Docker và K8s được giải thích khá tốt', '2024-05-10');

-- Insert Forums
INSERT INTO Forum (Name, Description, CourseId) VALUES
(N'Spring Boot Discussion', N'Diễn đàn thảo luận về Spring Boot', 1),
(N'Machine Learning Community', N'Cộng đồng học Machine Learning', 2),
(N'SQL Server Q&A', N'Hỏi đáp về SQL Server', 3),
(N'React Developers', N'Diễn đàn cho React developers', 4),
(N'DevOps Discussion', N'Thảo luận về DevOps và Cloud', 5),
(N'Python Beginners', N'Diễn đàn cho người học Python', 6);

-- Insert Join (Users joining Forums)
INSERT INTO [Join] (ForumId, UserId) VALUES
(1, 1), (1, 5), (1, 6),
(2, 2), (2, 6), (2, 8),
(3, 3), (3, 5),
(4, 1), (4, 6),
(5, 4), (5, 9),
(6, 2), (6, 7);

PRINT 'Sample data inserted successfully!';
PRINT 'Summary:';
PRINT '- 4 Instructors';
PRINT '- 5 Students';
PRINT '- 6 Courses with Sections and Lessons';
PRINT '- Material Links with YouTube videos';
PRINT '- Enrollments and Forums';
GO

EXEC sp_msforeachtable "ALTER TABLE ? WITH CHECK CHECK CONSTRAINT all";
GO