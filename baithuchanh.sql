CREATE DATABASE OnlineLearningDB;
USE OnlineLearningDB;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Teacher (
    TeacherID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    TotalSessions INT CHECK (TotalSessions > 0),
    TeacherID INT,
    FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID)
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE (StudentID, CourseID)
);

CREATE TABLE Score (
    ScoreID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    MidtermScore DECIMAL(3,1) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(3,1) CHECK (FinalScore BETWEEN 0 AND 10),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE (StudentID, CourseID)
);

INSERT INTO Student
VALUES
(1, 'Nguyen Van A', '2003-05-10', 'a@gmail.com'),
(2, 'Tran Thi B', '2002-08-15', 'b@gmail.com'),
(3, 'Le Van C', '2003-01-20', 'c@gmail.com'),
(4, 'Pham Thi D', '2001-12-01', 'd@gmail.com'),
(5, 'Hoang Van E', '2002-03-25', 'e@gmail.com');

INSERT INTO Teacher
VALUES
(1, 'Nguyen Van Teacher1', 't1@gmail.com'),
(2, 'Tran Van Teacher2', 't2@gmail.com'),
(3, 'Le Van Teacher3', 't3@gmail.com'),
(4, 'Pham Van Teacher4', 't4@gmail.com'),
(5, 'Hoang Van Teacher5', 't5@gmail.com');

INSERT INTO Course
VALUES
(1, 'SQL Basic', 'Learn SQL', 20, 1),
(2, 'Web Development', 'HTML CSS JS', 25, 2),
(3, 'Java Programming', 'Core Java', 30, 3),
(4, 'Database Design', 'ERD', 15, 4),
(5, 'Python Programming', 'Python', 18, 5);

INSERT INTO Enrollment
VALUES
(1, 1, 1, '2025-01-10'),
(2, 1, 2, '2025-01-15'),
(3, 2, 1, '2025-02-01'),
(4, 3, 3, '2025-02-10'),
(5, 4, 4, '2025-03-01');

INSERT INTO Score
VALUES
(1, 1, 1, 8.0, 9.0),
(2, 1, 2, 7.5, 8.5),
(3, 2, 1, 6.0, 7.0),
(4, 3, 3, 9.0, 9.5),
(5, 4, 4, 5.5, 6.5);

SET SQL_SAFE_UPDATES = 0;

UPDATE Student
SET Email = 'newemail@gmail.com'
WHERE StudentID = 1;

UPDATE Course
SET Description = 'Advanced SQL'
WHERE CourseID = 1;

UPDATE Score
SET FinalScore = 9.5
WHERE ScoreID = 1;

DELETE FROM Enrollment
WHERE EnrollmentID = 5;

DELETE FROM Score
WHERE ScoreID = 5;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Score;