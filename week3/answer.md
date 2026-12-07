# INFOMAN1 — Week 3 Lab Answers

## Task 1 — Classify Attributes and Identify Weak Entities

Entity: Owner
Attributes: owner_id, full_name, phone_number

Entity: Pet
Attributes: pet_id, name, species, age

Entity: Veterinarian
Attributes: vet_id, full_name, specialization

Entity: Appointment
Attributes: appointment_id, appointment_date, reason

!!!WEAK ENTITY!!!
Entity: Vaccination Record
Attributes: vaccine_name, vaccination_date
Why? It cannot exist independently of a specific pet


Attribute: Owner's Full Name
Classification: Composite
Explanation: Full name could be divided into first_name and last_name

Attribute: Veterinarian's Full Name
Classification: Composite
Explanation: Full name could be divided into first_name and last_name

Attribute: Vaccination History
Classification: Multivalued
Explanation: One pet can have several vaccination records


## Task 2 — Specify Participation Constraints

Side: Owner - Pet
Cardinality: Many Pets - One Owner
Participation: Optional - Mandatory 

Side: Pet - Appointment
Cardinality: Many Appointments - One Pet
Participation: Optional - Mandatory

Side: Veterinarian - Appointment
Cardinality: Many Appointments - One Veterinarian
Participation: Optional - Mandatory

Side: Pet - Vaccination Record
Cardinality: Many Vaccination Records - One Pet
Participation: Optional - Mandatory


## Task 3 — Build the Logical ERD

![ERD Diagram](erd.diagram.png)


## Task 4 — Translate to Relational Schema Notation

# Task 4 – Translate to Relational Schema Notation

1. Owner
`owner(<u>owner_id</u>, first_name, last_name, phone_number)`

2. Pet
`pet(<u>pet_id</u>, pet_name, species, age, owner_id*)`

3. Veterinarian
`veterinarian(<u>vet_id</u>, first_name, last_name, specialization)`

4. Appointment
`appointment(<u>appointment_id</u>, appointment_date, reason, pet_id*, vet_id*)`

5. Vaccination Record
`vaccination_record(<u>pet_id</u>, <u>vaccine_name</u>, <u>vaccination_date</u>)`


## Task 5 — Key Justification & Schema Validation

Key Justification:
Owner Table – Surrogate Key
    - The owner_id is a surrogate key because it is an assigned identifier that uniquely identifies each owner. It is more reliable than using a phone number, which can change or be shared.

Pet Table – Surrogate Key
    - The pet_id is a surrogate key because it uniquely identifies each pet, even if different pets have the same name.

Vaccination Record – Composite Key
    - The vaccination record uses pet_id, vaccine_name, and vaccination_date as a composite primary key because each record depends on a specific pet for identification.

## Self-Check

- [✅] All tasks committed with individual, meaningful commit messages
- [✅] All files placed inside `week3/`
- [✅] This file completed `answers.md`
- [✅] Repository link pasted into Moodle (no files uploaded)
