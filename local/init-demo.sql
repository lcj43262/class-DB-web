-- Local demonstration database reconstructed from the Java models and mappings.
-- These are fictional records, not the missing original hospital database.
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS hospital CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'hospital_app'@'127.0.0.1' IDENTIFIED BY 'HospitalLocal123!';
CREATE USER IF NOT EXISTS 'hospital_app'@'localhost' IDENTIFIED BY 'HospitalLocal123!';
GRANT ALL PRIVILEGES ON hospital.* TO 'hospital_app'@'127.0.0.1';
GRANT ALL PRIVILEGES ON hospital.* TO 'hospital_app'@'localhost';
USE hospital;

CREATE TABLE IF NOT EXISTS admins (
  admin_id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(64) NOT NULL UNIQUE,
  password VARCHAR(128) NOT NULL,
  name VARCHAR(64), avatar VARCHAR(255), phone VARCHAR(32), email VARCHAR(128)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS departments (
  department_id INT PRIMARY KEY AUTO_INCREMENT,
  department_name VARCHAR(128) NOT NULL UNIQUE,
  department_pid INT DEFAULT 0,
  department_level INT DEFAULT 1,
  department_description TEXT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS professional_titles (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title_name VARCHAR(64) NOT NULL UNIQUE,
  description VARCHAR(255)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS doctors (
  doctor_id INT PRIMARY KEY AUTO_INCREMENT,
  job_number VARCHAR(64) NOT NULL UNIQUE,
  password VARCHAR(128) NOT NULL,
  name VARCHAR(64), avatar VARCHAR(255), phone VARCHAR(32), email VARCHAR(128),
  introduction TEXT, registration_fee DECIMAL(10,2) DEFAULT 0,
  entry_date DATE, department_id INT, professional_title_id INT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS patients (
  patient_id INT PRIMARY KEY AUTO_INCREMENT,
  id_card_number VARCHAR(32) NOT NULL UNIQUE,
  password VARCHAR(128) NOT NULL,
  name VARCHAR(64), avatar VARCHAR(255), phone VARCHAR(32), email VARCHAR(128),
  balance DECIMAL(10,2) NOT NULL DEFAULT 0
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS doctor_schedule (
  schedule_id INT PRIMARY KEY AUTO_INCREMENT,
  doctor_id INT, date DATETIME, department_id INT,
  is_available INT DEFAULT 1, visit_count INT DEFAULT 20, remarks VARCHAR(255),
  UNIQUE KEY doctor_time (doctor_id, date)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS appointments (
  appointment_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT, doctor_id INT, appointment_date DATETIME,
  status VARCHAR(32) DEFAULT 'booked'
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS announcement (
  announcement_id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(255), content TEXT, creation_time DATETIME, creator VARCHAR(128)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS consultation (
  consultation_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT, doctor_id INT, consultation_time DATETIME,
  is_hospital_registered INT DEFAULT 0, is_hospitalized INT DEFAULT 0,
  medical_advice_case TEXT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS hospitalization (
  hospitalization_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT, room_number VARCHAR(255), cost DECIMAL(10,2),
  payment_status ENUM('paid','unpaid','partially_paid'),
  is_insured INT DEFAULT 0,
  hospitalization_status ENUM('admitted','discharged','in_progress')
) ENGINE=InnoDB;

INSERT IGNORE INTO admins VALUES
(1,'admin',MD5('Demo123!'),'演示管理员','/images/avatar1.jpg','13800000000','admin@example.test');
INSERT IGNORE INTO departments VALUES
(1,'内科',0,1,'演示内科科室'),(2,'外科',0,1,'演示外科科室'),
(3,'呼吸内科',1,2,'呼吸系统疾病门诊'),(4,'普通外科',2,2,'普通外科门诊');
INSERT IGNORE INTO professional_titles VALUES
(1,'主任医师','演示职称'),(2,'副主任医师','演示职称'),(3,'主治医师','演示职称');
INSERT IGNORE INTO doctors VALUES
(1,'10001',MD5('Demo123!'),'演示医生甲','/images/avatar1.jpg','13800000001','doctor1@example.test','呼吸内科演示医生',30.00,'2020-01-01',3,1),
(2,'10002',MD5('Demo123!'),'演示医生乙','/images/avatar2.jpg','13800000002','doctor2@example.test','普通外科演示医生',20.00,'2021-01-01',4,2);
INSERT IGNORE INTO patients VALUES
(1,'110101199001011234',MD5('Demo123!'),'演示患者','/images/avatar2.jpg','13800000003','patient@example.test',500.00);
INSERT IGNORE INTO doctor_schedule (doctor_id,date,department_id,is_available,visit_count,remarks) VALUES
(1,TIMESTAMP(CURDATE(),'09:00:00'),3,1,20,'上午门诊'),
(1,TIMESTAMP(DATE_ADD(CURDATE(),INTERVAL 1 DAY),'09:00:00'),3,1,20,'上午门诊'),
(2,TIMESTAMP(DATE_ADD(CURDATE(),INTERVAL 1 DAY),'14:00:00'),4,1,15,'下午门诊');
INSERT IGNORE INTO announcement VALUES
(1,'本地演示系统已启动','当前使用根据源码建立的演示数据库，账号和记录均为演示用途。',NOW(),'演示管理员');
INSERT IGNORE INTO appointments VALUES
(1,1,1,TIMESTAMP(DATE_ADD(CURDATE(),INTERVAL 1 DAY),'09:00:00'),'booked');
INSERT IGNORE INTO consultation VALUES
(1,1,1,TIMESTAMP(CURDATE(),'09:00:00'),1,0,'演示就诊记录：请遵医嘱，按时复诊。');
ALTER USER 'root'@'localhost' IDENTIFIED BY 'HospitalRootLocal123!';
