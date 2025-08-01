-- -----------------------------------------------------
-- File: clinic_booking_system.sql
-- Description: MySQL schema for a Clinic Booking System
-- Author: Zemcheal Algabrhan Gebretsadik
-- -----------------------------------------------------

-- Create Database
CREATE DATABASE IF NOT EXISTS clinic_db;
USE clinic_db;

-- -----------------------------------------------------
-- Table: patients
-- Description: Stores information about registered patients
-- -----------------------------------------------------
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other'),
    phone VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- -----------------------------------------------------
-- Table: doctors
-- Description: Stores information about doctors
-- -----------------------------------------------------
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- -----------------------------------------------------
-- Table: departments
-- Description: Each doctor belongs to a department (1-M relationship)
-- -----------------------------------------------------
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

-- -----------------------------------------------------
-- Table: doctor_department
-- Description: Associates doctors with departments (M-M relationship)
-- -----------------------------------------------------
CREATE TABLE doctor_department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- -----------------------------------------------------
-- Table: appointments
-- Description: Booking appointments between doctors and patients (1-M)
-- -----------------------------------------------------
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason VARCHAR(255),
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- -----------------------------------------------------
-- Table: prescriptions
-- Description: Doctors provide prescriptions during appointments (1-1)
-- -----------------------------------------------------
CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL,
    medication TEXT NOT NULL,
    notes TEXT,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
