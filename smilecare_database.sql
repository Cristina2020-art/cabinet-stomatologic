-- ============================================================
-- SMILECARE - BAZA DE DATE MYSQL
-- Cabinet stomatologic - proiect demonstrativ
-- 10 inregistrari in fiecare tabel
-- ============================================================

DROP DATABASE IF EXISTS smilecare;
CREATE DATABASE smilecare CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE smilecare;

-- ============================================================
-- 1. PACIENTI
-- ============================================================
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(30) NOT NULL,
    birth_date DATE,
    address VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO patients (full_name,email,phone,birth_date,address) VALUES
('Maria Ionescu','maria.ionescu@email.ro','0721000001','1992-04-15','Brasov'),
('Andrei Dumitru','andrei.dumitru@email.ro','0721000002','1988-09-21','Brasov'),
('Elena Pop','elena.pop@email.ro','0721000003','1995-02-11','Brasov'),
('Radu Marinescu','radu.marinescu@email.ro','0721000004','1985-07-03','Brasov'),
('Ioana Stan','ioana.stan@email.ro','0721000005','1999-11-18','Brasov'),
('Mihai Pavel','mihai.pavel@email.ro','0721000006','1990-06-27','Brasov'),
('Ana Georgescu','ana.georgescu@email.ro','0721000007','1987-01-30','Brasov'),
('Cristian Ene','cristian.ene@email.ro','0721000008','1993-12-09','Brasov'),
('Diana Tudor','diana.tudor@email.ro','0721000009','2001-03-25','Brasov'),
('Vlad Munteanu','vlad.munteanu@email.ro','0721000010','1996-08-14','Brasov');

-- ============================================================
-- 2. MEDICI
-- ============================================================
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    experience_years INT NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(120) UNIQUE,
    active BOOLEAN DEFAULT TRUE
);

INSERT INTO doctors (full_name,specialty,experience_years,phone,email) VALUES
('Dr. Andrei Popescu','Stomatologie generala & implantologie',12,'0730000001','andrei.popescu@smilecare.ro'),
('Dr. Elena Marinescu','Ortodontie & estetica dentara',9,'0730000002','elena.marinescu@smilecare.ro'),
('Dr. Ioana Stoica','Stomatologie pediatrica',7,'0730000003','ioana.stoica@smilecare.ro'),
('Dr. Mihai Radu','Endodontie',10,'0730000004','mihai.radu@smilecare.ro'),
('Dr. Ana Dragomir','Protetica dentara',8,'0730000005','ana.dragomir@smilecare.ro'),
('Dr. Victor Neagu','Chirurgie dento-alveolara',14,'0730000006','victor.neagu@smilecare.ro'),
('Dr. Laura Matei','Parodontologie',11,'0730000007','laura.matei@smilecare.ro'),
('Dr. Paul Ionescu','Stomatologie generala',6,'0730000008','paul.ionescu@smilecare.ro'),
('Dr. Cristina Dobre','Estetica dentara',8,'0730000009','cristina.dobre@smilecare.ro'),
('Dr. Stefan Pavel','Implantologie',13,'0730000010','stefan.pavel@smilecare.ro');

-- ============================================================
-- 3. SERVICII
-- ============================================================
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    duration_minutes INT NOT NULL,
    active BOOLEAN DEFAULT TRUE
);

INSERT INTO services (service_name,description,price,duration_minutes) VALUES
('Consultatie','Evaluare initiala si plan de tratament',150.00,30),
('Igienizare','Detartraj, airflow si periaj profesional',250.00,60),
('Albire dentara','Albire profesionala in cabinet',900.00,90),
('Obturatie','Tratament carie si obturatie',350.00,60),
('Coroana ceramica','Coroana dentara integral ceramica',1800.00,90),
('Implant dentar','Inserare implant dentar',3200.00,90),
('Endodontie','Tratament de canal radicular',700.00,90),
('Ortodontie','Consultatie si plan ortodontic',300.00,45),
('Stomatologie copii','Consultatie si tratamente pentru copii',180.00,40),
('Extractie dentara','Extractie dentara simpla',300.00,45);

-- ============================================================
-- 4. PROGRAMARI
-- ============================================================
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    service_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status ENUM('programata','confirmata','finalizata','anulata') DEFAULT 'programata',
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

