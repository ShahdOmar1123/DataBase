CREATE DATABASE CompanyDB;
USE CompanyDB;


CREATE TABLE Dept (
    Dnum INT PRIMARY KEY,
    Dname VARCHAR(50),
    MrgSSN INT,
    hiredate DATE
);

CREATE TABLE Employee (
    SSN INT PRIMARY KEY,
    BD DATE,
    Gender CHAR(1),
    First VARCHAR(50),
    Last VARCHAR(50),
    Dno INT,
    Superid INT
);

CREATE TABLE Project (
    Pnum INT PRIMARY KEY,
    Pname VARCHAR(50),
    City VARCHAR(50),
    loc VARCHAR(50),
    Dnum INT
);

CREATE TABLE Locations (
    Dnum INT,
    loc VARCHAR(50),
    PRIMARY KEY (Dnum, loc)
);

CREATE TABLE Dependent (
    SSN INT,
    Dname VARCHAR(50),
    gender CHAR(1),
    BD DATE,
    PRIMARY KEY (SSN, Dname)
);

CREATE TABLE Work (
    SSN INT,
    Pnumber INT,
    hours INT,
    PRIMARY KEY (SSN, Pnumber)
);



ALTER TABLE Employee
ADD CONSTRAINT fk_emp_dept
FOREIGN KEY (Dno) REFERENCES Dept(Dnum);

ALTER TABLE Dept
ADD CONSTRAINT fk_dept_mgr
FOREIGN KEY (MrgSSN) REFERENCES Employee(SSN);

ALTER TABLE Employee
ADD CONSTRAINT fk_emp_super
FOREIGN KEY (Superid) REFERENCES Employee(SSN);

ALTER TABLE Locations
ADD CONSTRAINT fk_loc_dept
FOREIGN KEY (Dnum) REFERENCES Dept(Dnum);

ALTER TABLE Project
ADD CONSTRAINT fk_proj_dept
FOREIGN KEY (Dnum) REFERENCES Dept(Dnum);

ALTER TABLE Dependent
ADD CONSTRAINT fk_dep_emp
FOREIGN KEY (SSN) REFERENCES Employee(SSN);

ALTER TABLE Work
ADD CONSTRAINT fk_work_emp
FOREIGN KEY (SSN) REFERENCES Employee(SSN);

ALTER TABLE Work
ADD CONSTRAINT fk_work_proj
FOREIGN KEY (Pnumber) REFERENCES Project(Pnum);

INSERT INTO Dept (Dnum, Dname, MrgSSN, hiredate) VALUES
(1, 'HR', NULL, '2020-01-01'),
(2, 'IT', NULL, '2019-05-10'),
(3, 'Finance', NULL, '2018-03-15'),
(4, 'Sales', NULL, '2021-07-20');


INSERT INTO Employee (SSN, BD, Gender, First, Last, Dno, Superid) VALUES
(101, '1995-01-01', 'F', 'Sara', 'Ali', 1, NULL),
(102, '1994-02-02', 'M', 'Ahmed', 'Hassan', 2, 101),
(103, '1993-03-03', 'F', 'Mona', 'Youssef', 2, 101),
(104, '1992-04-04', 'M', 'Omar', 'Khaled', 3, 102);



INSERT INTO Project (Pnum, Pname, City, loc, Dnum) VALUES
(10, 'Payroll', 'Cairo', 'HQ', 1),
(20, 'Website', 'Giza', 'Office', 2),
(30, 'Budget', 'Cairo', 'HQ', 3),
(40, 'Marketing', 'Alex', 'Branch', 4);


INSERT INTO Locations (Dnum, loc) VALUES
(1, 'Cairo'),
(2, 'Giza'),
(3, 'Cairo'),
(4, 'Alex');


INSERT INTO Dependent (SSN, Dname, gender, BD) VALUES
(101, 'Lina', 'F', '2018-01-01'),
(102, 'Adam', 'M', '2017-02-02'),
(103, 'Nour', 'F', '2019-03-03'),
(104, 'Yara', 'F', '2020-04-04');


INSERT INTO Work (SSN, Pnumber, hours) VALUES
(101, 10, 20),
(102, 20, 30),
(103, 30, 25),
(104, 40, 15);
ALTER TABLE Employee
ADD Salary DECIMAL(10,2);
UPDATE Employee SET Salary = 1200 WHERE SSN = 101;
UPDATE Employee SET Salary = 1500 WHERE SSN = 102;
UPDATE Employee SET Salary = 2000 WHERE SSN = 103;
UPDATE Employee SET Salary = 1800 WHERE SSN = 104;
select *from Employee;
select First,Last,Salary,Dno from Employee;
SELECT P.Pname, P.loc, D.Dname
FROM Project P
JOIN Dept D ON P.Dnum = D.Dnum;
SELECT CONCAT(First, ' ', Last) AS FullName,
       (Salary * 12 * 0.10) AS ANNUAL_COMM
FROM Employee;


SELECT SSN, CONCAT(First, ' ', Last) AS FullName
FROM Employee
WHERE Salary > 1000;


SELECT SSN, CONCAT(First, ' ', Last) AS FullName
FROM Employee
WHERE Salary * 12 > 10000;

SELECT CONCAT(First, ' ', Last) AS FullName, Salary
FROM Employee
WHERE Gender = 'F';
SELECT Dnum, Dname
FROM Dept
WHERE MrgSSN = 968574;

SELECT Dnum, Dname
FROM Dept
WHERE MrgSSN = 968574;


SELECT Pnum, Pname, loc
FROM Project
WHERE Dnum = 10;












