CREATE TABLE clinic.clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

CREATE TABLE clinic.customer (
    uid TEXT PRIMARY KEY,
    name TEXT,
    mobile TEXT
);

CREATE TABLE clinic.clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT REFERENCES clinic.customer(uid),
    cid TEXT REFERENCES clinic.clinics(cid),
    amount NUMERIC,
    datetime TIMESTAMP,
    sales_channel TEXT
);

CREATE TABLE clinic.expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT REFERENCES clinic.clinics(cid),
    description TEXT,
    amount NUMERIC,
    datetime TIMESTAMP
);

INSERT INTO clinic.clinics VALUES
('cnc-0100001', 'XYZ clinic', 'lorem', 'ipsum', 'dolor'),
('cnc-0100002', 'ABC clinic', 'hyd', 'telangana', 'india'),
('cnc-0100003', 'Care clinic', 'blr', 'karnataka', 'india'),
('cnc-0100004', 'HealthPlus clinic', 'hyd', 'telangana', 'india');

INSERT INTO clinic.customer VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXXX'),
('bk-10a2-0002', 'Amit Sharma', '98XXXXXXXX'),
('bk-10a3-0003', 'Sneha Reddy', '99XXXXXXXX'),
('bk-11a2-0005', 'Ravi Kumar', '96XXXXXXXX');

INSERT INTO clinic.clinic_sales VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-10a1-0001', 'bk-10a2-0002', 'cnc-0100002', 15000, '2021-10-05 10:00:00', 'online'),
('ord-10a2-0002', 'bk-10a3-0003', 'cnc-0100003', 18000, '2021-10-12 11:00:00', 'offline'),
('ord-10a3-0003', 'bk-10a2-0002', 'cnc-0100004', 12000, '2021-10-25 09:30:00', 'online'),
('ord-11a1-0004', 'bk-11a2-0005', 'cnc-0100002', 20000, '2021-11-05 12:00:00', 'online'),
('ord-11a2-0005', 'bk-10a3-0003', 'cnc-0100003', 22000, '2021-11-15 14:00:00', 'offline'),
('ord-11a3-0006', 'bk-10a2-0002', 'cnc-0100004', 17000, '2021-11-25 16:00:00', 'online'),
('ord-12a1-0007', 'bk-11a2-0005', 'cnc-0100002', 25000, '2021-12-05 11:00:00', 'offline'),
('ord-12a2-0008', 'bk-10a3-0003', 'cnc-0100003', 21000, '2021-12-18 13:00:00', 'online');

INSERT INTO clinic.expenses VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-10a1-0001', 'cnc-0100002', 'equipment', 5000, '2021-10-06 10:00:00'),
('exp-10a2-0002', 'cnc-0100003', 'rent', 7000, '2021-10-15 10:00:00'),
('exp-10a3-0003', 'cnc-0100004', 'maintenance', 4000, '2021-10-28 10:00:00'),
('exp-11a1-0004', 'cnc-0100002', 'salary', 8000, '2021-11-07 10:00:00'),
('exp-11a2-0005', 'cnc-0100003', 'utilities', 6000, '2021-11-18 10:00:00'),
('exp-11a3-0006', 'cnc-0100004', 'equipment', 9000, '2021-11-29 10:00:00'),
('exp-12a1-0007', 'cnc-0100002', 'salary', 8500, '2021-12-08 10:00:00'),
('exp-12a2-0008', 'cnc-0100003', 'maintenance', 7500, '2021-12-20 10:00:00');