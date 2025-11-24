
CREATE DATABASE hospital_db;
USE hospital_db;




-- Department master data
CREATE TABLE department(
  department_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  PHONE VARCHAR(20),
  location VARCHAR(100)
) ENGINE=InnoDB;

-- Staff (all roles: doctors, nurses, support, execs)
CREATE TABLE staff (
  staff_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  job_title VARCHAR(100) NOT NULL,
  role VARCHAR(50) NOT NULL, -- Doctor, Nurse, Admin, Technician, CEO, etc.
  department_id INT,
  hire_date DATE NOT NULL,
  phone VARCHAR(20),
  email VARCHAR(100),
  CONSTRAINT fk_staff_department FOREIGN KEY (department_id) REFERENCES department(department_id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Patients
CREATE TABLE patient (
  patient_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  dob DATE NOT NULL,
  phone VARCHAR(20),
  email VARCHAR(100),
  address_line VARCHAR(150),
  city VARCHAR(100),
  postcode VARCHAR(20),
  current_department_id INT,
  CONSTRAINT fk_patient_department FOREIGN KEY (current_department_id) REFERENCES department(department_id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Conditions catalog
CREATE TABLE condition_catalog (
  condition_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description VARCHAR(255)
) ENGINE=InnoDB;

-- Patient medical history 
CREATE TABLE patient_condition (
  pc_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  condition_id INT NOT NULL,
  diagnosis_date DATE,
  notes VARCHAR(255),
  CONSTRAINT fk_pc_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_pc_condition FOREIGN KEY (condition_id) REFERENCES condition_catalog(condition_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Treatments/catalog; linked to department
CREATE TABLE treatment (
  treatment_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description VARCHAR(255),
  department_id INT,
  CONSTRAINT fk_treatment_department FOREIGN KEY (department_id) REFERENCES department(department_id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Appointments 
CREATE TABLE appointment (
  appointment_id INT PRIMARY KEY,
  patient_id INT NOT NULL,
  staff_id INT NOT NULL, -- typically a doctor
  treatment_id INT,
  appt_date DATE NOT NULL,
  appt_time TIME NOT NULL,
  status VARCHAR(30) DEFAULT 'Scheduled',
  CONSTRAINT fk_appt_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_appt_staff FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_appt_treatment FOREIGN KEY (treatment_id) REFERENCES treatment(treatment_id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Staff leave records to total days off
CREATE TABLE staff_leave (
  leave_id INT PRIMARY KEY,
  staff_id INT NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  num_days INT NOT NULL,
  reason VARCHAR(100),
  CONSTRAINT fk_leave_staff FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Departments (10)
INSERT INTO department (department_id, name, phone, location) VALUES
(1,'Cardiology','01-1111111','Building A, L1'),
(2,'Orthopedics','01-2222222','Building B, L2'),
(3,'Pediatrics','01-3333333','Building C, L1'),
(4,'Neurology','01-4444444','Building A, L2'),
(5,'Dermatology','01-5555555','Building C, L2'),
(6,'Oncology','01-6666666','Building D, L3'),
(7,'Radiology','01-7777777','Building E, L1'),
(8,'Emergency','01-8888888','ER, G'),
(9,'General Surgery','01-9999999','Building B, L3'),
(10,'Orthopedic Surgery Department','01-1234567','Building B, L4');

-- Staff (10; includes CEO + named Dr. Kavin Smith)
INSERT INTO staff (staff_id, first_name, last_name, job_title, role, department_id, hire_date, phone, email) VALUES
(1001,'Kavin','Smith','Consultant Cardiologist','Doctor',1,'2017-04-12','085-1001001','k.smith@hospital.ie'),
(1002,'Aoife','Murphy','Senior Nurse','Nurse',1,'2019-09-01','085-1001002','a.murphy@hospital.ie'),
(1003,'Liam','O''Brien','Orthopedic Surgeon','Doctor',2,'2018-02-20','085-1001003','l.obrien@hospital.ie'),
(1004,'Sophie','Walsh','Pediatrician','Doctor',3,'2020-06-15','085-1001004','s.walsh@hospital.ie'),
(1005,'Noah','Byrne','Radiographer','Technician',7,'2021-11-05','085-1001005','n.byrne@hospital.ie'),
(1006,'Emily','Doyle','Dermatologist','Doctor',5,'2016-01-19','085-1001006','e.doyle@hospital.ie'),
(1007,'James','Kelly','Neurologist','Doctor',4,'2015-07-23','085-1001007','j.kelly@hospital.ie'),
(1008,'Grace','Wilson','Chief Executive Officer','CEO',NULL,'2014-03-03','085-1001008','ceo@hospital.ie'),
(1009,'Daniel','O''Sullivan','Oncology Nurse','Nurse',6,'2022-04-18','085-1001009','d.osullivan@hospital.ie'),
(1010,'Mia','McCarthy','Ward Clerk','Admin',8,'2018-12-10','085-1001010','m.mccarthy@hospital.ie');

-- Patients (10)
INSERT INTO patient (patient_id, first_name, last_name, dob, phone, email, address_line, city, postcode, current_department_id) VALUES
(5612,'John','Bob','1985-05-20','086-56125612','john.bob@mail.ie','12 Oak Road','Dublin','D01 AB2',1),
(3456,'Ava','Nolan','1992-11-10','086-34563456','ava.nolan@mail.ie','45 Elm Street','Dublin','D02 CD3',2),
(2001,'Finn','Ryan','1978-03-14','086-20012001','finn.ryan@mail.ie','9 Pine Road','Cork','T12 XY1',3),
(2002,'Olivia','Moore','2012-08-02','086-20022002','olivia.moore@mail.ie','88 Cedar Avenue','Galway','H91 ZZ9',3),
(2003,'Sean','Walsh','1969-01-30','086-20032003','sean.walsh@mail.ie','101 Maple Road','Limerick','V94 YY7',4),
(2004,'Ella','Murray','1999-07-22','086-20042004','ella.murray@mail.ie','7 Birch Road','Dublin','D03 EF4',5),
(2005,'Jack','O''Neill','1988-12-05','086-20052005','jack.oneill@mail.ie','22 Willow Street','Waterford','X91 GH5',6),
(2006,'Saoirse','O''Connor','1975-09-18','086-20062006','s.oconnor@mail.ie','3 Beach Road','Dublin','D04 IJ6',2),
(2007,'Harry','Kavanagh','2015-04-09','086-20072007','h.kavanagh@mail.ie','5 Rowan Road','Dublin','D05 KL7',3),
(2008,'Chloe','Fitzgerald','1990-02-28','086-20082008','c.fitzgerald@mail.ie','66 River Road','Dublin','D06 MN8',1);

-- Condition catalog (10)
INSERT INTO condition_catalog (condition_id, name, description) VALUES
(1,'Diabetes','Chronic condition affecting how the body processes blood sugar'),
(2,'Hypertension','High blood pressure'),
(3,'Asthma','Airway inflammation leading to breathing difficulty'),
(4,'Coronary Artery Disease','Narrowing of heart arteries'),
(5,'Eczema','Inflammatory skin condition'),
(6,'Migraine','Recurrent headaches'),
(7,'Fracture','Broken bone'),
(8,'Cancer','Uncontrolled cell growth'),
(9,'Anxiety','Anxiety disorder'),
(10,'Arthritis','Joint inflammation');

-- Patient conditions (>=10)
INSERT INTO patient_condition (patient_id, condition_id, diagnosis_date, notes) VALUES
(5612,2,'2021-04-01','On medication'),
(3456,7,'2023-01-15','Left tibia'),
(2001,1,'2016-05-10','Type 2'),
(2002,3,'2020-09-20','Uses inhaler'),
(2003,6,'2018-02-02','Triggers: stress'),
(2004,5,'2022-03-03','Topical treatment'),
(2005,8,'2024-01-11','Chemotherapy cycle'),
(2006,10,'2019-11-07','Knees'),
(2007,3,'2019-05-05','Mild'),
(2008,4,'2025-02-14','Referred to cardiology');

-- Treatments (10)
INSERT INTO treatment (treatment_id, name, description, department_id) VALUES
(501,'Heart Surgery','Surgical procedures for cardiac issues',9),
(502,'ECG','Electrocardiogram test',1),
(503,'Fracture Fixation','Surgical repair of bone',2),
(504,'Skin Biopsy','Diagnostic skin sample',5),
(505,'Chemotherapy','Cancer drug therapy',6),
(506,'MRI Scan','Magnetic resonance imaging',7),
(507,'Pediatric Checkup','Routine child exam',3),
(508,'Neurological Assessment','Neuro exam',4),
(509,'Emergency Triage','Initial ER assessment',8),
(510,'Orthopedic Surgery','Advanced musculoskeletal surgery',10);

-- Appointments (10)
INSERT INTO appointment (appointment_id, patient_id, staff_id, treatment_id, appt_date, appt_time, status) VALUES
(9001,5612,1001,502,'2025-10-10','09:30:00','Completed'),
(9002,3456,1003,503,'2025-10-12','11:00:00','Completed'),
(9003,2001,1001,501,'2025-10-20','14:15:00','Scheduled'),
(9004,2002,1004,507,'2025-11-05','10:00:00','Scheduled'),
(9005,2003,1007,508,'2025-10-25','15:00:00','Completed'),
(9006,2004,1006,504,'2025-11-02','13:00:00','Scheduled'),
(9007,2005,1009,505,'2025-10-18','09:00:00','Completed'),
(9008,2006,1003,510,'2025-11-08','16:00:00','Scheduled'),
(9009,2007,1004,507,'2025-11-12','09:45:00','Scheduled'),
(9010,2008,1001,502,'2025-11-04','08:30:00','Scheduled');

-- Staff leave (10)
INSERT INTO staff_leave (leave_id, staff_id, start_date, end_date, num_days, reason) VALUES
(1,1001,'2025-01-02','2025-01-06',3,'Annual'),
(2,1002,'2025-02-10','2025-02-12',2,'Sick'),
(3,1003,'2025-03-15','2025-03-20',4,'Annual'),
(4,1004,'2025-04-01','2025-04-03',2,'Conference'),
(5,1005,'2025-05-22','2025-05-25',3,'Annual'),
(6,1006,'2025-06-10','2025-06-14',4,'Annual'),
(7,1007,'2025-07-05','2025-07-07',2,'Family'),
(8,1008,'2025-08-01','2025-08-10',7,'Annual'),
(9,1009,'2025-09-12','2025-09-16',3,'Annual'),
(10,1010,'2025-10-02','2025-10-04',2,'Sick');


-- 1) Show details of all medical departments of hospital.
-- Q1
SELECT * FROM department;

-- 2) Find the contact details of patient “John Bob” whose patient ID is 5612.
-- Q2
SELECT first_name, last_name, phone, email, address_line, city, postcode
FROM patient
WHERE patient_id = 5612 AND first_name='John' AND last_name='Bob';

-- 3) Update the patient ID number 3456 contact details.
-- Q3
UPDATE patient
SET phone='086-9999999', email='ava.nolan+new@mail.ie', address_line='99 New Road', city='Dublin', postcode='D07 NEW'
WHERE patient_id = 3456;

-- 4) Schedule a new medical appointment.
-- Q4
INSERT INTO appointment (appointment_id, patient_id, staff_id, treatment_id, appt_date, appt_time, status)
VALUES (9011, 5612, 1001, 501, '2025-11-20', '10:45:00', 'Scheduled');

-- 5) Find details of all patients who have Diabetes.
-- Q5
SELECT DISTINCT p.patient_id, p.first_name, p.last_name, p.phone, p.email
FROM patient p
JOIN patient_condition pc ON pc.patient_id = p.patient_id
JOIN condition_catalog c ON c.condition_id = pc.condition_id
WHERE c.name = 'Diabetes';

-- 6) Display the first name and surname of all patients who are under the care of Dr. Kavin Smith.
-- Q6
SELECT DISTINCT p.first_name, p.last_name
FROM patient p
JOIN appointment a ON a.patient_id = p.patient_id
JOIN staff s ON s.staff_id = a.staff_id
WHERE s.first_name='Kavin' AND s.last_name='Smith';

-- 7) Change all patients in Orthopedics department to Orthopedic Surgery Department.
-- Q7
UPDATE patient
SET current_department_id = (SELECT department_id FROM department WHERE name='Orthopedic Surgery Department')
WHERE current_department_id = (SELECT department_id FROM department WHERE name='Orthopedics');

-- 8) Display the first name, surname, and hire date of all doctors sorted in descending order by hire date.
-- Q8
SELECT first_name, last_name, hire_date
FROM staff
WHERE role='Doctor'
ORDER BY hire_date DESC;

-- 9) Count how many patients are undergoing 'heart Surgery' treatment.
-- Q9
SELECT COUNT(*) AS heart_surgery_patients
FROM appointment a
JOIN treatment t ON t.treatment_id = a.treatment_id
WHERE LOWER(t.name) = LOWER('heart Surgery');

-- 10) Add one new record to each table.
-- Q10 (department)
INSERT INTO department (department_id, name, phone, location) VALUES (11,'Endocrinology','01-2468101','Building A, L3');
-- Q10 (staff)
INSERT INTO staff (staff_id, first_name, last_name, job_title, role, department_id, hire_date, phone, email)
VALUES (1011,'Patrick','Dunne','Endocrinologist','Doctor',11,'2023-09-01','085-1001011','p.dunne@hospital.ie');
-- Q10 (patient)
INSERT INTO patient (patient_id, first_name, last_name, dob, phone, email, address_line, city, postcode, current_department_id)
VALUES (2009,'Zoe','Redmond','1994-03-02','086-20092009','z.redmond@mail.ie','12 Seaview Road','Dublin','D08 OP9',11);
-- Q10 (condition_catalog)
INSERT INTO condition_catalog (condition_id, name, description) VALUES (11,'Thyroid Disorder','Issues with thyroid function');
-- Q10 (patient_condition)
INSERT INTO patient_condition (patient_id, condition_id, diagnosis_date, notes)
VALUES (2009,11,'2025-10-01','Monitoring TSH');
-- Q10 (treatment)
INSERT INTO treatment (treatment_id, name, description, department_id)
VALUES (511,'Thyroid Function Test','Blood test for thyroid hormones',11);
-- Q10 (appointment)
INSERT INTO appointment (appointment_id, patient_id, staff_id, treatment_id, appt_date, appt_time, status)
VALUES (9012,2009,1011,511,'2025-11-21','12:00:00','Scheduled');
-- Q10 (staff_leave)
INSERT INTO staff_leave (leave_id, staff_id, start_date, end_date, num_days, reason)
VALUES (11,1011,'2025-11-25','2025-11-27',2,'Conference');

-- 11) Delete one record from all tables.
-- Q11 
DELETE FROM appointment WHERE appointment_id = 9012;
DELETE FROM patient_condition WHERE patient_id = 2009 AND condition_id = 11;
DELETE FROM staff_leave WHERE leave_id = 11;
DELETE FROM treatment WHERE treatment_id = 511;
DELETE FROM patient WHERE patient_id = 2009;
DELETE FROM staff WHERE staff_id = 1011;
DELETE FROM condition_catalog WHERE condition_id = 11;
DELETE FROM department WHERE department_id = 11;

