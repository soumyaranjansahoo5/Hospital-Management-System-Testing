-- ============================================================
-- PROJECT 2: HMS – SQL BACKEND VALIDATION QUERIES
-- Purpose: Verify frontend actions are correctly persisted in DB
-- Database: HMS Local MySQL | Tester: [Your Name]
-- ============================================================

-- NOTE: Table/column names may vary by HMS system used.
-- Adjust names to match your actual HMS database schema.

-- ─────────────────────────────────────────
-- SECTION 1: PATIENT REGISTRATION VALIDATION
-- ─────────────────────────────────────────

-- TC_SQL_H01: Verify patient record was inserted after registration
SELECT patient_id, name, date_of_birth, gender, phone, blood_group
FROM patients
WHERE name = 'John Doe'
ORDER BY created_at DESC
LIMIT 1;
-- Expected: 1 row with correct patient details

-- TC_SQL_H02: Verify patient phone was updated correctly
SELECT patient_id, name, phone
FROM patients
WHERE patient_id = 101;
-- Expected: phone = '9111111111' (the updated value)

-- TC_SQL_H03: Verify deleted patient no longer exists
SELECT * FROM patients
WHERE patient_id = 999;
-- Expected: 0 rows returned (record deleted)

-- TC_SQL_H04: Count total registered patients
SELECT COUNT(*) AS total_patients FROM patients;
-- Expected: Matches count displayed on frontend

-- TC_SQL_H05: Verify no duplicate patients (same name + phone)
SELECT name, phone, COUNT(*) AS count
FROM patients
GROUP BY name, phone
HAVING count > 1;
-- Expected: 0 rows (no duplicates)

-- ─────────────────────────────────────────
-- SECTION 2: APPOINTMENT BOOKING VALIDATION
-- ─────────────────────────────────────────

-- TC_SQL_H06: Verify appointment was created after booking
SELECT appointment_id, patient_id, doctor_id, appointment_date, appointment_time, status
FROM appointments
WHERE patient_id = 101
ORDER BY created_at DESC
LIMIT 1;
-- Expected: 1 row with tomorrow's date, correct doctor, status = 'Booked'

-- TC_SQL_H07: Verify appointment status changed to Cancelled
SELECT appointment_id, status
FROM appointments
WHERE appointment_id = 201;
-- Expected: status = 'Cancelled'

-- TC_SQL_H08: Check for double-booked appointments (data integrity)
SELECT doctor_id, appointment_date, appointment_time, COUNT(*) AS conflicts
FROM appointments
WHERE status != 'Cancelled'
GROUP BY doctor_id, appointment_date, appointment_time
HAVING conflicts > 1;
-- Expected: 0 rows (no double bookings)

-- TC_SQL_H09: Count appointments per doctor for load analysis
SELECT d.name AS doctor_name,
       COUNT(a.appointment_id) AS total_appointments
FROM appointments a
INNER JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Booked'
GROUP BY a.doctor_id, d.name
ORDER BY total_appointments DESC;
-- Expected: All active doctors with their appointment counts

-- ─────────────────────────────────────────
-- SECTION 3: DOCTOR MANAGEMENT VALIDATION
-- ─────────────────────────────────────────

-- TC_SQL_H10: Verify new doctor was inserted
SELECT doctor_id, name, department, phone, status
FROM doctors
WHERE name = 'Dr. Priya Sharma';
-- Expected: 1 row with correct department and phone

-- TC_SQL_H11: Verify doctor status updated to Inactive
SELECT doctor_id, name, status
FROM doctors
WHERE doctor_id = 301;
-- Expected: status = 'Inactive'

-- TC_SQL_H12: Verify inactive doctor has no future appointments
SELECT a.appointment_id, a.appointment_date, d.name, d.status
FROM appointments a
INNER JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE d.status = 'Inactive'
  AND a.appointment_date >= CURDATE()
  AND a.status = 'Booked';
-- Expected: 0 rows (inactive doctors should have no new bookings)

-- ─────────────────────────────────────────
-- SECTION 4: BILLING VALIDATION
-- ─────────────────────────────────────────

-- TC_SQL_H13: Verify bill record was created
SELECT bill_id, patient_id, total_amount, discount, net_amount, status, created_at
FROM bills
WHERE patient_id = 101
ORDER BY created_at DESC
LIMIT 1;
-- Expected: Latest bill for patient 101 with correct amounts

-- TC_SQL_H14: Verify bill total = sum of service line items
SELECT b.bill_id,
       b.net_amount AS bill_total,
       SUM(bi.amount) AS sum_of_items,
       (b.net_amount - SUM(bi.amount)) AS difference
FROM bills b
INNER JOIN bill_items bi ON b.bill_id = bi.bill_id
WHERE b.bill_id = 501
GROUP BY b.bill_id, b.net_amount;
-- Expected: difference = 0 (total matches line items)

-- TC_SQL_H15: Verify 10% discount applied correctly
SELECT bill_id, total_amount, discount,
       net_amount,
       (total_amount * 0.90) AS expected_net
FROM bills
WHERE bill_id = 501;
-- Expected: net_amount = total_amount * 0.90

-- TC_SQL_H16: Verify bill status after payment
SELECT bill_id, status, paid_at
FROM bills
WHERE bill_id = 501;
-- Expected: status = 'Paid', paid_at is not NULL

-- TC_SQL_H17: Check for negative bill amounts (data integrity)
SELECT bill_id, net_amount
FROM bills
WHERE net_amount < 0;
-- Expected: 0 rows (no negative bills)

-- TC_SQL_H18: Verify billing history for a patient
SELECT b.bill_id, b.created_at, b.net_amount, b.status
FROM bills b
WHERE b.patient_id = 101
ORDER BY b.created_at DESC;
-- Expected: All historical bills for patient 101
