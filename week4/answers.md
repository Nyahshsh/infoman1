
## Task 1 - Create the Database

**SQL Code:**

CREATE DATABASE IF NOT EXISTS infoman1_vetclinic;
SHOW DATABASES;
USE infoman1_vetclinic;


**Explanation:**

I created a database named `infoman1_vetclinic` for the veterinary clinic. I also used `SHOW DATABASES` to check if the database was created and `USE` to select it.

## Task 2 - Create the Tables

**SQL Code:**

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

**Explanation:**

I created three tables named `owner`, `pet`, and `veterinarian`. Each table has a primary key to identify its records. I used `AUTO_INCREMENT` so the IDs will be generated automatically. I also added a foreign key in the pet table to connect each pet to its owner.

For the pet's age I used `TINYINT UNSIGNED` because age should not be a negative number. I also used `NOT NULL` for important information that should always have a value.

## Task 3 - Create the Appointment and Vaccination Tables

**SQL Code:**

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

**Explanation:**

I created two more tables named `appointment` and `vaccination_record`. The appointment table stores the date and reason for the appointment together with the pet and veterinarian. I used foreign keys to connect the appointment to the correct pet and veterinarian.

The vaccination_record table stores the vaccine name and vaccination date of each pet. I used a composite primary key with `pet_id`, `vaccine_name`, and `vaccination_date` to identify each vaccination record.

## Task 4 - Display and Check the Tables

**SQL Code:**

SHOW TABLES;

DESCRIBE owner;
DESCRIBE pet;
DESCRIBE veterinarian;
DESCRIBE appointment;
DESCRIBE vaccination_record;

**Explanation:**

I used `SHOW TABLES` to see all the tables in my database. I also used `DESCRIBE` to check the structure of each table. It shows the column names, data types, keys, and other details. This helped me check if all my tables were created correctly.


## Task 5 - Modify and Restore the Phone Number Data Type

**SQL Code:**

ALTER TABLE owner MODIFY phone_number INT NOT NULL;

DESCRIBE owner;

ALTER TABLE owner MODIFY phone_number VARCHAR(15) NOT NULL;

DESCRIBE owner;


**Explanation:**

I used `ALTER TABLE` to change the data type of the `phone_number` column from `VARCHAR(15)` to `INT`. I used `DESCRIBE` to check the changes. After that I changed it back to `VARCHAR(15)` because phone numbers can have leading zeroes and special characters. I learned that VARCHAR is better for storing phone numbers.
