CREATE DATABASE IF NOT EXISTS toolshare_prelim;

USE toolshare_prelim;

1. STORAGE LOCATION
CREATE TABLE storage_location (
location_code VARCHAR(10) PRIMARY KEY,
description VARCHAR(100) NOT NULL
);

2. MEMBER
CREATE TABLE member (
member_id INT PRIMARY KEY,
member_name VARCHAR(100) NOT NULL,
phone VARCHAR(20),
join_date DATE NOT NULL
);

3. CERTIFICATION
CREATE TABLE certification (
cert_id INT PRIMARY KEY,
cert_name VARCHAR(100) NOT NULL
);

4. TOOL
CREATE TABLE tool (
tool_id INT PRIMARY KEY,
tool_name VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
purchase_date DATE NOT NULL,
location_code VARCHAR(10) NOT NULL,
CONSTRAINT fk_tool_location
FOREIGN KEY (location_code)
REFERENCES storage_location(location_code)
);

5. BORROWING
CREATE TABLE borrowing (
borrow_id INT PRIMARY KEY,
member_id INT NOT NULL,
tool_id INT NOT NULL,
borrow_date DATE NOT NULL,
return_date DATE NULL,
CONSTRAINT fk_borrowing_member
FOREIGN KEY (member_id)
REFERENCES member(member_id),
CONSTRAINT fk_borrowing_tool
FOREIGN KEY (tool_id)
REFERENCES tool(tool_id)
);

6. TOOL REQUIREMENT
CREATE TABLE tool_requirement (
tool_id INT NOT NULL,
cert_id INT NOT NULL,
PRIMARY KEY (tool_id, cert_id),
CONSTRAINT fk_requirement_tool
FOREIGN KEY (tool_id)
REFERENCES tool(tool_id),
CONSTRAINT fk_requirement_cert
FOREIGN KEY (cert_id)
REFERENCES certification(cert_id)
);

7. MEMBER CERTIFICATION
CREATE TABLE member_certification (
member_id INT NOT NULL,
cert_id INT NOT NULL,
completion_date DATE NOT NULL,
PRIMARY KEY (member_id, cert_id),
CONSTRAINT fk_member_cert_member
FOREIGN KEY (member_id)
REFERENCES member(member_id),
CONSTRAINT fk_member_cert_cert
FOREIGN KEY (cert_id)
REFERENCES certification(cert_id)
);

VERIFY DATABASE
SHOW TABLES;

VERIFY EVERY TABLE
DESCRIBE member;
DESCRIBE tool;
DESCRIBE certification;
DESCRIBE storage_location;
DESCRIBE borrowing;
DESCRIBE tool_requirement;
DESCRIBE member_certification;

DATA TYPE JUSTIFICATIONS
VARCHAR is used for names and descriptions because their lengths vary.
VARCHAR(20) is used for phone numbers because phone numbers may contain
leading zeros and are identifiers, not values for arithmetic.
DATE is used for dates because MySQL provides proper date filtering.
INT is used for numeric identifiers.