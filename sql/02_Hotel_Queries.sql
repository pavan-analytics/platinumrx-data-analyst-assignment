1. For every user in the system, get the user_id and last booked room_no
SELECT user_id, room_no
FROM (
    SELECT 
        user_id,
        room_no,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM hotel.bookings
) t
WHERE rn = 1;

2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM hotel.bookings b
JOIN hotel.booking_commercials bc 
    ON b.booking_id = bc.booking_id
JOIN hotel.items i 
    ON bc.item_id = i.item_id
WHERE DATE_TRUNC('month', b.booking_date) = '2021-11-01'
GROUP BY b.booking_id;


3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM hotel.booking_commercials bc
JOIN hotel.items i 
    ON bc.item_id = i.item_id
WHERE DATE_TRUNC('month', bc.bill_date) = '2021-10-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


4. Determine the most ordered and least ordered item of each month of year 2021
WITH item_sales AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM hotel.booking_commercials bc
    JOIN hotel.items i 
        ON bc.item_id = i.item_id
    GROUP BY month, i.item_name
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rnk_desc,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rnk_asc
    FROM item_sales
)
SELECT *
FROM ranked
WHERE rnk_desc = 1 OR rnk_asc = 1
ORDER BY month;

5. Find the customers with the second highest bill value of each month of year 2021
WITH bill_values AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        b.user_id,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM hotel.booking_commercials bc
    JOIN hotel.bookings b 
        ON bc.booking_id = b.booking_id
    JOIN hotel.items i 
        ON bc.item_id = i.item_id
    GROUP BY month, b.user_id, bc.bill_id
),
ranked AS (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rnk
    FROM bill_values
)
SELECT *
FROM ranked
WHERE rnk = 2
ORDER BY month;