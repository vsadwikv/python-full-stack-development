USE smartcare_db;

SET SQL_SAFE_UPDATES = 0;

-- 1. Mark completed morning appointments
UPDATE appointments
SET appointment_status = 'Completed'
WHERE appointment_id IN ('APT-5003', 'APT-5005');

-- 2. Reschedule a follow-up visit
UPDATE appointments
SET appointment_date = '2026-12-23',
    appointment_time = '11:30:00',
    reason_for_visit = 'Rescheduled: persistent cough and throat irritation'
WHERE appointment_id = 'APT-5007';

-- 3. Update a patient's contact address after moving within Visakhapatnam
UPDATE patient_registration
SET address = 'Flat 201, Coastal Towers, MVP Colony, Visakhapatnam'
WHERE patient_id = 'PAT-1002';

-- 4. Update doctor experience after annual profile review
UPDATE doctor_details
SET experience_years = experience_years + 1
WHERE doctor_id = 'DOC-201';

-- 5. Update diagnostic centre contact email
UPDATE diagnostic_centres
SET email = 'ops.vizaglab@smartcare.example'
WHERE centre_id = 'LAB-01';
