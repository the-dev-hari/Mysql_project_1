-- CREATE DATABASE hospital_management;

-- USE hospital_management;

-- CREATE TABLE departments(
--     department_id INT PRIMARY KEY,
--     department_name VARCHAR(100),
--     location  text
-- );

-- ALTER TABLE departments
-- MODIFY department_name VARCHAR(100) NOT NULL;


-- insertdata
-- INSERT INTO departments VALUES(1,"joint care","Vijayawada");
-- INSERT INTO departments (department_id, department_name, location)
-- VALUES

-- (2, 'Neurology', 'Vijayawada'),
-- (3, 'Orthopedics', 'Guntur'),
-- (4, 'Pediatrics', 'Vijayawada'),
-- (5, 'Dermatology', 'Hyderabad'),
-- (6, 'Oncology', 'Visakhapatnam'),
-- (7, 'Gynecology', 'Vijayawada'),
-- (8, 'Emergency Medicine', 'Guntur'),
-- (9, 'General Medicine', 'Vijayawada'),
-- (10, 'General Surgery', 'Hyderabad'),
-- (11, 'Radiology', 'Visakhapatnam'),
-- (12, 'Anesthesiology', 'Vijayawada'),
-- (13, 'Ophthalmology', 'Guntur'),
-- (14, 'ENT', 'Vijayawada'),
-- (15, 'Urology', 'Hyderabad'),
-- (16, 'Nephrology', 'Visakhapatnam'),
-- (17, 'Psychiatry', 'Vijayawada'),
-- (18, 'Pulmonology', 'Guntur'),
-- (19, 'Dentistry', 'Vijayawada'),
-- (20, 'Physiotherapy', 'Hyderabad');

-- To Retrive the data from the table
-- SELECT * FROM departments;


-- To Retrive the table structure
-- DESC departments;

-- To Retrive the data based on conditiion
-- SELECT * FROM departments WHERE location="HYDerabad";


-- TABLE 2
-- CREATE TABLE doctors(
--         doctor_id INT PRIMARY KEY,
--         department_id INT , 
--         doctor_name VARCHAR(100),
--         specialization VARCHAR(150),
--         phone INT UNIQUE,
--         experience INT,

--         FOREIGN KEY(department_id)
--         REFERENCES departments(department_id)

-- );


-- ALTER TABLE doctors
-- MODIFY phone VARCHAR(15);

--  INSERT INTO doctors VALUES(1 , 1,"shiva","surgeon",9848082233,8);


-- INSERT INTO doctors
-- (doctor_id, department_id, doctor_name, specialization, phone, experience)
-- VALUES
-- (2, 2, 'Dr. Priya Reddy', 'Clinical Neurology', 9876500002, 12),
-- (3, 3, 'Dr. Suresh Kumar', 'Joint Replacement Surgery', 9876500003, 18),
-- (4, 4, 'Dr. Anjali Rao', 'Child Healthcare', 9876500004, 10),
-- (5, 5, 'Dr. Kiran Patel', 'Skin Specialist', 9876500005, 8),
-- (6, 6, 'Dr. Meena Das', 'Medical Oncology', 9876500006, 14),
-- (7, 7, 'Dr. Kavitha Reddy', 'Obstetrics and Gynecology', 9876500007, 11),
-- (8, 8, 'Dr. Arjun Varma', 'Emergency Medicine', 9876500008, 9),
-- (9, 9, 'Dr. Naveen Kumar', 'Internal Medicine', 9876500009, 13),
-- (10, 10, 'Dr. Deepak Rao', 'General Surgery', 9876500010, 16),
-- (11, 11, 'Dr. Swathi Nair', 'Diagnostic Radiology', 9876500011, 7),
-- (12, 12, 'Dr. Mahesh Babu', 'Anesthesiology', 9876500012, 12),
-- (13, 13, 'Dr. Divya Singh', 'Ophthalmology', 9876500013, 9),
-- (14, 14, 'Dr. Ramesh Gupta', 'ENT Specialist', 9876500014, 14),
-- (15, 15, 'Dr. Pavan Kumar', 'Urology', 9876500015, 10),
-- (16, 16, 'Dr. Lakshmi Devi', 'Nephrology', 9876500016, 11),
-- (17, 17, 'Dr. Sanjay Rao', 'Psychiatry', 9876500017, 8),
-- (18, 18, 'Dr. Harish Reddy', 'Pulmonology', 9876500018, 13),
-- (19, 19, 'Dr. Sneha Sharma', 'Dental Surgery', 9876500019, 6),
-- (20, 20, 'Dr. Venkatesh Rao', 'Physiotherapy', 9876500020, 10);


