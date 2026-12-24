USE smartcare_db;

SET SQL_SAFE_UPDATES = 0;

-- Preview rows before deleting
SELECT * FROM appointments WHERE appointment_id = 'APT-5008';
SELECT * FROM patient_registration WHERE patient_id = 'PAT-1010';

-- 1. Remove a cancelled appointment entry (synthetic test cleanup)
DELETE FROM appointments
WHERE appointment_id = 'APT-5008'
  AND appointment_status = 'Cancelled';

-- 2. Remove a duplicate/test diagnostic centre row (only if unused)
DELETE FROM diagnostic_centres
WHERE centre_id = 'LAB-02';

-- 3. Remove a test patient record (check appointments for PAT-1010 first)
DELETE FROM patient_registration
WHERE patient_id = 'PAT-1010';
