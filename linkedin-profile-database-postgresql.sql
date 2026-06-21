
CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    headline VARCHAR(200),
    location VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Education (
    education_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(user_id),
    institution_name VARCHAR(150),
    degree VARCHAR(100),
    field_of_study VARCHAR(100),
    start_year INT,
    end_year INT
);

CREATE TABLE Skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100)
);

CREATE TABLE UserSkills (
    user_id INT REFERENCES Users(user_id),
    skill_id INT REFERENCES Skills(skill_id),
    PRIMARY KEY(user_id, skill_id)
);

CREATE TABLE Certifications (
    certification_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(user_id),
    certification_name VARCHAR(200),
    provider VARCHAR(100),
    completion_year INT
);

CREATE TABLE Projects (
    project_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(user_id),
    project_name VARCHAR(200),
    technologies_used VARCHAR(200),
    description TEXT
);

CREATE TABLE Experience (
    experience_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(user_id),
    organization VARCHAR(150),
    role VARCHAR(100),
    start_date DATE,
    end_date DATE
);

INSERT INTO Users
(full_name, headline, location, email)
VALUES
(
'Anwesha',
'B.Tech CSE Student | Data Science | AI',
'West Bengal, India',
'anwesha@email.com'
);

SELECT * FROM Users;

UPDATE Users
SET email = 'anwesha@gmail.com'
WHERE user_id = 1;

INSERT INTO Education
(user_id, institution_name, degree, field_of_study, start_year, end_year)
VALUES
(
1,
'Your College Name',
'B.Tech',
'Computer Science and Engineering',
2024,
2028
);

SELECT *FROM Education;

INSERT INTO Skills (skill_name)
VALUES
('SQL'),
('PostgreSQL'),
('Python'),
('Machine Learning'),
('Excel'),
('Java'),
('TensorFlow'),
('HTML'),
('CSS'),
('JavaScript'),
('Git'),
('GitHub');

INSERT INTO UserSkills
VALUES
(1,1),
(1,2),
(1,3),
(1,4),
(1,5),
(1,6),
(1,7),
(1,8),
(1,9),
(1,10),
(1,11),
(1,12);

INSERT INTO Certifications
(user_id, certification_name, provider, completion_year)
VALUES
(
1,
'IBM Data Science Professional Certificate',
'IBM',
2026
),
(
1,
'Google AI Professional Certificate',
'Google',
2026
);

INSERT INTO Projects
(user_id, project_name, technologies_used, description)
VALUES
(
1,
'IPL Data Exploration',
'SQL',
'Performed exploratory data analysis using SQL queries.'
),

(
1,
'Titanic Survival Prediction',
'Python, Machine Learning',
'Built a machine learning model for survival prediction.'
),

(
1,
'Java Swing Music Player',
'Java, Swing',
'Desktop application capable of playing WAV audio files.'
),

(
1,
'Image Classification using TensorFlow',
'Python, TensorFlow',
'Implemented image classification using neural networks and one-hot encoding.'
);

INSERT INTO Experience
(user_id, organization, role, start_date, end_date)
VALUES
(
1,
'GirlScript Summer of Code',
'Open Source Contributor',
'2026-05-01',
NULL
);

--Q1) View Profile Information
SELECT * FROM Users;

--Q2) List All Skills
SELECT skill_name FROM Skills;

--Q3) Show user skills
SELECT u.full_name, s.skill_name
FROM Users u
JOIN UserSkills us
ON u.user_id = us.user_id
JOIN Skills s
ON us.skill_id = s.skill_id;

--Q4) View Certifications
SELECT certification_name, provider
FROM Certifications;

--Q5) View Projects
SELECT project_name, technologies_used
FROM Projects;

--Q6) Count total skills
SELECT COUNT(*) AS total_skills
FROM Skills;

--Q7) Find project using the stack Python
SELECT project_name
FROM Projects
WHERE technologies_used LIKE '%Python%';

--Q8) Show Eduactaion and Degree
SELECT institution_name, degree, field_of_study
FROM Education;

--Q9) Show all tables joined
SELECT
u.full_name,
u.headline,
e.degree,
e.field_of_study,
c.certification_name,
p.project_name
FROM Users u
LEFT JOIN Education e
ON u.user_id = e.user_id
LEFT JOIN Certifications c
ON u.user_id = c.user_id
LEFT JOIN Projects p
ON u.user_id = p.user_id;

