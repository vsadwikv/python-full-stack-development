USE smartcare_db;

-- patient_registration_records (10 patients)
INSERT INTO patient_registration 
(patient_id, first_name, surname, gender, date_of_birth, phone_number, address, registration_date) VALUES
("PAT-1001", "Hemanth", "Mishra", "Male", "1989-11-21", "+91 8954565633", "123 MG Road, Seethammadhara, Visakhapatnam", "2026-12-21"),
("PAT-1002", "Sravani", "Reddy", "Female", "1994-05-12", "+91 9876543210", "Flat 402, Sai Residency, MVP Colony, Visakhapatnam", "2026-12-21"),
("PAT-1003", "Arif", "Mohammed", "Male", "1981-03-08", "+91 9123456780", "Near RTC Complex, Dwaraka Nagar, Visakhapatnam", "2026-12-21"),
("PAT-1004", "Lakshmi", "Priya", "Female", "1996-09-17", "+91 9090909090", "Plot No. 12, Sector 5, Seethammadhara, Visakhapatnam", "2026-12-21"),
("PAT-1005", "Kiran", "Kumar", "Male", "1974-01-25", "+91 9345678123", "7th Lane, Gajuwaka, Visakhapatnam", "2026-12-21"),
("PAT-1006", "Anusha", "Devi", "Female", "2002-07-30", "+91 9012345678", "3rd Cross Street, Akkayyapalem, Visakhapatnam", "2026-12-21"),
("PAT-1007", "Harish", "Chandra", "Male", "1985-02-14", "+91 9500012345", "Opp. Vuda Park, Beach Road, Visakhapatnam", "2026-12-21"),
("PAT-1008", "Deepika", "Sharma", "Female", "1997-11-03", "+91 9876501234", "1st Block, NAD Junction, Visakhapatnam", "2026-12-21"),
("PAT-1009", "Pradeep", "Varma", "Male", "1983-06-19", "+91 9700001122", "5th Phase, Pendurthi, Visakhapatnam", "2026-12-21"),
("PAT-1010", "Keerthi", "Raj", "Female", "1991-04-28", "+91 9848123456", "Near Jagadamba Junction, Visakhapatnam", "2026-12-21");

-- doctor_details_records (4 doctors)
INSERT INTO doctor_details
(doctor_id, first_name, surname, specialization, phone_number, email, experience_years) VALUES
("DOC-201", "Ramesh", "Naidu", "General Medicine", "+91 9849011223", "ramesh.naidu@smartcare.example", 14),
("DOC-202", "Kavitha", "Rao", "Pediatrics", "+91 9849022334", "kavitha.rao@smartcare.example", 9),
("DOC-203", "Suresh", "Babu", "Orthopedics", "+91 9849033445", "suresh.babu@smartcare.example", 16),
("DOC-204", "Meena", "Kumari", "Dermatology", "+91 9849044556", "meena.kumari@smartcare.example", 7);

-- clinics_records (2 clinics)
INSERT INTO clinics
(clinic_id, clinic_name, address, phone_number, email) VALUES
("CLN-01", "Coastal Care Clinic", "MVP Colony Main Rd, Visakhapatnam", "+91 8912501100", "coastal@smartcare.example"),
("CLN-02", "Gajuwaka Family Clinic", "Auto Nagar Rd, Gajuwaka, Visakhapatnam", "+91 8912502200", "gajuwaka@smartcare.example");

-- diagnostic_centres_records (2 diagnostic centres)
INSERT INTO diagnostic_centres
(centre_id, centre_name, address, phone_number, email) VALUES
("LAB-01", "Vizag Diagnostics Hub", "Dwaraka Nagar, Visakhapatnam", "+91 8912601100", "vizaglab@smartcare.example"),
("LAB-02", "Steel City Path Lab", "Kurmannapalem, Gajuwaka, Visakhapatnam", "+91 8912602200", "steelcitylab@smartcare.example");

-- appointments_records (12 appointments linked to PAT-1001..PAT-1010 and DOC-201..DOC-204)
INSERT INTO appointments
(appointment_id, patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, appointment_status) VALUES
("APT-5001", "PAT-1001", "DOC-201", "2026-12-21", "09:30:00", "Fever and body aches for 2 days", "Completed"),
("APT-5002", "PAT-1002", "DOC-204", "2026-12-21", "10:15:00", "Seasonal skin rash consultation", "Completed"),
("APT-5003", "PAT-1003", "DOC-203", "2026-12-21", "11:00:00", "Lower back stiffness", "Scheduled"),
("APT-5004", "PAT-1004", "DOC-201", "2026-12-21", "11:45:00", "Routine blood pressure check", "Completed"),
("APT-5005", "PAT-1005", "DOC-203", "2026-12-21", "16:00:00", "Right knee pain after jogging", "Scheduled"),
("APT-5006", "PAT-1006", "DOC-202", "2026-12-22", "09:45:00", "Follow-up vaccination query", "Scheduled"),
("APT-5007", "PAT-1007", "DOC-201", "2026-12-22", "10:30:00", "Persistent cough and throat irritation", "Scheduled"),
("APT-5008", "PAT-1008", "DOC-204", "2026-12-22", "11:15:00", "Acne treatment review", "Cancelled"),
("APT-5009", "PAT-1009", "DOC-201", "2026-12-22", "17:00:00", "Diabetes lab review", "Scheduled"),
("APT-5010", "PAT-1010", "DOC-202", "2026-12-23", "10:00:00", "Child wellness checkup", "Scheduled"),
("APT-5011", "PAT-1001", "DOC-203", "2026-12-24", "15:30:00", "Post-viral fatigue and joint check", "Scheduled"),
("APT-5012", "PAT-1005", "DOC-201", "2026-12-24", "16:30:00", "Lipid profile follow-up", "Scheduled");