-- SHOW TABLES;

-- DESC doctors;

-- SELECT * FROM doctors;


-- TABLE 3

-- CREATE TABLE patient(
--     patient_id INT PRIMARY KEY,
--     patient_name VARCHAR(100),
--     gender VARCHAR(10),
--     age INT,
--     phone INT,
--     address VARCHAR(250)
-- )


-- ALTER TABLE patient
-- MODIFY phone BIGINT;
-- INSERT INTO patient
-- (patient_id, patient_name, gender, age, phone, address)
-- VALUES
-- (1, 'Ramesh Kumar', 'Male', 45, 9876510001, 'Benz Circle, Vijayawada'),
-- (2, 'Sita Devi', 'Female', 32, 9876510002, 'Governorpet, Vijayawada'),
-- (3, 'Arjun Reddy', 'Male', 28, 9876510003, 'Guntur, Andhra Pradesh'),
-- (4, 'Priya Sharma', 'Female', 25, 9876510004, 'Moghalrajpuram, Vijayawada'),
-- (5, 'Kiran Kumar', 'Male', 56, 9876510005, 'Hyderabad, Telangana'),
-- (6, 'Lakshmi Rao', 'Female', 62, 9876510006, 'Eluru, Andhra Pradesh'),
-- (7, 'Venkatesh Babu', 'Male', 38, 9876510007, 'Patamata, Vijayawada'),
-- (8, 'Anjali Reddy', 'Female', 19, 9876510008, 'Tirupati, Andhra Pradesh'),
-- (9, 'Suresh Naidu', 'Male', 50, 9876510009, 'Machilipatnam, Andhra Pradesh'),
-- (10, 'Divya Singh', 'Female', 35, 9876510010, 'Visakhapatnam, Andhra Pradesh'),
-- (11, 'Mahesh Kumar', 'Male', 42, 9876510011, 'Bhimavaram, Andhra Pradesh'),
-- (12, 'Kavitha Devi', 'Female', 29, 9876510012, 'Nellore, Andhra Pradesh'),
-- (13, 'Naveen Rao', 'Male', 31, 9876510013, 'Poranki, Vijayawada'),
-- (14, 'Swathi Reddy', 'Female', 24, 9876510014, 'Guntur, Andhra Pradesh'),
-- (15, 'Prakash Sharma', 'Male', 67, 9876510015, 'Rajahmundry, Andhra Pradesh'),
-- (16, 'Meena Kumari', 'Female', 53, 9876510016, 'Kankipadu, Vijayawada'),
-- (17, 'Harish Varma', 'Male', 40, 9876510017, 'Ongole, Andhra Pradesh'),
-- (18, 'Sneha Patel', 'Female', 27, 9876510018, 'Hyderabad, Telangana'),
-- (19, 'Ravi Teja', 'Male', 36, 9876510019, 'Gunadala, Vijayawada'),
-- (20, 'Pavani Devi', 'Female', 48, 9876510020, 'Kakinada, Andhra Pradesh');


-- SELECT * FROM patient;


-- DESC patient;


-- TABLE 4
-- CREATE TABLE staff(
--     staff_id INT PRIMARY KEY,
--     department_id INT,
--     staff_name VARCHAR(100),
--     designation VARCHAR(150),
--     phone INT ,


--     FOREIGN KEY(department_id)
--     REFERENCES departments(department_id)
-- )


-- ALTER TABLE staff
-- MODIFY phone BIGINT;


