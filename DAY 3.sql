##Q1. Create a database named mern_web_db and select it for further operations.
CREATE DATABASE mern_web_db;
USE mern_web_db;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(50) NOT NULL
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
##Q2. Insert the following records into both tables using multiple-row INSERT statements.
INSERT INTO departments VALUE (1,'IT','Pune'); 
INSERT INTO departments VALUE (2,'HR','Mumbai'); 
INSERT INTO departments VALUE (3,'Finance','Nashik'); 
INSERT INTO departments VALUE (4,'Marketing','Nagpur'); 
INSERT INTO departments VALUE (5,'Sales','Kolhapur');

INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Rahul', 'Patil','rahul@example.com','9000000001','Pune','ADMIN',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Priya','Sharma', 'priya@example.com' ,'9000000002','Mumbai','STAFF',2);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Amit','Deshmukh', 'amit@example.com','9000000003','Pune','STAFF',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Sneha','Joshi','sneha@example.com','9000000004','Nashik','STAFF',3);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Rohan','Shinde','rohan@example.com','9000000005','Mumbai','ADMIN',2);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Neha','Pawar','neha@example.com', '9000000006','Pune','STAFF',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Akash','Kadam','akash@example.com','9000000007','Nagpur','STAFF',4);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Pooja','Jadhav','pooja@example.com','9000000008','Kolhapur','STAFF',5);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Aditya','More','aditya@example.com','9000000009','Pune','STAFF',1);
INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) VALUE('Sakshi','Kulkarni','sakshi@example.com','9000000010','Mumbai','ADMIN',2);

## Q3. Display all records from both the users and departments tables
select * from users;
select * from departments;

## Q4. Display only the first name, last name, email and phone number of all users.
SELECT first_name,last_name,email,phone from users;

## Q5. Display all users belonging to Pune
select*from users where city="Pune";

## Q6. Display all active STAFF members belonging to Pune.
SELECT *FROM users
WHERE role='STAFF'
AND city='Pune'
AND is_active=TRUE;

## Q7. Display all users belonging to either Mumbai or Nashik.
SELECT *FROM users WHERE city IN ('Mumbai','Nashik');

## Q8. Display all users in ascending order of their first name.
SELECT *FROM users ORDER BY first_name ASC;

## Q9. Display the five most recently added users based on their ID.
SELECT *FROM users ORDER BY id DESC LIMIT 5;

## Q10. Display the first name, last name and department name of all users along with their respective departments.
SELECT u.first_name, u.last_name, d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id;

## Q11. Display the first name, last name and email of all users working in the IT department.
SELECT u.first_name, u.last_name, u.email
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE d.department_name = 'IT';

## Q12. Display the first name, last name and department location of all users working in departments located in Mumbai.
SELECT u.first_name, u.last_name, d.location
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE d.location = 'Mumbai';

## Q13. Display the first name, last name and department name of all users having the ADMIN role along with their respective departments.
SELECT u.first_name, u.last_name, d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE u.role = 'ADMIN';

## Q14. Display the first name, last name, user city and department name of all users belonging to Pune.
SELECT u.first_name, u.last_name, u.city, d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE u.city='Pune';

## Q15. Display all users along with their department names, sorted alphabetically by department name.
SELECT u.*,d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
ORDER BY d.department_name ASC;
