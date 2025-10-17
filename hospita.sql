create table Hospital (
    hospital_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    capacity INT);

 create table Doctor (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    hospital_id INT,
    FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id));


create table Patient (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    hospital_id INT,
    FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id));



insert into Hospital (name, city, capacity) VALUES
('Apollo Hospital', 'Delhi', 300),
('Fortis Healthcare', 'Mumbai', 250),
('AIIMS', 'Delhi', 500),
('Care Hospital', 'Hyderabad', 200),
('Manipal Hospital', 'Bangalore', 350),
('Ruby Hall Clinic', 'Pune', 220),
('CMC Hospital', 'Vellore', 400),
('Narayana Health', 'Kolkata', 280),
('Max Healthcare', 'Chennai', 260),
('Global Hospital', 'Nagpur', 240);




insert into Doctor (doctor_id, name, specialization, hospital_id) VALUES
(1, 'Dr. Mehta', 'Cardiology', 1),
(2, 'Dr. Rane', 'Neurology', 2),
(3, 'Dr. Iyer', 'Orthopedics', 3),
(4, 'Dr. Kulkarni', 'Pediatrics', 4),
(5, 'Dr. Sharma', 'Dermatology', 5),
(6, 'Dr. Joshi', 'Oncology', 6),
(7, 'Dr. Deshmukh', 'ENT', 7),
(8, 'Dr. Patil', 'Radiology', 8),
(9, 'Dr. Nair', 'General Medicine', 9),
(10, 'Dr. Banerjee', 'Psychiatry', 10);




insert into Patient (patient_id, name, age, hospital_id) VALUES
(101, 'Amit Verma', 30, 1),
(102, 'Sneha Rao', 25, 2),
(103, 'Ravi Desai', 40, 3),
(104, 'Priya Nair', 35, 4),
(105, 'Karan Singh', 28, 5),
(106, 'Neha Kulkarni', 32, 6),
(107, 'Arjun Patil', 45, 7),
(108, 'Meera Joshi', 29, 8),
(109, 'Rahul Sharma', 50, 9),
(110, 'Isha Banerjee', 27, 10);


select * from hospital;
select * from Doctor;
select * from Patient;