-- INSERT INTO staff
-- (staff_id, department_id, staff_name, designation, phone)
-- VALUES
-- (1, 1, 'Ravi Kumar', 'Senior Nurse', 9876520001),
-- (2, 2, 'Suresh Rao', 'Lab Technician', 9876520002),
-- (3, 3, 'Anil Kumar', 'Ward Assistant', 9876520003),
-- (4, 4, 'Priya Devi', 'Pediatric Nurse', 9876520004),
-- (5, 5, 'Lakshmi Reddy', 'Receptionist', 9876520005),
-- (6, 6, 'Kiran Kumar', 'Pharmacy Assistant', 9876520006),
-- (7, 7, 'Swathi Rao', 'Staff Nurse', 9876520007),
-- (8, 8, 'Mahesh Babu', 'Emergency Technician', 9876520008),
-- (9, 9, 'Divya Sharma', 'Medical Assistant', 9876520009),
-- (10, 10, 'Naveen Reddy', 'Surgical Assistant', 9876520010),
-- (11, 11, 'Harish Kumar', 'Radiology Technician', 9876520011),
-- (12, 12, 'Meena Devi', 'Anesthesia Technician', 9876520012),
-- (13, 13, 'Pavan Rao', 'Eye Care Assistant', 9876520013),
-- (14, 14, 'Kavitha Reddy', 'ENT Assistant', 9876520014),
-- (15, 15, 'Ramesh Naidu', 'Urology Assistant', 9876520015),
-- (16, 16, 'Sneha Patel', 'Dialysis Technician', 9876520016),
-- (17, 17, 'Arjun Varma', 'Counselor', 9876520017),
-- (18, 18, 'Venkatesh Rao', 'Respiratory Therapist', 9876520018),
-- (19, 19, 'Anjali Singh', 'Dental Assistant', 9876520019),
-- (20, 20, 'Prakash Kumar', 'Hospital Administrator', 9876520020);


-- SELECT * FROM staff;
-- DESC staff;


-- TABLE - 5
-- CREATE TABLE appointments(
--     appointment_id INT PRIMARY KEY,
--     patient_id INT,
--     doctor_id INT,
--     appointment_date DATE,
--     appointment_time TIME,
--     status  BOOLEAN,

--     FOREIGN KEY(patient_id)
--     REFERENCES patient(patient_id),

--     FOREIGN KEY(doctor_id)
--     REFERENCES doctors(doctor_id)
-- )
-- ALTER TABLE appointments
-- ADD COLUMN department_id INT;


-- INSERT INTO appointments
-- (appointment_id, patient_id, doctor_id, appointment_date, appointment_time, status)
-- VALUES
-- (1, 1, 1, '2026-12-28', '09:00:00', 1),
-- (2, 2, 2, '2026-12-28', '09:30:00', 1),
-- (3, 3, 3, '2026-12-28', '10:00:00', 1),
-- (4, 4, 4, '2026-12-28', '10:30:00', 0),
-- (5, 5, 5, '2026-12-28', '11:00:00', 1),
-- (6, 6, 6, '2026-12-29', '09:00:00', 1),
-- (7, 7, 7, '2026-12-29', '09:30:00', 1),
-- (8, 8, 8, '2026-12-29', '10:00:00', 0),
-- (9, 9, 9, '2026-12-29', '10:30:00', 1),
-- (10, 10, 10, '2026-12-29', '11:00:00', 1),
-- (11, 11, 11, '2026-12-30', '09:00:00', 1),
-- (12, 12, 12, '2026-12-30', '09:30:00', 0),
-- (13, 13, 13, '2026-12-30', '10:00:00', 1),
-- (14, 14, 14, '2026-12-30', '10:30:00', 1),
-- (15, 15, 15, '2026-12-30', '11:00:00', 1),
-- (16, 16, 16, '2026-12-31', '09:00:00', 0),
-- (17, 17, 17, '2026-12-31', '09:30:00', 1),
-- (18, 18, 18, '2026-12-31', '10:00:00', 1),
-- (19, 19, 19, '2026-12-31', '10:30:00', 0),
-- (20, 20, 20, '2026-12-31', '11:00:00', 1);

-- DESC appointments;

