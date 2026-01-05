create database HospitalManagement;
use HospitalManagement;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    admission_date DATE
);

INSERT INTO Patients (patient_id, patient_name, age, gender, admission_date) VALUES
(1, 'Rohit Sharma', 32, 'Male', '2025-01-10'),
(2, 'Priya Nair', 27, 'Female', '2025-01-12'),
(3, 'Amit Verma', 45, 'Male', '2025-02-01'),
(4, 'Sneha Reddy', 30, 'Female', '2025-02-05'),
(5, 'Joseph Raj', 50, 'Male', '2025-02-07'),
(6, 'Meena Kumari', 38, 'Female', '2025-02-12'),
(7, 'Vikram Singh', 29, 'Male', '2025-02-14'),
(8, 'Anjali Gupta', 41, 'Female', '2025-02-18'),
(9, 'Rakesh Yadav', 36, 'Male', '2025-02-21'),
(10, 'Divya Sharma', 24, 'Female', '2025-02-25');

select*from patients;


CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);

INSERT INTO Doctors (doctor_id, doctor_name, specialization) VALUES
(1, 'Dr. Arjun Mehta', 'Cardiologist'),
(2, 'Dr. Priya Suresh', 'Dermatologist'),
(3, 'Dr. Vivek Reddy', 'Neurologist'),
(4, 'Dr. Kavya Iyer', 'Pediatrician'),
(5, 'Dr. Sanjay Kumar', 'Orthopedic Surgeon'),
(6, 'Dr. Anitha Rao', 'Gynecologist'),
(7, 'Dr. Raghav Sharma', 'General Physician'),
(8, 'Dr. Sneha Patel', 'ENT Specialist'),
(9, 'Dr. Manish Khanna', 'Urologist'),
(10, 'Dr. Lakshmi Narayan', 'Endocrinologist');

select*from Doctors;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, 3, '2025-02-01', 'Completed'),
(2, 2, 1, '2025-02-03', 'Completed'),
(3, 3, 7, '2025-02-05', 'Cancelled'),
(4, 4, 4, '2025-02-06', 'Completed'),
(5, 5, 5, '2025-02-08', 'Scheduled'),
(6, 6, 2, '2025-02-10', 'Completed'),
(7, 7, 9, '2025-02-12', 'Scheduled'),
(8, 8, 6, '2025-02-14', 'Completed'),
(9, 9, 8, '2025-02-16', 'Scheduled'),
(10, 10, 10, '2025-02-18', 'Completed');

select*from Appointments;
alter table Appointments rename column status to appointment_status;
 
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

INSERT INTO Billing (bill_id, patient_id, amount, payment_status) VALUES
(1, 1, 1500.00, 'Paid'),
(2, 2, 2200.50, 'Paid'),
(3, 3, 1800.00, 'Unpaid'),
(4, 4, 2500.75, 'Paid'),
(5, 5, 3200.00, 'Pending'),
(6, 6, 1450.00, 'Paid'),
(7, 7, 2900.25, 'Unpaid'),
(8, 8, 3100.00, 'Paid'),
(9, 9, 2600.50, 'Pending'),
(10, 10, 1750.00, 'Paid');

select*from Billing;

create index idx_patient on Appointments(patient_id);
create index idx_doctor on Appointments(doctor_id);

/****🔹 BASIC LEVEL (SELECT, WHERE, ORDER BY)***/

/***1.Display all patient details.**/

select*from patients; 

/***2.Show patient name, age, and gender who are above 40 years.**/

select patient_name,age,gender from patients where age > 40;

/***List all female patients admitted after 2025-02-01.**/

select patient_name,gender,admission_date from patients where admission_date >'2025-02-01' and gender = "female";

/***Display doctors whose specialization is Cardiologist or Neurologist.**/

select doctor_name,specialization from Doctors where specialization in ('Cardiologist','Neurologist');

/**Show all appointments with status Completed.***/

select*from Appointments where appointment_status = 'Completed';

/***List patients admitted in February 2025.***/

select patient_name, age, gender, admission_date from patients where admission_date >='2025-02-01' and  admission_date < '2025-02-28';

/***Display billing details where payment status is Unpaid.***/

select bill_id,amount, payment_status from Billing where payment_status ='unpaid'; 

/**2.🔹 INTERMEDIATE LEVEL (JOINS, GROUP BY)**/

/**Show patient name, doctor name, appointment date, and status.**/

select p.patient_name,d.doctor_name,a.appointment_status from Appointments a join patients p on p.patient_id = a.patient_id join Doctors d on d.doctor_id = a.doctor_id;

/**List patients who have Scheduled appointments.**/

select p.patient_id,p.patient_name from patients p inner join Appointments a on p.patient_id = a.patient_id where a.appointment_status='Scheduled';

/**Display doctor name with total number of appointments handled.**/

select d.doctor_name,count(*) as total_appointments from Doctors d join Appointments a on d.doctor_id = a.doctor_id group by d.doctor_name; 

/**Find total billing amount paid by each patient.**/

select p.patient_name, sum(b.amount) as total_paid from patients p join Billing b on p.patient_id = b.patient_id where b.payment_status = 'paid' group by p.patient_name;

/**Show patients who never had an appointment**/

select p.patient_id, p.patient_name from patients p left join Appointments a on p.patient_id = a.patient_id where a.patient_id is null;

/**List doctors who have no scheduled appointments.**/

select d.doctor_name from Doctors d left join Appointments a on d.doctor_id = a.doctor_id and a.appointment_status = 'Scheduled' where a.doctor_id is null;

/**Display patient name, doctor name, and specialization for Completed appointments.**/

select p.patient_name,d.doctor_name,d.specialization,a.appointment_status from Appointments a inner join patients p on p.patient_id = a.patient_id inner join Doctors d on a.doctor_id = d.doctor_id where a.appointment_status ='Completed' ;

/**Find the total number of male and female patients.**/

select gender, count(*) as gender_count from patients group by gender;

/**Show average billing amount.***/

select avg(amount) as average_billing from Billing;

 
 