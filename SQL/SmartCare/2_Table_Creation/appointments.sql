CREATE TABLE appointments (
    appointment_id VARCHAR(60),
    patient_id VARCHAR(30),
    doctor_id VARCHAR(30),
    appointment_date DATE,
    appointment_time TIME,
    reason_for_visit TEXT,
    appointment_status VARCHAR(30)
);