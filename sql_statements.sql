CREATE DATABASE sqllabb2;
USE sqllabb2;
CREATE TABLE person (
                        person_id INT AUTO_INCREMENT,
                        first_name VARCHAR(20) NOT NULL,
                        last_name VARCHAR(20) NOT NULL,
                        dob DATE,
                        income DOUBLE,
                        PRIMARY KEY (person_id)
);
INSERT INTO person (first_name, last_name, dob, income) VALUES
                                                            ('Sara', 'Soderberg', '1990-05-12', 45000),
                                                            ('Anna','Lennartson','1980-02-01',33000),
                                                            ('Håkan', 'Håkan', '1985-10-21', 65000),
                                                            ('Sandra','Andersson','2002-08-08',23000),
                                                            ('Maja', 'Martinson', '1999-02-11', 35000);
SELECT first_name,last_name FROM person;
SELECT*FROM person;

UPDATE person
SET income=52000
WHERE first_name='Sara'AND last_name='Soderberg';
SELECT*FROM person;

UPDATE person
SET income=27000
WHERE first_name='Sandra'AND last_name='Andersson';
SELECT*FROM person;
DELETE FROM person WHERE person_id >5;
DELETE FROM person
WHERE first_name = 'Susanna';



/*  NORMALISERING – 1NF

Utgångstabell:
StudentID | Name  | PhoneNumbers
10        | Maja  | 070-1234567, 073-5556677
11        | Elias | 070-8881122
12        | Sara  | 072-9911223, 072-9911224
13        | Omar  | 076-3344556

 */

/* Kolumnen PhoneNumbers innehåller flera värden i samma cell → inte atomärt.

1NF säger:
✔ varje cell får innehålla ett värde
   Lösning:  Vi ska dela upp i två tabeller:
 1) Student(StudentID, Name)
 2) Phone(StudentID, PhoneNumber)
   Varje telefonnummer får en egen rad och en student kan ha många telefonnummer (one-to-many).

 */

CREATE TABLE student (
                         student_id INT PRIMARY KEY,
                         name VARCHAR(50) NOT NULL
);
CREATE TABLE phone (
                       phone_id INT AUTO_INCREMENT PRIMARY KEY,
                       student_id INT NOT NULL,
                       phone_number VARCHAR(20) NOT NULL,
                       FOREIGN KEY (student_id) REFERENCES student(student_id)
);

INSERT INTO student(student_id, name) VALUES
                                          (10,'Maja'),
                                          (11,'Elias'),
                                          (12,'Sara'),
                                          (13,'Omar');
INSERT INTO phone(student_id, phone_number) VALUES
                                                (10, '070-1234567'),
                                                (10, '073-5556677'),
                                                (11, '070-8881122'),
                                                (12, '072-9911223'),
                                                (12, '072-9911224'),
                                                (13, '076-3344556');

SELECT s.student_id,
       s.name,
       p.phone_number
FROM student s
         LEFT JOIN phone p
                   ON s.student_id = p.student_id;






