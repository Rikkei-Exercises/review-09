CREATE DATABASE SchoolDB;

create schema schoolManagerment;

CREATE TABLE schoolManagerment.Students (
   student_id SERIAL PRIMARY KEY,
   name VARCHAR(100) NOT NULL,
   dob DATE NOT NULL
);

CREATE TABLE schoolManagerment.Courses (
   course_id SERIAL PRIMARY KEY,
   course_name VARCHAR(100) NOT NULL,
   credits INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE Enrollments (
   enrollment_id SERIAL PRIMARY KEY,
   student_id INT NOT NULL,
   course_id INT NOT NULL,
   grade CHAR(1) NOT NULL,
   CONSTRAINT fk_enrollment_student
   FOREIGN KEY (student_id) REFERENCES schoolManagerment.Students(student_id),
   CONSTRAINT fk_enrollment_course
   FOREIGN KEY (course_id) REFERENCES schoolManagerment.Courses(course_id),
   CONSTRAINT chk_grade CHECK (grade IN ('A', 'B', 'C', 'D', 'F'))
);

