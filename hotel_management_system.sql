CREATE DATABASE hotel_management;

USE hotel_management;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE NOT NULL,
    room_type ENUM('Single', 'Double', 'Deluxe', 'Suite')
        NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL,
    room_status ENUM('Available', 'Maintenance')
        DEFAULT 'Available',
    CHECK (price_per_night > 0),
    CHECK (capacity > 0)
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE NOT NULL,
    room_type ENUM('Single', 'Double', 'Deluxe', 'Suite')
        NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL,
    room_status ENUM('Available', 'Maintenance')
        DEFAULT 'Available',
    CHECK (price_per_night > 0),
    CHECK (capacity > 0)
);

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    designation VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    salary DECIMAL(10,2),
    joining_date DATE,
    CHECK (salary >= 0)
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    booking_status ENUM(
        'Booked',
        'Checked-In',
        'Checked-Out',
        'Cancelled'
    ) DEFAULT 'Booked',

    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CHECK (check_out > check_in),
    CHECK (total_amount >= 0)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,

    payment_method ENUM(
        'Cash',
        'UPI',
        'Credit Card',
        'Debit Card'
    ) NOT NULL,

    payment_status ENUM(
        'Pending',
        'Completed',
        'Failed'
    ) DEFAULT 'Pending',

    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id),

    CHECK (amount > 0)
);

INSERT INTO customers
(customer_name, email, phone, address)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Pune'),
('Priya Patil', 'priya@gmail.com', '9876543211', 'Mumbai'),
('Amit Verma', 'amit@gmail.com', '9876543212', 'Delhi'),
('Sneha Joshi', 'sneha@gmail.com', '9876543213', 'Nashik'),
('Rohan Mehta', 'rohan@gmail.com', '9876543214', 'Hyderabad');

INSERT INTO rooms
(room_number, room_type, price_per_night, capacity)
VALUES
('101', 'Single', 1000, 1),
('102', 'Double', 1800, 2),
('103', 'Deluxe', 3000, 3),
('104', 'Suite', 5000, 4),
('105', 'Single', 1200, 1),
('106', 'Double', 2000, 2),
('107', 'Deluxe', 3500, 3),
('108', 'Suite', 6000, 4);

INSERT INTO employees
(employee_name, designation, phone, salary, joining_date)
VALUES
('Amit Kumar', 'Manager', '9000000001', 45000, '2024-01-10'),
('Neha Singh', 'Receptionist', '9000000002', 20000, '2024-03-15'),
('Karan Shah', 'Housekeeping', '9000000003', 18000, '2024-05-20'),
('Pooja Desai', 'Accountant', '9000000004', 30000, '2024-06-01');

INSERT INTO bookings
(customer_id, room_id, check_in, check_out, total_amount)
VALUES
(1, 1, '2026-12-26', '2026-12-28', 2000),
(2, 2, '2026-12-27', '2026-12-30', 5400),
(3, 3, '2026-12-28', '2026-12-30', 6000),
(4, 4, '2026-12-29', '2027-01-01', 15000);

INSERT INTO payments
(booking_id, amount, payment_method, payment_status)
VALUES
(1, 2000, 'UPI', 'Completed'),
(2, 5400, 'Credit Card', 'Completed'),
(3, 3000, 'Cash', 'Completed'),
(4, 15000, 'Debit Card', 'Pending');




SELECT * FROM customers;

SELECT * FROM rooms;

SELECT *
FROM rooms
WHERE room_status = 'Available';

SELECT *
FROM rooms
WHERE room_type = 'Deluxe';

UPDATE customers
SET phone = '9999999999'
WHERE customer_id = 1;

UPDATE rooms
SET price_per_night = 3200
WHERE room_id = 3;

UPDATE bookings
SET booking_status = 'Cancelled'
WHERE booking_id = 4;

DELETE FROM customers
WHERE customer_id = 5;

