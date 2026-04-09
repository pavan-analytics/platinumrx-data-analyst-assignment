CREATE TABLE hotel.users (
    user_id TEXT PRIMARY KEY,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

CREATE TABLE hotel.bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no TEXT,
    user_id TEXT REFERENCES hotel.users(user_id)
);

CREATE TABLE hotel.items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT,
    item_rate NUMERIC
);

CREATE TABLE hotel.booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT REFERENCES hotel.bookings(booking_id),
    bill_id TEXT,
    bill_date TIMESTAMP,
    item_id TEXT REFERENCES hotel.items(item_id),
    item_quantity NUMERIC
);

INSERT INTO hotel.users VALUES
('21vxcuy-67efn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'ABC City'),
('22vxcuy-78xyz', 'Amit Sharma', '98XXXXXXXX', 'amit@gmail.com', 'Hyderabad'),
('23vxcuy-89abc', 'Sneha Reddy', '99XXXXXXXX', 'sneha@gmail.com', 'Bangalore');

INSERT INTO hotel.bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bfh9-aerjn', '21vxcuy-67efn'),
('bk-10a1-0001', '2021-10-05 10:00:00', 'rm-deluxe-01', '21vxcuy-67efn'),
('bk-10a2-0002', '2021-10-12 12:30:00', 'rm-suite-02', '22vxcuy-78xyz'),
('bk-10a3-0003', '2021-10-25 09:15:00', 'rm-standard-03', '23vxcuy-89abc'),
('bk-11a1-0004', '2021-11-05 11:00:00', 'rm-deluxe-01', '21vxcuy-67efn'),
('bk-11a2-0005', '2021-11-15 14:00:00', 'rm-suite-02', '22vxcuy-78xyz'),
('bk-11a3-0006', '2021-11-25 16:30:00', 'rm-standard-03', '23vxcuy-89abc'),
('bk-12a1-0007', '2021-12-05 10:00:00', 'rm-deluxe-01', '21vxcuy-67efn'),
('bk-12a2-0008', '2021-12-18 13:00:00', 'rm-suite-02', '22vxcuy-78xyz'),
('bk-q034-q4o', '2021-09-23 08:00:00', 'rm-standard-02', '21vxcuy-67efn');

INSERT INTO hotel.items VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-b123-xy11', 'Paneer Butter Masala', 220),
('itm-c456-xy22', 'Laundry', 120),
('itm-d789-xy33', 'Spa', 500),
('itm-w978-23u4', 'Half Tea', 10);

INSERT INTO hotel.booking_commercials VALUES
('q34r-3q408-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q304-ahf32-0zu4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4', 0.5),
('bc-a1b2-c301', 'bk-10a1-0001', 'bl-10a1-b001', '2021-10-05 12:00:00', 'itm-b123-xy11', 3),
('bc-a1b2-c302', 'bk-10a1-0001', 'bl-10a1-b001', '2021-10-05 12:00:00', 'itm-a07vh-aer8', 5),
('bc-a2b3-c303', 'bk-10a2-0002', 'bl-10a2-b002', '2021-10-12 13:00:00', 'itm-d789-xy33', 2),
('bc-a2b3-c304', 'bk-10a2-0002', 'bl-10a2-b002', '2021-10-12 13:00:00', 'itm-c456-xy22', 2),
('bc-a3b4-c305', 'bk-10a3-0003', 'bl-10a3-b003', '2021-10-25 10:00:00', 'itm-a9e8-q8fu', 10),
('bc-b1c2-c306', 'bk-11a1-0004', 'bl-11a1-b004', '2021-11-05 12:00:00', 'itm-b123-xy11', 2),
('bc-b1c2-c307', 'bk-11a1-0004', 'bl-11a1-b004', '2021-11-05 12:00:00', 'itm-a9e8-q8fu', 5),
('bc-b2c3-c308', 'bk-11a2-0005', 'bl-11a2-b005', '2021-11-15 15:00:00', 'itm-d789-xy33', 1),
('bc-b2c3-c309', 'bk-11a2-0005', 'bl-11a2-b005', '2021-11-15 15:00:00', 'itm-a07vh-aer8', 6),
('bc-b3c4-c310', 'bk-11a3-0006', 'bl-11a3-b006', '2021-11-25 17:00:00', 'itm-c456-xy22', 5),
('bc-c1d2-c311', 'bk-12a1-0007', 'bl-12a1-b007', '2021-12-05 11:30:00', 'itm-d789-xy33', 2),
('bc-c2d3-c312', 'bk-12a2-0008', 'bl-12a2-b008', '2021-12-18 14:00:00', 'itm-b123-xy11', 1);