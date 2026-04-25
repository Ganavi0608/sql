CREATE TABLE Hostel (
    hostel_id INTEGER PRIMARY KEY,
    hostel_name TEXT
);

CREATE TABLE Room (
    room_id INTEGER PRIMARY KEY,
    hostel_id INTEGER,
    capacity INTEGER,
    FOREIGN KEY (hostel_id) REFERENCES Hostel(hostel_id)
);

CREATE TABLE Student (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    room_id INTEGER,
    FOREIGN KEY (room_id) REFERENCES Room(room_id)
);

CREATE TABLE Student_Phone (
    phone_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    phone TEXT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE Warden (
    warden_id INTEGER PRIMARY KEY,
    name TEXT,
    hostel_id INTEGER,
    FOREIGN KEY (hostel_id) REFERENCES Hostel(hostel_id)
);

CREATE TABLE Maintenance_Staff (
    staff_id INTEGER PRIMARY KEY,
    name TEXT
);

CREATE TABLE Complaint (
    complaint_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    description TEXT,
    status TEXT,
    created_at TEXT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE Complaint_Assignment (
    complaint_id INTEGER,
    staff_id INTEGER,
    PRIMARY KEY (complaint_id, staff_id),
    FOREIGN KEY (complaint_id) REFERENCES Complaint(complaint_id),
    FOREIGN KEY (staff_id) REFERENCES Maintenance_Staff(staff_id)
);

INSERT INTO Hostel VALUES (1, 'A Block');
INSERT INTO Room VALUES (101, 1, 2);
INSERT INTO Student VALUES (1, 'Ravi', 101);
INSERT INTO Student VALUES (2, 'Anu', 101);
INSERT INTO Student_Phone VALUES (1, 1, '9876543210');
INSERT INTO Student_Phone VALUES (2, 1, '9999999999');
INSERT INTO Student_Phone VALUES (3, 2, '8888888888');
INSERT INTO Warden VALUES (1, 'Mr. Kumar', 1);
INSERT INTO Maintenance_Staff VALUES (1, 'Suresh');
INSERT INTO Maintenance_Staff VALUES (2, 'Ramesh');
INSERT INTO Complaint VALUES (1, 1, 'Fan not working', 'Pending', '2026-04-25');
INSERT INTO Complaint VALUES (2, 2, 'Light issue', 'Resolved', '2026-04-25');
INSERT INTO Complaint_Assignment VALUES (1, 1);
INSERT INTO Complaint_Assignment VALUES (1, 2);
INSERT INTO Complaint_Assignment VALUES (2, 2);

SELECT s.name, h.hostel_name
FROM Student s
JOIN Room r ON s.room_id = r.room_id
JOIN Hostel h ON r.hostel_id = h.hostel_id;

SELECT s.name, sp.phone
FROM Student s
JOIN Student_Phone sp ON s.student_id = sp.student_id;

SELECT c.description, m.name AS staff_name
FROM Complaint c
JOIN Complaint_Assignment ca ON c.complaint_id = ca.complaint_id
JOIN Maintenance_Staff m ON ca.staff_id = m.staff_id;