-- TABLE -6
-- CREATE TABLE bill(
--     bill_id INT PRIMARY KEY,
--     appointment_id INT,
--     amount INT,
--     payment_mode VARCHAR(100),
--     payment_status VARCHAR(150),

--     FOREIGN KEY(appointment_id)
--     REFERENCES appointments(appointment_id)


-- )

-- INSERT INTO bill
-- (bill_id, appointment_id, amount, payment_mode, payment_status)
-- VALUES
-- (1, 1, 2500, 'UPI', 'Paid'),
-- (2, 2, 1800, 'Cash', 'Paid'),
-- (3, 3, 5000, 'Credit Card', 'Pending'),
-- (4, 4, 1500, 'UPI', 'Pending'),
-- (5, 5, 3500, 'Debit Card', 'Paid'),
-- (6, 6, 4200, 'Cash', 'Paid'),
-- (7, 7, 2200, 'UPI', 'Paid'),
-- (8, 8, 3000, 'Credit Card', 'Pending'),
-- (9, 9, 1800, 'Cash', 'Paid'),
-- (10, 10, 6000, 'UPI', 'Paid'),
-- (11, 11, 2700, 'Debit Card', 'Paid'),
-- (12, 12, 4500, 'UPI', 'Pending'),
-- (13, 13, 1200, 'Cash', 'Paid'),
-- (14, 14, 3200, 'Credit Card', 'Paid'),
-- (15, 15, 5500, 'UPI', 'Paid'),
-- (16, 16, 2000, 'Cash', 'Pending'),
-- (17, 17, 3800, 'Debit Card', 'Paid'),
-- (18, 18, 2600, 'UPI', 'Paid'),
-- (19, 19, 4800, 'Credit Card', 'Pending'),
-- (20, 20, 1500, 'Cash', 'Paid');
-- DESC appointments;



-- TABLE -7
-- CREATE TABLE medicine(
--     medicine_id INT PRIMARY KEY,
--     manfacturer VARCHAR(150),
--     price INT
-- )

-- ALTER TABLE medicine
-- ADD COLUMN medicine_name VARCHAR(150);

-- DESC medicine;



-- INSERT INTO medicine
-- (medicine_id, manfacturer, price)
-- VALUES
-- (1, 'Sun Pharmaceutical', 120),
-- (2, 'Cipla Limited', 85),
-- (3, 'Dr. Reddys Laboratories', 250),
-- (4, 'Lupin Limited', 150),
-- (5, 'Zydus Lifesciences', 95),
-- (6, 'Abbott India', 180),
-- (7, 'Mankind Pharma', 75),
-- (8, 'Alkem Laboratories', 220),
-- (9, 'Torrent Pharmaceuticals', 160),
-- (10, 'Glenmark Pharmaceuticals', 110),
-- (11, 'Aurobindo Pharma', 90),
-- (12, 'Intas Pharmaceuticals', 200),
-- (13, 'Biocon Limited', 350),
-- (14, 'IPCA Laboratories', 130),
-- (15, 'Emcure Pharmaceuticals', 175),
-- (16, 'Alembic Pharmaceuticals', 105),
-- (17, 'Micro Labs', 80),
-- (18, 'Natco Pharma', 275),
-- (19, 'Pfizer Limited', 300),
-- (20, 'Johnson and Johnson', 240);


-- SELECT * FROM medicine;

-- TABLE 8
-- CREATE TABLE prescription(
--     prescription_id INT PRIMARY KEY,
--     appointment_id INT,
--     medicine_id INT,
--     dosage VARCHAR(150),
--     duration VARCHAR(100),


-- FOREIGN KEY(appointment_id)
--    REFERENCES appointments(appointment_id),

--     FOREIGN KEY(medicine_id)
--     REFERENCES medicine(medicine_id)


-- )



