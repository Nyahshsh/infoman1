
USE infoman1_vetclinic;

/* TASK 1: Basic SELECT Statements */

SELECT *
FROM pet;

SELECT pet_name, species
FROM pet;


/* TASK 2: Filtering with Equality */

SELECT pet_name, species
FROM pet
WHERE species = 'Dog';


/* TASK 3: Filtering with Relational Operators */

SELECT pet_name, species, age
FROM pet
WHERE age >= 4;


SELECT appointment_id, appointment_date, reason
FROM appointment
WHERE appointment_date >= '2025-01-01';


/* TASK 4: Combine and Debug */

SELECT pet_name, species, age
FROM pet
WHERE species = 'Dog';

SELECT pet_name, species, age
FROM pet
WHERE species = Dog;
