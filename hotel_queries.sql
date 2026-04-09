--Q1:For every user in the system, get the user_id and last booked room_no?
SELECT user_id, room_no
FROM bookings b1
WHERE booking_date = (
    SELECT MAX(booking_date)
    FROM bookings b2
    WHERE b1.user_id = b2.user_id
);

--Q2:Get booking_id and total billing amount of every booking created in November, 2021?
SELECT b.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%m', bc.bill_date) = '11'
  AND strftime('%Y', bc.bill_date) = '2021'
GROUP BY b.booking_id;

--Q3:Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000?
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%m',bc.bill_date) = '10'
  AND strftime('%Y',bc.bill_date) = '2021'
GROUP BY bc.bill_id
HAVING total_amount > 1000;

--Q4:Determine the most ordered and least ordered item of each month of year 2021?
SELECT 
    strftime('%m', bc.bill_date) AS month,
    i.item_name,
    SUM(bc.item_quantity) AS total_qty
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021'
GROUP BY strftime('%m', bc.bill_date), i.item_name
ORDER BY month, total_qty DESC;

--Q5:Find the customers with the second highest bill value of each month of year 2021?
SELECT 
    strftime('%m', bc.bill_date) AS month,
    bc.bill_id,
    b.user_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021'
GROUP BY strftime('%m', bc.bill_date), bc.bill_id, b.user_id
ORDER BY month, total_amount DESC;