-- INSERT INTO prescription
-- (prescription_id, appointment_id, medicine_id, dosage, duration)
-- VALUES
-- (1, 1, 1, '1 tablet twice daily', '5 days'),
-- (2, 2, 2, '1 tablet once daily', '7 days'),
-- (3, 3, 3, '1 tablet twice daily', '10 days'),
-- (4, 4, 4, '1 tablet after meals', '5 days'),
-- (5, 5, 5, '1 tablet once daily', '3 days'),
-- (6, 6, 6, '1 tablet twice daily', '7 days'),
-- (7, 7, 7, '1 tablet three times daily', '5 days'),
-- (8, 8, 8, '1 tablet once daily', '10 days'),
-- (9, 9, 9, '1 tablet twice daily', '5 days'),
-- (10, 10, 10, '1 capsule once daily', '7 days'),
-- (11, 11, 11, '1 tablet after breakfast', '5 days'),
-- (12, 12, 12, '1 tablet twice daily', '7 days'),
-- (13, 13, 13, '1 tablet once daily', '10 days'),
-- (14, 14, 14, '1 tablet after meals', '5 days'),
-- (15, 15, 15, '1 capsule twice daily', '7 days'),
-- (16, 16, 16, '1 tablet once daily', '5 days'),
-- (17, 17, 17, '1 tablet twice daily', '3 days'),
-- (18, 18, 18, '1 tablet after dinner', '7 days'),
-- (19, 19, 19, '1 tablet once daily', '5 days'),
-- (20, 20, 20, '1 capsule twice daily', '10 days');
--  TRUNCATE TABLE prescription;
-- DROP TABLE prescription;
-- DESC  prescription;

-- SELECT * FROM prescription;

-- SHOW TABLES;


-- SELECT * FROM doctors;




-- PERFORMING QUERIES:

-- 1 . SOL
-- this is the qquery fo patients 
-- CREATE TABLE patient(
--     patient_id INT PRIMARY KEY,
--     patient_name VARCHAR(100),
--     gender VARCHAR(10),
--     age INT,
--     phone INT,
--     address VARCHAR(250)
-- )


-- this is the qquery for apponitments
-- CREATE TABLE appointments(
--     appointment_id INT PRIMARY KEY,
--     patient_id INT,
--     doctor_id INT,
--     appointment_date DATE,
--     appointment_time TIME,
--     status  BOOLEAN,

--     FOREIGN KEY(patient_id)
--     REFERENCES patient(patient_id),

--     FOREIGN KEY(doctor_id)
--     REFERENCES doctors(doctor_id)
-- )
-- SELECT patient.patient_id , patient.patient_name , patient.gender ,patient.age , patient.phone , appointments.appointment_date ,  appointments.appointment_time
-- FROM patient
-- INNER JOIN appointments
-- ON patient.patient_id = appointments.patient_id;



-- 2 SOL
-- this is the data basse query
-- CREATE TABLE doctors(
--         doctor_id INT PRIMARY KEY,
--         department_id INT , 
--         doctor_name VARCHAR(100),
--         specialization VARCHAR(150),
--         phone INT UNIQUE,
--         experience INT,

--         FOREIGN KEY(department_id)
--         REFERENCES departments(department_id)

-- );
-- CREATE TABLE departments(
--     department_id INT PRIMARY KEY,
--     department_name VARCHAR(100),
--     location  text
-- );
-- SELECT  doctors.doctor_name , doctors.specialization , doctors.experience , doctors.phone , departments.department_name
-- FROM doctors
-- INNER JOIN departments
-- ON doctors.department_id = departments.department_id;



-- 3 . Display the patient name, doctor name, department name, appointment date, appointment time and appointment status for all appointments.  
-- SELECT
--     patient.patient_name,
--     doctors.doctor_name,
--     departments.department_name,
--     appointments.appointment_date,
--     appointments.appointment_time,
--     appointments.status
-- FROM appointments

-- INNER JOIN patient
-- ON appointments.patient_id = patient.patient_id

-- INNER JOIN doctors
-- ON appointments.doctor_id = doctors.doctor_id

-- INNER JOIN departments
-- ON doctors.department_id = departments.department_id;


-- 4. Display the patient name, appointment ID, bill amount, payment mode and payment status for all patients along with their billing details.

-- SELECT
--     patient.patient_name,
--     appointments.appointment_id,
--     bill.amount,
--     bill.payment_mode,
--     bill.payment_status
-- FROM patient