SELECT
    c.customer_name,
    c.phone,
    r.room_number,
    r.room_type,
    b.check_in,
    b.check_out,
    b.total_amount,
    b.booking_status
FROM bookings b
INNER JOIN customers c
    ON b.customer_id = c.customer_id
INNER JOIN rooms r
    ON b.room_id = r.room_id;
    
SELECT
    b.booking_id,
    c.customer_name,
    b.total_amount,
    p.amount,
    p.payment_method,
    p.payment_status
FROM bookings b
JOIN customers c
    ON b.customer_id = c.customer_id
LEFT JOIN payments p
    ON b.booking_id = p.booking_id;
    
SELECT c.*
FROM customers c
LEFT JOIN bookings b
    ON c.customer_id = b.customer_id
WHERE b.booking_id IS NULL;

SELECT
    c.customer_name,
    SUM(b.total_amount) AS total_booking_amount
FROM customers c
JOIN bookings b
    ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT COUNT(*) AS total_rooms
FROM rooms;

SELECT AVG(price_per_night) AS average_price
FROM rooms;

SELECT MAX(price_per_night) AS highest_price
FROM rooms;

SELECT MIN(price_per_night) AS lowest_price
FROM rooms;

SELECT SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Completed';

SELECT
    booking_status,
    COUNT(*) AS total_bookings
FROM bookings
GROUP BY booking_status;

SELECT *
FROM rooms
WHERE price_per_night > (
    SELECT AVG(price_per_night)
    FROM rooms
);

SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM bookings
);

SELECT *
FROM rooms
WHERE price_per_night = (
    SELECT MAX(price_per_night)
    FROM rooms
);

CREATE VIEW booking_details AS
SELECT
    b.booking_id,
    c.customer_name,
    c.phone,
    r.room_number,
    r.room_type,
    r.price_per_night,
    b.check_in,
    b.check_out,
    b.total_amount,
    b.booking_status
FROM bookings b
JOIN customers c
    ON b.customer_id = c.customer_id
JOIN rooms r
    ON b.room_id = r.room_id;
    
SELECT * FROM booking_details;

DELIMITER //

CREATE PROCEDURE GetAvailableRooms()
BEGIN
    SELECT *
    FROM rooms
    WHERE room_status = 'Available';
END //

DELIMITER ;

CALL GetAvailableRooms();

DELIMITER //

