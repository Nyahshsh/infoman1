/* Task 1 */
CREATE DATABASE infoman1_vetclinic;
SHOW DATABASES;
USE infoman1_vetclinic;

/* Task 2 */
CREATE TABLE owner (
  owner_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  phone_number VARCHAR(15) NOT NULL
);

CREATE TABLE pet (
  pet_id INT AUTO_INCREMENT PRIMARY KEY,
  pet_name VARCHAR(50) NOT NULL,
  species VARCHAR(30) NOT NULL,
  age TINYINT UNSIGNED,
  owner_id INT NOT NULL,
  FOREIGN KEY (owner_id) REFERENCES owner(owner_id)
);

CREATE TABLE veterinarian (
  vet_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  specialization VARCHAR(60)
);

/* Task 3 */
CREATE TABLE appointment (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_date DATETIME NOT NULL,
  reason VARCHAR(200),
  pet_id INT NOT NULL,
  vet_id INT NOT NULL,
  FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
  FOREIGN KEY (vet_id) REFERENCES veterinarian(vet_id)
);

CREATE TABLE vaccination_record (
  pet_id INT NOT NULL,
  vaccine_name VARCHAR(80) NOT NULL,
  vaccination_date DATE NOT NULL,
  PRIMARY KEY (pet_id, vaccine_name, vaccination_date),
  FOREIGN KEY (pet_id) REFERENCES pet(pet_id)
);

/* Task 4 */
SHOW TABLES;

DESCRIBE owner;
DESCRIBE pet;
DESCRIBE veterinarian;
DESCRIBE appointment;
DESCRIBE vaccination_record;

/* Task 5 */
ALTER TABLE owner MODIFY phone_number INT NOT NULL;
DESCRIBE owner;
ALTER TABLE owner MODIFY phone_number VARCHAR(15) NOT NULL;
DESCRIBE owner;