-- INNER JOIN appointments
-- ON patient.patient_id = appointments.patient_id

-- INNER JOIN bill
-- ON appointments.appointment_id = bill.appointment_id;


-- 5. Display all doctors along with their department details, including departments that do not have any doctors.

-- SELECT
--     doctors.doctor_id,
--     doctors.doctor_name,
--     doctors.specialization,
--     doctors.experience,
--     departments.department_id,
--     departments.department_name,
--     departments.location
-- FROM doctors
-- RIGHT JOIN departments
-- ON doctors.department_id = departments.department_id;



-- 6. Display the patient name, doctor name, appointment date, medicine name, dosage and duration for all prescribed medicines
-- SELECT
--     patient.patient_name,
--     doctors.doctor_name,
--     appointments.appointment_date,
--     medicine.medicine_name,
--     prescription.dosage,
--     prescription.duration

-- FROM prescription

-- INNER JOIN appointments
-- ON prescription.appointment_id = appointments.appointment_id

-- INNER JOIN patient
-- ON appointments.patient_id = patient.patient_id

-- INNER JOIN doctors
-- ON appointments.doctor_id = doctors.doctor_id

-- INNER JOIN medicine
-- ON prescription.medicine_id = medicine.medicine_id;

-- 7. Display the medicine name, manufacturer, price, patient name and doctor name for all medicines prescribed to patients.

-- SELECT
--     medicine.medicine_name,
--     medicine.manfacturer,
--     medicine.price,
--     patient.patient_name,
--     doctors.doctor_name
-- FROM prescription
-- INNER JOIN medicine
--     ON prescription.medicine_id = medicine.medicine_id
-- INNER JOIN appointments
--     ON prescription.appointment_id = appointments.appointment_id
-- INNER JOIN patient
--     ON appointments.patient_id = patient.patient_id
-- INNER JOIN doctors
--     ON appointments.doctor_id = doctors.doctor_id;



-- 8. Display the department name, staff name, designation and phone number for all staff members working in each department.

-- SELECT
--     departments.department_name,
--     staff.staff_name,
--     staff.designation,
--     staff.phone
-- FROM staff
-- INNER JOIN departments
--     ON staff.department_id = departments.department_id;


-- 9. Display the patient name, doctor name, appointment date, appointment status, bill amount and payment status for all appointments.
-- SELECT
--     patient.patient_name,
--     doctors.doctor_name,
--     appointments.appointment_date,
--     appointments.status AS appointment_status,
--     bill.amount AS bill_amount,
--     bill.payment_status
-- FROM appointments
-- INNER JOIN patient
--     ON appointments.patient_id = patient.patient_id
-- INNER JOIN doctors
--     ON appointments.doctor_id = doctors.doctor_id
-- INNER JOIN bill
--     ON appointments.appointment_id = bill.appointment_id;


-- 10. Display the patient name, doctor name, department name, appointment date, medicine name, dosage, duration, bill amount and payment mode using the necessary joins across the database.

-- SELECT
--     patient.patient_name,
--     doctors.doctor_name,
--     departments.department_name,
--     appointments.appointment_date,
--     medicine.medicine_name,
--     prescription.dosage,
--     prescription.duration,
--     bill.amount AS bill_amount,
--     bill.payment_mode
-- FROM appointments

-- INNER JOIN patient
--     ON appointments.patient_id = patient.patient_id

-- INNER JOIN doctors
--     ON appointments.doctor_id = doctors.doctor_id

-- INNER JOIN departments
--     ON doctors.department_id = departments.department_id

-- INNER JOIN prescription
--     ON appointments.appointment_id = prescription.appointment_id

-- INNER JOIN medicine
--     ON prescription.medicine_id = medicine.medicine_id

-- INNER JOIN bill
--     ON appointments.appointment_id = bill.appointment_id;

-- 11. Display the details of doctors who belong to the department named 'Cardiology'.

-- SELECT
--     doctors.*
-- FROM doctors
-- INNER JOIN departments
--     ON doctors.department_id = departments.department_id
-- WHERE departments.department_name = 'Cardiology';


