CREATE TABLE Students (
  StudentsID int primary key auto_increment,
  Name varchar(5),
  Gender char(1),
  Age INT,
  Grade varchar(2),
  MathScore INT,
  ScienceScore INT,
  EnglishScore Int
  );
  
 INSERT INTO Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
 Values ('ROHIT', 'M', 23, 'A', 80, 85, 79),
		('KUNAL', 'M', 22, 'B', 87, 71, 65),
        ('MAMATA', 'F', 21,'A+', 86, 95, 91),
        ('JAYKANT', 'M', 19,'B', 85, 65, 84),
        ('POONAM', 'F', 20, 'O', 96, 95, 98),
        ('MOKSH', 'M', 16, 'B+', 85, 95, 90),
        ('HICHITA', 'F', 22, 'A+', 82, 85, 96),
        ('DARSHAN', 'M', 24, 'C', 52, 62, 48),
        ('MOHIT', 'M', 23, 'F', 36, 29, 28),
		('JAYESH', 'M', 24, 'C', 84, 79, 68);
        
SELECT *
FROM students;

SELECT MathScore,
	ScienceScore,
    EnglishScore,
	AVG(MathScore) AS avg_math,
    AVG(ScienceScore) AS avg_sci,
    Avg(EnglishScore) As avg_eng
FROM students
group BY MathScore,
	ScienceScore,
    EnglishScore;
    
select StudentsID,
	Name,
	MathScore,
	ScienceScore,
    EnglishScore,
        sum(MathScore+ScienceScore+EnglishScore) As total_Score
from students
group by    StudentsID,
	Name,
	MathScore,
	ScienceScore,
    EnglishScore
ORDER BY total_score desc;

select grade, count(*) As total_students
from students
group by grade;

select Gender, 
	avg(MathScore+ScienceScore+EnglishScore) As avg_total_score
from students
group by gender;

select StudentsID,
Name,
MathScore
from students
Where MathScore > 80;

UPDATE Students
SET grade = 'A'
where StudentsID = 8;

select *
from students;



    


        
        
