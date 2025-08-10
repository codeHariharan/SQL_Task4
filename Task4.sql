USE HospitalDB;
SELECT gender, COUNT(*) AS total_patients
FROM Patient
GROUP BY gender;

SELECT d.name AS doctor_name, COUNT(a.appointment_id) AS total_appointments
FROM Appointment a
JOIN Doctor d ON a.doctor_id = d.doctor_id
GROUP BY d.name;

SELECT dept.name AS department_name,
       AVG(TIMESTAMPDIFF(YEAR, p.dob, CURDATE())) AS avg_age
FROM Appointment a
JOIN Doctor d ON a.doctor_id = d.doctor_id
JOIN Department dept ON d.dept_id = dept.dept_id
JOIN Patient p ON a.patient_id = p.patient_id
GROUP BY dept.name;

SELECT dept.name AS department_name, COUNT(a.appointment_id) AS total_appointments
FROM Appointment a
JOIN Doctor d ON a.doctor_id = d.doctor_id
JOIN Department dept ON d.dept_id = dept.dept_id
GROUP BY dept.name
HAVING COUNT(a.appointment_id) > 1;

SELECT medication, COUNT(*) AS times_prescribed
FROM Prescription
GROUP BY medication
ORDER BY times_prescribed DESC;

SELECT d.name AS doctor_name, COUNT(a.appointment_id) AS total_appointments
FROM Appointment a
JOIN Doctor d ON a.doctor_id = d.doctor_id
GROUP BY d.name
ORDER BY total_appointments DESC
LIMIT 1;

SELECT d.name AS doctor_name,
       SUM(CAST(SUBSTRING_INDEX(pres.dosage, ' ', -2) AS UNSIGNED)) AS total_days_prescribed
FROM Prescription pres
JOIN Appointment a ON pres.appointment_id = a.appointment_id
JOIN Doctor d ON a.doctor_id = d.doctor_id
GROUP BY d.name;