INSERT INTO appointments
(patient_id,doctor_id,service_id,appointment_date,status,message) VALUES
(1,1,1,'2026-09-01 09:00:00','confirmata','Consultatie initiala'),
(2,2,8,'2026-09-01 10:00:00','programata','Evaluare ortodontica'),
(3,3,9,'2026-09-02 09:30:00','confirmata','Control copil'),
(4,4,7,'2026-09-02 11:00:00','programata','Durere la un molar'),
(5,5,5,'2026-09-03 12:00:00','programata','Evaluare pentru coroana'),
(6,6,10,'2026-09-03 14:00:00','confirmata','Extractie dentara'),
(7,7,2,'2026-09-04 09:00:00','finalizata','Igienizare completa'),
(8,8,4,'2026-09-04 15:00:00','programata','Tratament carie'),
(9,9,3,'2026-09-05 10:30:00','confirmata','Albire dentara'),
(10,10,6,'2026-09-05 13:00:00','programata','Consultatie implant');

-- ============================================================
-- 5. UTILIZATORI / CONTURI
-- Nu se stocheaza parole in clar in aplicatia reala.
-- password_hash este pregatit pentru bcrypt/Argon2.
-- ============================================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('patient','admin','doctor') DEFAULT 'patient',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO users (patient_id,email,password_hash,role) VALUES
(1,'maria.ionescu@email.ro','$2y$10$demo_hash_001','patient'),
(2,'andrei.dumitru@email.ro','$2y$10$demo_hash_002','patient'),
(3,'elena.pop@email.ro','$2y$10$demo_hash_003','patient'),
(4,'radu.marinescu@email.ro','$2y$10$demo_hash_004','patient'),
(5,'ioana.stan@email.ro','$2y$10$demo_hash_005','patient'),
(6,'mihai.pavel@email.ro','$2y$10$demo_hash_006','patient'),
(7,'ana.georgescu@email.ro','$2y$10$demo_hash_007','patient'),
(8,'cristian.ene@email.ro','$2y$10$demo_hash_008','patient'),
(9,'diana.tudor@email.ro','$2y$10$demo_hash_009','patient'),
(NULL,'admin@smilecare.ro','$2y$10$demo_hash_admin','admin');

-- ============================================================
-- 6. PLATI
-- ============================================================
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','card','transfer') NOT NULL,
    payment_status ENUM('platita','neplatita','partial') DEFAULT 'neplatita',
    payment_date DATETIME NULL,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT INTO payments
(appointment_id,amount,payment_method,payment_status,payment_date) VALUES
(1,150.00,'card','platita','2026-09-01 09:35:00'),
(2,300.00,'card','neplatita',NULL),
(3,180.00,'cash','platita','2026-09-02 10:10:00'),
(4,700.00,'card','neplatita',NULL),
(5,1800.00,'transfer','partial','2026-09-03 12:50:00'),
(6,300.00,'cash','platita','2026-09-03 14:50:00'),
(7,250.00,'card','platita','2026-09-04 09:55:00'),
(8,350.00,'cash','neplatita',NULL),
(9,900.00,'card','platita','2026-09-05 11:50:00'),
(10,3200.00,'transfer','partial','2026-09-05 14:00:00');

-- ============================================================
-- INDEXURI
-- ============================================================
CREATE INDEX idx_patients_name ON patients(full_name);
CREATE INDEX idx_appointments_date ON appointments(appointment_date);
CREATE INDEX idx_appointments_patient ON appointments(patient_id);
CREATE INDEX idx_appointments_doctor ON appointments(doctor_id);
CREATE INDEX idx_payments_status ON payments(payment_status);

-- ============================================================
-- 10 INTEROGARI UTILE
-- ============================================================

-- 1. Toti pacientii
SELECT * FROM patients ORDER BY full_name;

-- 2. Toti medicii si specializarile lor
SELECT full_name, specialty, experience_years
FROM doctors
WHERE active = TRUE
ORDER BY experience_years DESC;

-- 3. Lista serviciilor si preturilor
SELECT service_name, price, duration_minutes
FROM services
WHERE active = TRUE
ORDER BY price;

-- 4. Programari complete cu pacient, medic si serviciu
SELECT
    a.appointment_id,
    p.full_name AS pacient,
    d.full_name AS medic,
    s.service_name AS serviciu,
    a.appointment_date,
    a.status
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
JOIN doctors d ON d.doctor_id = a.doctor_id
JOIN services s ON s.service_id = a.service_id
ORDER BY a.appointment_date;