CREATE PROCEDURE BookRoom(
    IN p_customer_id INT,
    IN p_room_id INT,
    IN p_check_in DATE,
    IN p_check_out DATE
)
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_conflicts INT DEFAULT 0;
    DECLARE v_total DECIMAL(10,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_check_in IS NULL OR p_check_out IS NULL
       OR p_check_out <= p_check_in THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid booking dates';
    END IF;

    SELECT price_per_night
    INTO v_price
    FROM rooms
    WHERE room_id = p_room_id
      AND room_status = 'Available'
    FOR UPDATE;

    IF v_price IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Room is not available';
    END IF;

    SELECT COUNT(*)
    INTO v_conflicts
    FROM bookings
    WHERE room_id = p_room_id
      AND booking_status IN ('Booked', 'Checked-In')
      AND p_check_in < check_out
      AND p_check_out > check_in;

    IF v_conflicts > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Room already booked for these dates';
    END IF;

    SET v_total = DATEDIFF(p_check_out, p_check_in) * v_price;

    INSERT INTO bookings (
        customer_id,
        room_id,
        check_in,
        check_out,
        total_amount
    )
    VALUES (
        p_customer_id,
        p_room_id,
        p_check_in,
        p_check_out,
        v_total
    );

    COMMIT;

    SELECT 'Booking successful' AS message,
           LAST_INSERT_ID() AS booking_id,
           v_total AS total_amount;
END //

DELIMITER ;

CALL BookRoom(1, 5, '2027-01-05', '2027-01-07');

DELIMITER //

CREATE PROCEDURE CheckInCustomer(
    IN p_booking_id INT
)
BEGIN
    UPDATE bookings
    SET booking_status = 'Checked-In'
    WHERE booking_id = p_booking_id
      AND booking_status = 'Booked'
      AND check_in <= CURRENT_DATE
      AND check_out > CURRENT_DATE;

    SELECT ROW_COUNT() AS updated_rows;
END //

DELIMITER ;

CALL CheckInCustomer(1);

DELIMITER //

CREATE PROCEDURE CheckOutCustomer(
    IN p_booking_id INT
)
BEGIN
    UPDATE bookings
    SET booking_status = 'Checked-Out'
    WHERE booking_id = p_booking_id
      AND booking_status = 'Checked-In';

    SELECT ROW_COUNT() AS updated_rows;
END //

DELIMITER ;

CALL CheckOutCustomer(1);

DELIMITER //

CREATE TRIGGER before_payment_insert
BEFORE INSERT ON payments
FOR EACH ROW
BEGIN
    DECLARE v_total DECIMAL(10,2);
    DECLARE v_paid DECIMAL(10,2);

    IF NEW.payment_status = 'Completed' THEN

        SELECT total_amount
        INTO v_total
        FROM bookings
        WHERE booking_id = NEW.booking_id;

        SELECT COALESCE(SUM(amount), 0)
        INTO v_paid
        FROM payments
        WHERE booking_id = NEW.booking_id
          AND payment_status = 'Completed';

        IF v_paid + NEW.amount > v_total THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment exceeds booking balance';
        END IF;

    END IF;
END //

DELIMITER ;

SELECT
    b.booking_id,
    c.customer_name,
    b.total_amount,

    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS paid_amount,

    b.total_amount - COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS remaining_amount

FROM bookings b

JOIN customers c
    ON b.customer_id = c.customer_id

LEFT JOIN payments p
    ON b.booking_id = p.booking_id

GROUP BY
    b.booking_id,
    c.customer_name,
    b.total_amount;
    
DELIMITER //

CREATE TRIGGER before_booking_insert
BEFORE INSERT ON bookings
FOR EACH ROW
BEGIN
    IF NEW.check_out <= NEW.check_in THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check-out must be after check-in';
    END IF;
END //

DELIMITER ;

SELECT *
FROM rooms r
WHERE r.room_status = 'Available'
AND NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.room_id
      AND b.booking_status IN ('Booked', 'Checked-In')
      AND '2027-01-05' < b.check_out
      AND '2027-01-08' > b.check_in
);

SELECT SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Completed';

SELECT
    r.room_number,
    COUNT(b.booking_id) AS total_bookings
FROM rooms r
JOIN bookings b
    ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_number
ORDER BY total_bookings DESC
LIMIT 1;

SELECT
    c.customer_name,
    COUNT(b.booking_id) AS total_bookings
FROM customers c
JOIN bookings b
    ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(b.booking_id) > 1;

SELECT
    designation,
    COUNT(*) AS employee_count,
    AVG(salary) AS average_salary,
    SUM(salary) AS total_salary
FROM employees
GROUP BY designation;

SELECT
    YEAR(payment_date) AS year,
    MONTH(payment_date) AS month,
    SUM(amount) AS monthly_revenue
FROM payments
WHERE payment_status = 'Completed'
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY year, month;

CREATE INDEX idx_customer_name
ON customers(customer_name);

CREATE INDEX idx_room_type
ON rooms(room_type);

CREATE INDEX idx_booking_dates
ON bookings(check_in, check_out);

CREATE INDEX idx_booking_status
ON bookings(booking_status);

CREATE INDEX idx_payment_status
ON payments(payment_status);

START TRANSACTION;

UPDATE rooms
SET room_status = 'Maintenance'
WHERE room_id = 8;

COMMIT;


START TRANSACTION;

UPDATE rooms
SET room_status = 'Maintenance'
WHERE room_id = 7;

ROLLBACK;
