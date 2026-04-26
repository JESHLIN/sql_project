-- MediConnect Database Schema

CREATE TABLE hospitals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    hospital_name VARCHAR(100),
    city VARCHAR(50),
    total_beds INT,
    available_beds INT
);

CREATE TABLE departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100),
    hospital_id INT,
    FOREIGN KEY (hospital_id) REFERENCES hospitals(id)
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    role VARCHAR(20),
    hospital_id INT,
    FOREIGN KEY (hospital_id) REFERENCES hospitals(id)
);

CREATE TABLE doctors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    department_id INT,
    specialization VARCHAR(100),
    availability VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE patients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    gender VARCHAR(10),
    blood_group VARCHAR(5),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE appointments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(id)
);

-- Sample Queries

-- 1. Get all hospitals
SELECT * FROM hospitals;

-- 2. Get doctors with their departments
SELECT d.id, u.name, d.specialization, dept.department_name
FROM doctors d
JOIN users u ON d.user_id = u.id
JOIN departments dept ON d.department_id = dept.id;

-- 3. Count total patients
SELECT COUNT(*) AS total_patients FROM patients;

-- 4. Get appointments with doctor & patient names
SELECT a.id, p.id AS patient_id, u.name AS doctor_name, a.appointment_date
FROM appointments a
JOIN doctors d ON a.doctor_id = d.id
JOIN users u ON d.user_id = u.id
JOIN patients p ON a.patient_id = p.id;

-- 5. Find hospitals with available beds > 100
SELECT hospital_name, available_beds
FROM hospitals
WHERE available_beds > 100;

-- 6. Group hospitals by city
SELECT city, COUNT(*) AS hospital_count
FROM hospitals
GROUP BY city;

-- 7. Subquery: Doctors working in hospitals with > 300 beds
SELECT name
FROM users
WHERE id IN (
    SELECT user_id FROM doctors
    WHERE department_id IN (
        SELECT id FROM departments
        WHERE hospital_id IN (
            SELECT id FROM hospitals WHERE total_beds > 300
        )
    )
);