-- 12) Find the total number of days off for all staff, order this by least days off.
-- Q12
SELECT s.staff_id, s.first_name, s.last_name, COALESCE(SUM(sl.num_days),0) AS total_days_off
FROM staff s
LEFT JOIN staff_leave sl ON sl.staff_id = s.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY total_days_off ASC, s.last_name, s.first_name;

-- 13) Change the role of all staff who have a job title 'Office worker' to 'Administrator'.
-- Q13
UPDATE staff
SET role = 'Administrator'
WHERE job_title = 'Office worker';


-- 14) Set the Orthopedics department phone number to be 01-7654321.
-- Q14
UPDATE department SET phone='01-7654321' WHERE name='Orthopedics';

-- 15) Set the chief executive officer of the hospital to be called Michael Dean.
-- Q15
UPDATE staff
SET first_name='Michael', last_name='Dean'
WHERE job_title='Chief Executive Officer';

-- 16) Show all staff members who have been working there for longer than 3 years.
-- Q16
SELECT staff_id, first_name, last_name, hire_date
FROM staff
WHERE TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) > 3;

-- 17) Show the detail of all patient names, medical history, appointment dates, times, and treatment.
-- Q17
SELECT distinct
p.first_name,
p.last_name,
c.name AS condition_name,
pc.diagnosis_date
FROM patient p
LEFT JOIN patient_condition pc ON pc.patient_id = p.patient_id
LEFT JOIN condition_catalog c ON c.condition_id = pc.condition_id
ORDER BY p.last_name, p.first_name;

-- 18) Identify how many patients have the word road in their address.
-- Q18
SELECT COUNT(*) AS patients_with_road
FROM patient
WHERE LOWER(address_line) LIKE '%road%';

-- 19) Create a view that draws from three tables at once.
-- Q19
CREATE OR REPLACE VIEW v_patient_appointments AS
SELECT a.appointment_id, a.appt_date, a.appt_time, a.status,
       p.patient_id, CONCAT(p.first_name,' ',p.last_name) AS patient_name,
       s.staff_id, CONCAT(s.first_name,' ',s.last_name) AS clinician_name
FROM appointment a
JOIN patient p ON p.patient_id = a.patient_id
JOIN staff s ON s.staff_id = a.staff_id;

-- 20) Drop all information contained in the appointments relation.
-- Q20
TRUNCATE TABLE appointment;

