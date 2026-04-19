CREATE DATABASE Student_data;
USE Student_data;

CREATE TABLE Instructor (
    InstructorID VARCHAR(20) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- 3. Tạo bảng Khóa học (Course)
CREATE TABLE Course (
    CourseID VARCHAR(20) PRIMARY KEY,
    CourseName NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX),
    TotalLessons INT DEFAULT 0,
    InstructorID VARCHAR(20),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- 4. Tạo bảng Sinh viên (Student)
CREATE TABLE Student (
    StudentID VARCHAR(20) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- 5. Tạo bảng Đăng ký học 
CREATE TABLE Enrollment (
    StudentID VARCHAR(20),
    CourseID VARCHAR(20),
    EnrollmentDate DATE DEFAULT GETDATE(),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);
CREATE TABLE Result (
    StudentID VARCHAR(20),
    CourseID VARCHAR(20),
    MidtermScore DECIMAL(4, 2) CHECK (MidtermScore >= 0 AND MidtermScore <= 10),
    FinalScore DECIMAL(4, 2) CHECK (FinalScore >= 0 AND FinalScore <= 10),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);
INSERT INTO Instructor (InstructorID, FullName, Email) VALUES
('GV01', 'Nguyễn Văn A', 'nva@gmail.com'),
('GV02', 'Trần Thị B', 'ttb@gmail.com'),
('GV03', 'Lê Văn C', 'lvc@gmail.com'),
('GV04', 'Phạm Thị D', 'ptd@gmail.com'),
('GV05', 'Hoàng Văn E', 'hve@gmail.com');

INSERT INTO Course (CourseID, CourseName, Description, TotalLessons, InstructorID) VALUES
('C01', 'Lập trình C', 'Cơ bản về C', 20, 'GV01'),
('C02', 'Lập trình Java', 'Hướng đối tượng', 25, 'GV02'),
('C03', 'Cơ sở dữ liệu', 'SQL Server', 30, 'GV03'),
('C04', 'Lập trình Web', 'HTML CSS JS', 28, 'GV04'),
('C05', 'Python cơ bản', 'Nhập môn Python', 22, 'GV05');

INSERT INTO Student (StudentID, FullName, DateOfBirth, Email) VALUES
('SV01', 'Nguyễn Minh A', '2003-05-10', 'sva@gmail.com'),
('SV02', 'Trần Minh B', '2002-08-15', 'svb@gmail.com'),
('SV03', 'Lê Minh C', '2003-11-20', 'svc@gmail.com'),
('SV04', 'Phạm Minh D', '2001-03-25', 'svd@gmail.com'),
('SV05', 'Hoàng Minh E', '2002-12-30', 'sve@gmail.com');

INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate) VALUES
('SV01', 'C01', GETDATE()),
('SV01', 'C02', GETDATE()),
('SV02', 'C03', GETDATE()),
('SV03', 'C01', GETDATE()),
('SV04', 'C04', GETDATE()),
('SV05', 'C05', GETDATE());

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES
('SV01', 'C01', 7.5, 8.0),
('SV01', 'C02', 6.5, 7.0),
('SV02', 'C03', 8.0, 8.5),
('SV03', 'C01', 5.5, 6.0),
('SV04', 'C04', 9.0, 9.5),
('SV05', 'C05', 7.0, 7.5);

UPDATE Student 
SET email = 'nguyen hoang minhnew@gmail.com' 
WHERE student_id = 1;

UPDATE Course 
SET description = 'lập trình java ' 
WHERE course_id = 2;

UPDATE Result 
SET final_score = 8.0 
WHERE student_id = 2 AND course_id = 2;
