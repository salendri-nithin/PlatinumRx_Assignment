#creating tables
1.
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

2.
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

3.
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

4.
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

#Inserting values
INSERT INTO users VALUES
('u1', 'John', '9876543210', 'john@mail.com', 'Street A'),
('u2', 'Alice', '9123456780', 'alice@mail.com', 'Street B'),
('u3', 'Bob', '9988776655', 'bob@mail.com', 'Street C');

INSERT INTO bookings VALUES
('b1', '2021-10-05 10:00:00', 'r101', 'u1'),
('b2', '2021-11-10 12:00:00', 'r102', 'u1'),
('b3', '2021-11-15 09:00:00', 'r103', 'u2'),
('b4', '2021-12-01 11:00:00', 'r104', 'u3');

INSERT INTO items VALUES
('i1', 'Paratha', 50),
('i2', 'Veg Curry', 200),
('i3', 'Paneer', 300),
('i4', 'Biryani', 400);

INSERT INTO booking_commercials VALUES
('bc1', 'b1', 'bill1', '2021-10-05 12:00:00', 'i4', 3), 
('bc2', 'b1', 'bill1', '2021-10-05 12:00:00', 'i3', 2),

('bc3', 'b2', 'bill2', '2021-11-10 13:00:00', 'i3', 2), 
('bc4', 'b2', 'bill2', '2021-11-10 13:00:00', 'i2', 3), 

('bc5', 'b3', 'bill3', '2021-11-15 10:00:00', 'i4', 2),
('bc6', 'b3', 'bill3', '2021-11-15 10:00:00', 'i2', 2), 

('bc7', 'b4', 'bill4', '2021-12-01 12:00:00', 'i1', 10), 
('bc8', 'b4', 'bill4', '2021-12-01 12:00:00', 'i2', 3); 
  


