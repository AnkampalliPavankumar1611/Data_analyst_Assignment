-- 1. Every user---

SELECT users.user_id, users.name, bookings.room_no  
FROM users  
JOIN bookings ON users.user_id = bookings.user_id;

--2 Bookings in NOV-2021--

SELECT booking_commercials.booking_id, 
SUM(booking_commercials.item_quantity * items.item_rate) AS total_bill
FROM booking_commercials 
JOIN items ON booking_commercials.item_id = items.item_id
WHERE booking_commercials.bill_date BETWEEN '2021-11-01' AND '2021-11-30' 
GROUP BY booking_commercials.booking_id;

--3 Booking id and bill amount for  oct-2021 and >1000

SELECT booking_commercials.booking_id,
SUM(booking_commercials.item_quantity * items.item_rate) AS total_bill
FROM booking_commercials 
JOIN items ON booking_commercials.item_id = items.item_id 
WHERE booking_commercials.bill_date BETWEEN '2021-10-01' AND '2021-10-31' 
GROUP BY booking_commercials.booking_id
HAVING SUM(booking_commercials.item_quantity * items.item_rate) > 1000;

--4 Total quantity of each item order by month

SELECT MONTH(booking_commercials.bill_date) AS month, 
booking_commercials.item_id,
SUM(booking_commercials.item_quantity) AS total_quantity
FROM booking_commercials 
GROUP BY MONTH(booking_commercials.bill_date), booking_commercials.item_id;

--5 second highest bill value of each month of year 2021

SELECT MONTH(booking_commercials.bill_date) AS month,
booking_commercials.booking_id,
SUM(booking_commercials.item_quantity * items.item_rate) AS total_bill
FROM booking_commercials 
JOIN items ON booking_commercials.item_id = items.item_id 
GROUP BY MONTH(booking_commercials.bill_date), booking_commercials.booking_id
ORDER BY month, total_bill DESC;