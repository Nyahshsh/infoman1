Task 2 — Logical ERD and Relational Schema

1. MEMBER

MEMBER(member_id, member_name, phone, join_date)

* Primary Key: member_id

2. TOOL

TOOL(tool_id, tool_name, category, purchase_date, location_code [FK])

* Primary Key: tool_id
* Foreign Key: location_code references STORAGE_LOCATION(location_code)

3. CERTIFICATION

CERTIFICATION(cert_id, cert_name)

* Primary Key: cert_id

4. STORAGE_LOCATION

STORAGE_LOCATION(location_code, description)

* Primary Key: location_code

5. BORROWING

BORROWING(borrow_id, member_id [FK], tool_id [FK], borrow_date, return_date)

* Primary Key: borrow_id
* Foreign Key: member_id references MEMBER(member_id)
* Foreign Key: tool_id references TOOL(tool_id)

6. TOOL_REQUIREMENT

TOOL_REQUIREMENT(tool_id [PK, FK], cert_id [PK, FK])

* Composite Primary Key: (tool_id, cert_id)
* Foreign Key: tool_id references TOOL(tool_id)
* Foreign Key: cert_id references CERTIFICATION(cert_id)

7. MEMBER_CERTIFICATION

MEMBER_CERTIFICATION(member_id [PK, FK], cert_id [PK, FK], completion_date)

* Composite Primary Key: (member_id, cert_id)
* Foreign Key: member_id references MEMBER(member_id)
* Foreign Key: cert_id references CERTIFICATION(cert_id)

8. Primary and Foreign Key Summary

Table	Primary Key	Foreign Keys
member	member_id	None
tool	tool_id	location_code
certification	cert_id	None
storage_location	location_code	None
borrowing	borrow_id	member_id, tool_id
tool_requirement	tool_id, cert_id	tool_id, cert_id
member_certification	member_id, cert_id	member_id, cert_id

Explanation

The many-to-many relationships were resolved using junction tables.

The borrowing table records each borrowing transaction, including the borrow date and return date. The tool_requirement table connects tools to their required certifications. The member_certification table connects members to certifications and records the completion date.

Composite primary keys are used in the two certification junction tables to prevent duplicate member-certification and tool-certification combinations.

No weak entities are explicitly required by the given specification.