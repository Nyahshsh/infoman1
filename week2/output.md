# INFOMAN1 – Week 2 Lab: Conceptual ERD Case Study
**Name:** Janiyah V. Tan
**Student ID:** 2511049
**Section:** BSIT - II
## Task 1 — Candidate Entities

| Entity | Justification |
|---|---|
| Customer | The scenario states "the shop has many customers," making Customer a distinct entity with its own records. |
| Car | The scenario states "each customer may bring in one or more cars," and each car has its own model, plate number, and color. |
| Mechanic | The scenario states "the shop employs several mechanics," each with their own name and specialty. |
| Service Appointment | The scenario states a mechanic works on a car "during a scheduled service appointment," which has its own date and repair note. |

Model, plate number, color, name, specialty, date, and repair note are not entities because they only describe other entities (they are attributes).

## Task 2 — Attributes per Entity

### Customer
- Primary Key: customer_id
- Attributes:
  - customer_id — Domain: numeric, auto-generated
  - name — Domain: text

### Car
- Primary Key: car_id
- Attributes:
  - car_id — Domain: numeric, auto-generated
  - model — Domain: text
  - plate_number — Domain: text
  - color — Domain: text

### Mechanic
- Primary Key: mechanic_id
- Attributes:
  - mechanic_id — Domain: numeric, auto-generated
  - name — Domain: text
  - specialty — Domain: text

### Service Appointment
- Primary Key: appointment_id
- Attributes:
  - appointment_id — Domain: numeric, auto-generated
  - service_date — Domain: date
  - repair_note — Domain: text

## Task 3 — Relationships

| Relationship (verb phrase) | Between | Cardinality | Checked both directions? |
|---|---|---|---|
| owns | Customer ↔ Car | 1:N | Yes — one customer may own many cars, but each car belongs to exactly one customer. |
| performs | Mechanic ↔ Service Appointment | 1:N | Yes — one mechanic performs many appointments over time, but each appointment is done by one mechanic. |
| receives | Car ↔ Service Appointment | 1:N | Yes — one car can have many appointments, but each appointment is for one car. |

## Task 4 — Conceptual ERD

![Conceptual ERD](erd.png)

Mechanic ↔ Car is many-to-many (a mechanic works on many cars and a car is serviced by many mechanics), so Service Appointment sits in the middle and breaks it into two 1:N relationships.