-- 5. Programari confirmate
SELECT
    p.full_name AS pacient,
    s.service_name AS serviciu,
    a.appointment_date
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
JOIN services s ON s.service_id = a.service_id
WHERE a.status = 'confirmata'
ORDER BY a.appointment_date;

-- 6. Venituri din plati efectuate
SELECT SUM(amount) AS total_incasari
FROM payments
WHERE payment_status = 'platita';

-- 7. Pacienti cu programari
SELECT DISTINCT
    p.patient_id,
    p.full_name,
    p.email,
    p.phone
FROM patients p
JOIN appointments a ON a.patient_id = p.patient_id
ORDER BY p.full_name;

-- 8. Numarul de programari pentru fiecare medic
SELECT
    d.full_name AS medic,
    COUNT(a.appointment_id) AS numar_programari
FROM doctors d
LEFT JOIN appointments a ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.full_name
ORDER BY numar_programari DESC;

-- 9. Serviciile cele mai solicitate
SELECT
    s.service_name,
    COUNT(a.appointment_id) AS numar_programari
FROM services s
LEFT JOIN appointments a ON a.service_id = s.service_id
GROUP BY s.service_id, s.service_name
ORDER BY numar_programari DESC;

-- 10. Situatia platilor
SELECT
    p.full_name AS pacient,
    s.service_name AS serviciu,
    pay.amount,
    pay.payment_method,
    pay.payment_status
FROM payments pay
JOIN appointments a ON a.appointment_id = pay.appointment_id
JOIN patients p ON p.patient_id = a.patient_id
JOIN services s ON s.service_id = a.service_id
ORDER BY pay.payment_status, p.full_name;

-- ============================================================
-- 10 INTEROGARI SUPLIMENTARE PENTRU TESTARE
-- ============================================================

-- 11. Pacienti din Brasov
SELECT * FROM patients WHERE address LIKE '%Brasov%';

-- 12. Servicii sub 500 lei
SELECT service_name, price FROM services WHERE price < 500 ORDER BY price;

-- 13. Programari din septembrie 2026
SELECT * FROM appointments
WHERE appointment_date >= '2026-09-01'
  AND appointment_date < '2026-10-01'
ORDER BY appointment_date;

-- 14. Programari pentru un pacient
SELECT
    p.full_name,
    a.appointment_date,
    s.service_name,
    a.status
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
JOIN services s ON s.service_id = a.service_id
WHERE p.patient_id = 1;

-- 15. Medici cu peste 10 ani experienta
SELECT full_name, specialty, experience_years
FROM doctors
WHERE experience_years > 10;

-- 16. Plati neefectuate
SELECT * FROM payments WHERE payment_status = 'neplatita';

-- 17. Valoarea medie a serviciilor
SELECT ROUND(AVG(price),2) AS pret_mediu FROM services;

-- 18. Numar total de pacienti
SELECT COUNT(*) AS total_pacienti FROM patients;

-- 19. Numar total de programari pe status
SELECT status, COUNT(*) AS total
FROM appointments
GROUP BY status;

-- 20. Raport financiar complet
SELECT
    COUNT(*) AS numar_plati,
    SUM(amount) AS suma_totala,
    AVG(amount) AS plata_medie
FROM payments;

-- ============================================================
-- VIZIUNI PENTRU A FOLOSI BAZA DIN BACKEND
-- ============================================================

CREATE OR REPLACE VIEW v_appointments AS
SELECT
    a.appointment_id,
    p.full_name AS patient_name,
    p.email AS patient_email,
    p.phone AS patient_phone,
    d.full_name AS doctor_name,
    d.specialty,
    s.service_name,
    s.price,
    a.appointment_date,
    a.status,
    a.message
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
JOIN doctors d ON d.doctor_id = a.doctor_id
JOIN services s ON s.service_id = a.service_id;

CREATE OR REPLACE VIEW v_financial AS
SELECT
    pay.payment_id,
    p.full_name AS patient_name,
    s.service_name,
    pay.amount,
    pay.payment_method,
    pay.payment_status,
    pay.payment_date
FROM payments pay
JOIN appointments a ON a.appointment_id = pay.appointment_id
JOIN patients p ON p.patient_id = a.patient_id
JOIN services s ON s.service_id = a.service_id;

-- Verificare rapida
SELECT * FROM v_appointments;
SELECT * FROM v_financial;