-- 12. Display the medicine details of medicines whose price is greater than the average price of all medicines.

-- SELECT *
-- FROM medicine
-- WHERE price > (
--     SELECT AVG(price)
--     FROM medicine
-- );

-- 13. Display the doctor details of doctors whose experience is greater than the average experience of all doctors.

-- SELECT *
-- FROM doctors
-- WHERE experience > (
--     SELECT AVG(experience)
--     FROM doctors
-- );

-- 14. Display the patient details of patients who have booked at least one appointment using the IN operator.
-- SELECT *
-- FROM patient
-- WHERE patient_id IN (
--     SELECT patient_id
--     FROM appointments
-- );


-- 15. Display the medicine details of medicines that have never been prescribed to any patient.

-- SELECT *
-- FROM medicine
-- WHERE medicine_id NOT IN (
--     SELECT medicine_id
--     FROM prescription
-- );

-- 16. Display the patient details of patients whose bill amount is greater than the average bill amount of all patients.

-- SELECT *
-- FROM patient
-- WHERE patient_id IN (
--     SELECT patient_id
--     FROM appointments
--     WHERE appointment_id IN (
--         SELECT appointment_id
--         FROM bill
--         WHERE amount > (
--             SELECT AVG(amount)
--             FROM bill
--         )
--     )
-- );



-- 17. Display the details of the doctor who has handled the maximum number of appointments using a subquery.

-- SELECT *
-- FROM doctors
-- WHERE doctor_id IN (
--     SELECT doctor_id
--     FROM appointments
--     GROUP BY doctor_id
--     HAVING COUNT(*) = (
--         SELECT MAX(appointment_count)
--         FROM (
--             SELECT COUNT(*) AS appointment_count
--             FROM appointments
--             GROUP BY doctor_id
--         ) AS doctor_appointments
--     )
-- );


-- 18. Display the department details of departments that have at least one doctor using the EXISTS operator.
-- SELECT *
-- FROM departments
-- WHERE EXISTS (
--     SELECT 1
--     FROM doctors
--     WHERE doctors.department_id = departments.department_id
-- );


-- 19. Display the patient details of patients who have been prescribed all the medicines prescribed during a particular appointment.

-- SELECT *
-- FROM patient p
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM prescription p1
--     WHERE p1.appointment_id = 1
--       AND NOT EXISTS (
--           SELECT 1
--           FROM appointments a
--           INNER JOIN prescription p2
--               ON a.appointment_id = p2.appointment_id
--           WHERE a.patient_id = p.patient_id
--             AND p2.medicine_id = p1.medicine_id
--       )
-- );



-- 20. Display the department name and department ID of the department that has the highest number of doctors.
-- SELECT
--     departments.department_id,
--     departments.department_name
-- FROM departments
-- INNER JOIN doctors
--     ON departments.department_id = doctors.department_id
-- GROUP BY
--     departments.department_id,
--     departments.department_name
-- HAVING COUNT(doctors.doctor_id) = (
--     SELECT MAX(doctor_count)
--     FROM (
--         SELECT COUNT(*) AS doctor_count
--         FROM doctors
--         GROUP BY department_id
--     ) AS department_counts
-- );


-- 21. Create a BEFORE INSERT trigger on the APPOINTMENT table to prevent booking an appointment if the selected doctor does not belong to the department associated with the appointment.

-- ALTER TABLE appointments
-- ADD COLUMN department_id INT;


-- ALTER TABLE appointments
-- ADD CONSTRAINT fk_appointment_department
-- FOREIGN KEY (department_id)
-- REFERENCES departments(department_id);
-- INSERT INTO appointments
-- (
--     appointment_id,
--     patient_id,
--     doctor_id,
--     department_id,
--     appointment_date,
--     appointment_time,
--     status
-- )
-- VALUES
-- (21, 1, 1, 1, '2026-12-28', '12:00:00', 1);


-- SHOW TRIGGERS
-- WHERE `Table` = 'appointments';

SELECT *
FROM appointments
WHERE appointment_id = 21;