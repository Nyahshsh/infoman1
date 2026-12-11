
USE infoman1_vetclinic;

/* Owners */
INSERT INTO owner (first_name, last_name, phone_number)
VALUES
('Niyah', 'Tan', '09171234567'),
('Jane', 'Doe', '09281234567'),
('Ilya', 'Chan', '09391234567');

/* Veterinarians */
INSERT INTO veterinarian (first_name, last_name, specialization)
VALUES
('Joaquin', 'Reyes', 'General Veterinary'),
('Maria', 'Cruz', 'Animal Surgery');

/* Pets */
INSERT INTO pet (pet_name, species, age, owner_id)
VALUES
('Rocket', 'Dog', 5, 1),
('Noopy', 'Cat', 2, 2),
('Stark', 'Dog', 7, 3),
('Luna', 'Cat', 4, 1),
('Coco', 'Bird', 1, 2);

/* Appointments */
INSERT INTO appointment (appointment_date, reason, pet_id, vet_id)
VALUES
('2025-01-15 09:00:00', 'Regular Checkup', 1, 1),
('2025-02-10 10:30:00', 'Vaccination', 2, 2),
('2025-03-20 13:00:00', 'Health Examination', 3, 1),
('2026-01-05 14:00:00', 'Follow-up Checkup', 4, 2);

/* Vaccination Records */
INSERT INTO vaccination_record (pet_id, vaccine_name, vaccination_date)
VALUES
(1, 'Anti-Rabies', '2025-01-15'),
(2, 'Feline Vaccine', '2025-02-10'),
(3, 'Anti-Rabies', '2025-03-20'),
(4, 'Feline Vaccine', '2025-04-15');
