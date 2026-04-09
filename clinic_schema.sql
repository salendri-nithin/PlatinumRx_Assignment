#creating tables
1.
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

2.
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

3.
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

4.
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

#inserting values
INSERT INTO clinics VALUES
('c1', 'XYZ Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'ABC Clinic', 'Chennai', 'Tamil Nadu', 'India'),
('c3', 'PQR Clinic', 'Bangalore', 'Karnataka', 'India');

INSERT INTO customer VALUES
('u1', 'John Doe', '9876543210'),
('u2', 'Alice', '9123456780'),
('u3', 'Bob', '9988776655'),
('u4', 'Rahul', '9000000001'),
('u5', 'Kiran', '9000000002'),
('u6', 'Sneha', '9000000003'),
('u7', 'Arjun', '9000000004'),
('u8', 'Meena', '9000000005'),
('u9', 'Ravi', '9000000006'),
('u10', 'Priya', '9000000007');

INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 5000, '2021-10-10 10:00:00', 'online'),
('o2', 'u2', 'c1', 7000, '2021-10-15 11:00:00', 'offline'),
('o3', 'u3', 'c2', 8000, '2021-11-20 12:00:00', 'online'),
('o4', 'u1', 'c3', 6000, '2021-11-25 13:00:00', 'app'),
('o5', 'u4', 'c1', 4000, '2021-11-10', 'online'),
('o6', 'u5', 'c2', 3000, '2021-11-11', 'offline'),
('o7', 'u6', 'c3', 6000, '2021-11-12', 'app'),
('o8', 'u7', 'c1', 7000, '2021-11-13', 'online'),
('o9', 'u8', 'c2', 2000, '2021-11-14', 'offline'),
('o10', 'u9', 'c3', 8000, '2021-11-15', 'app'),
('o11', 'u10', 'c1', 9000, '2021-11-16', 'online');


INSERT INTO expenses VALUES
('e1', 'c1', 'Supplies', 2000, '2021-10-10 09:00:00'),
('e2', 'c1', 'Maintenance', 1500, '2021-10-15 09:00:00'),
('e3', 'c2', 'Equipment', 3000, '2021-11-20 09:00:00'),
('e4', 'c3', 'Rent', 2500, '2021-11-25 09:00:00');