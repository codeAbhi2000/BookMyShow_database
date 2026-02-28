-- ============================================================
--  BookMyShow Database Schema
--  Tables: USERS, MOVIES, THEATRES, SCREENS, SEATS,
--          SHOWS, BOOKINGS, BOOKING_SEATS, PAYMENTS
-- ============================================================

-- ============================================================
-- 1. USERS
-- ============================================================
CREATE TABLE users (
    user_id       INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    phone         VARCHAR(15) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    dob           DATE,
    city          VARCHAR(100),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (name, email, phone, password_hash, dob, city) VALUES
('Aarav Sharma',    'aarav.sharma@gmail.com',    '9876543210', 'hashed_pw_1',  '1995-04-12', 'Mumbai'),
('Priya Patel',     'priya.patel@yahoo.com',     '9876543211', 'hashed_pw_2',  '1998-07-23', 'Ahmedabad'),
('Rahul Verma',     'rahul.verma@outlook.com',   '9876543212', 'hashed_pw_3',  '1993-11-05', 'Delhi'),
('Sneha Reddy',     'sneha.reddy@gmail.com',     '9876543213', 'hashed_pw_4',  '2000-01-30', 'Hyderabad'),
('Vikram Nair',     'vikram.nair@gmail.com',     '9876543214', 'hashed_pw_5',  '1990-08-15', 'Bangalore'),
('Deepika Joshi',   'deepika.joshi@gmail.com',   '9876543215', 'hashed_pw_6',  '1997-03-18', 'Pune'),
('Arjun Mehta',     'arjun.mehta@hotmail.com',   '9876543216', 'hashed_pw_7',  '1994-06-22', 'Chennai'),
('Kavya Iyer',      'kavya.iyer@gmail.com',      '9876543217', 'hashed_pw_8',  '1999-09-09', 'Kochi'),
('Manish Gupta',    'manish.gupta@gmail.com',    '9876543218', 'hashed_pw_9',  '1992-12-01', 'Kolkata'),
('Ritu Sinha',      'ritu.sinha@gmail.com',      '9876543219', 'hashed_pw_10', '1996-05-27', 'Jaipur');


-- ============================================================
-- 2. MOVIES
-- ============================================================
CREATE TABLE movies (
    movie_id      INT PRIMARY KEY AUTO_INCREMENT,
    title         VARCHAR(200) NOT NULL,
    genre         VARCHAR(100),
    language      VARCHAR(50),
    duration_min  INT,
    rating        DECIMAL(3,1),
    release_date  DATE,
    director      VARCHAR(150),
    description   TEXT,
    poster_url    VARCHAR(500)
);

INSERT INTO movies (title, genre, language, duration_min, rating, release_date, director, description, poster_url) VALUES
('Kalki 2898-AD',       'Sci-Fi/Action',   'Telugu',  181, 8.2, '2024-06-27', 'Nag Ashwin',       'A futuristic sci-fi epic set in 2898.',      'https://example.com/kalki.jpg'),
('Stree 2',             'Horror/Comedy',   'Hindi',   139, 8.8, '2024-08-15', 'Amar Kaushik',     'The spirit Stree returns to Chanderi.',      'https://example.com/stree2.jpg'),
('Fighter',             'Action',          'Hindi',   167, 6.5, '2024-01-25', 'Siddharth Anand',  'An Indian Air Force action thriller.',       'https://example.com/fighter.jpg'),
('Animal',              'Action/Drama',    'Hindi',   201, 7.8, '2023-12-01', 'Sandeep Reddy',    'A dark family drama with intense action.',   'https://example.com/animal.jpg'),
('Dunki',               'Drama/Comedy',    'Hindi',   161, 6.8, '2023-12-22', 'Rajkumar Hirani',  'Story of illegal immigration to UK.',        'https://example.com/dunki.jpg'),
('Pushpa 2',            'Action',          'Telugu',  192, 8.4, '2024-12-05', 'Sukumar',          'Pushpa Raj faces a ruthless cop.',           'https://example.com/pushpa2.jpg'),
('Devara',              'Action',          'Telugu',  176, 7.1, '2024-09-27', 'Koratala Siva',    'A fearless ruler of the sea.',               'https://example.com/devara.jpg'),
('Crew',                'Comedy/Thriller', 'Hindi',   135, 6.9, '2024-03-29', 'Rajesh Krishnan',  'Three flight attendants in big trouble.',    'https://example.com/crew.jpg'),
('Yodha',               'Action',          'Hindi',   130, 6.3, '2024-03-15', 'Sagar Ambre',      'A commandos mission at 35,000 feet.',        'https://example.com/yodha.jpg'),
('Munjya',              'Horror/Comedy',   'Hindi',   117, 7.4, '2024-06-07', 'Aditya Sarpotdar', 'A mischievous spirit from Konkan folklore.', 'https://example.com/munjya.jpg');


-- ============================================================
-- 3. THEATRES
-- ============================================================
CREATE TABLE theatres (
    theatre_id     INT PRIMARY KEY AUTO_INCREMENT,
    name           VARCHAR(200) NOT NULL,
    city           VARCHAR(100),
    address        VARCHAR(300),
    state          VARCHAR(100),
    pincode        VARCHAR(10),
    total_screens  INT,
    contact        VARCHAR(15)
);

INSERT INTO theatres (name, city, address, state, pincode, total_screens, contact) VALUES
('PVR Cinemas - Phoenix',        'Mumbai',     'Phoenix Mall, LBS Marg',          'Maharashtra',  '400070', 8,  '9000000001'),
('INOX - Garuda Mall',           'Bangalore',  'Garuda Mall, Magrath Road',        'Karnataka',    '560025', 6,  '9000000002'),
('Cinepolis - DLF Saket',        'Delhi',      'DLF Place, Saket',                 'Delhi',        '110017', 5,  '9000000003'),
('PVR - GVK One',                'Hyderabad',  'GVK One Mall, Banjara Hills',      'Telangana',    '500034', 7,  '9000000004'),
('SPI Sathyam Cinemas',          'Chennai',    'Sathyam Cinemas, Royapettah',      'Tamil Nadu',   '600014', 4,  '9000000005'),
('INOX - Prozone Mall',          'Coimbatore', 'Prozone Mall, Avinashi Road',      'Tamil Nadu',   '641014', 3,  '9000000006'),
('Carnival Cinemas',             'Pune',       'Seasons Mall, Hadapsar',           'Maharashtra',  '411028', 5,  '9000000007'),
('INOX - Quest Mall',            'Kolkata',    'Quest Mall, Park Street',          'West Bengal',  '700017', 6,  '9000000008'),
('Miraj Cinemas',                'Jaipur',     'World Trade Park, JLN Marg',       'Rajasthan',    '302017', 4,  '9000000009'),
('Fun Cinemas - Lulu Mall',      'Kochi',      'Lulu Mall, NH Bypass',             'Kerala',       '682024', 5,  '9000000010');


-- ============================================================
-- 4. SCREENS
-- ============================================================
CREATE TABLE screens (
    screen_id      INT PRIMARY KEY AUTO_INCREMENT,
    theatre_id     INT NOT NULL,
    screen_name    VARCHAR(50),
    total_seats    INT,
    screen_type    ENUM('2D', '3D', 'IMAX', '4DX', 'MX4D'),
    sound_system   VARCHAR(50),
    FOREIGN KEY (theatre_id) REFERENCES theatres(theatre_id)
);

INSERT INTO screens (theatre_id, screen_name, total_seats, screen_type, sound_system) VALUES
(1, 'Screen 1', 250, 'IMAX',  'Dolby Atmos'),
(1, 'Screen 2', 180, '3D',    'DTS-X'),
(2, 'Screen 1', 200, '2D',    'Dolby 5.1'),
(2, 'Screen 2', 220, '3D',    'Dolby 7.1'),
(3, 'Screen 1', 190, '4DX',   'Dolby Atmos'),
(4, 'Screen 1', 240, 'IMAX',  'Dolby Atmos'),
(4, 'Screen 2', 160, '2D',    'Dolby 5.1'),
(5, 'Screen 1', 300, 'MX4D',  'Auro 11.1'),
(6, 'Screen 1', 150, '2D',    'Dolby 5.1'),
(7, 'Screen 1', 200, '3D',    'DTS-X');


-- ============================================================
-- 5. SEATS
-- ============================================================
CREATE TABLE seats (
    seat_id      INT PRIMARY KEY AUTO_INCREMENT,
    screen_id    INT NOT NULL,
    seat_number  VARCHAR(10),
    row_label    CHAR(2),
    seat_type    ENUM('Regular', 'Premium', 'Recliner', 'Couple'),
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (screen_id) REFERENCES screens(screen_id)
);

INSERT INTO seats (screen_id, seat_number, row_label, seat_type, is_available) VALUES
(1, 'A1',  'A', 'Regular',  TRUE),
(1, 'A2',  'A', 'Regular',  TRUE),
(1, 'B1',  'B', 'Premium',  TRUE),
(1, 'B2',  'B', 'Premium',  FALSE),
(2, 'A1',  'A', 'Regular',  TRUE),
(2, 'C1',  'C', 'Recliner', TRUE),
(3, 'A1',  'A', 'Regular',  TRUE),
(3, 'D1',  'D', 'Couple',   TRUE),
(4, 'A1',  'A', 'Regular',  FALSE),
(5, 'A1',  'A', 'Premium',  TRUE);


-- ============================================================
-- 6. SHOWS
-- ============================================================
CREATE TABLE shows (
    show_id        INT PRIMARY KEY AUTO_INCREMENT,
    movie_id       INT NOT NULL,
    screen_id      INT NOT NULL,
    show_date      DATE NOT NULL,
    show_time      TIME NOT NULL,
    language       VARCHAR(50),
    format         ENUM('2D', '3D', 'IMAX', '4DX'),
    price_regular  DECIMAL(8,2),
    price_premium  DECIMAL(8,2),
    FOREIGN KEY (movie_id)  REFERENCES movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES screens(screen_id)
);

INSERT INTO shows (movie_id, screen_id, show_date, show_time, language, format, price_regular, price_premium) VALUES
(1, 1,  '2025-01-15', '10:00:00', 'Telugu', 'IMAX', 350.00, 550.00),
(2, 2,  '2025-01-15', '13:00:00', 'Hindi',  '3D',   250.00, 400.00),
(3, 3,  '2025-01-16', '09:30:00', 'Hindi',  '2D',   200.00, 320.00),
(4, 4,  '2025-01-16', '18:00:00', 'Hindi',  '3D',   270.00, 430.00),
(5, 5,  '2025-01-17', '21:00:00', 'Hindi',  '4DX',  400.00, 600.00),
(6, 6,  '2025-01-18', '11:00:00', 'Telugu', 'IMAX', 380.00, 580.00),
(7, 7,  '2025-01-18', '14:30:00', 'Telugu', '2D',   220.00, 360.00),
(8, 8,  '2025-01-19', '16:00:00', 'Hindi',  '3D',   300.00, 450.00),
(9, 9,  '2025-01-20', '19:30:00', 'Hindi',  '2D',   180.00, 300.00),
(10,10, '2025-01-21', '22:00:00', 'Hindi',  '3D',   260.00, 410.00);


-- ============================================================
-- 7. BOOKINGS
-- ============================================================
CREATE TABLE bookings (
    booking_id     INT PRIMARY KEY AUTO_INCREMENT,
    user_id        INT NOT NULL,
    show_id        INT NOT NULL,
    booking_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount   DECIMAL(10,2),
    status         ENUM('CONFIRMED', 'CANCELLED', 'PENDING') DEFAULT 'PENDING',
    payment_method VARCHAR(50),
    num_seats      INT,
    coupon_code    VARCHAR(20),
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (show_id) REFERENCES shows(show_id)
);

INSERT INTO bookings (user_id, show_id, total_amount, status, payment_method, num_seats, coupon_code) VALUES
(1,  1,  700.00,  'CONFIRMED', 'UPI',         2, 'SAVE10'),
(2,  2,  500.00,  'CONFIRMED', 'Credit Card', 2, NULL),
(3,  3,  400.00,  'CONFIRMED', 'Debit Card',  2, 'FIRST50'),
(4,  4,  270.00,  'CANCELLED', 'Wallet',      1, NULL),
(5,  5,  800.00,  'CONFIRMED', 'UPI',         2, 'BMS20'),
(6,  6,  380.00,  'PENDING',   'Net Banking', 1, NULL),
(7,  7,  660.00,  'CONFIRMED', 'UPI',         3, NULL),
(8,  8,  900.00,  'CONFIRMED', 'Credit Card', 3, 'WEEKEND15'),
(9,  9,  360.00,  'CONFIRMED', 'Wallet',      2, NULL),
(10, 10, 520.00,  'CONFIRMED', 'UPI',         2, 'MOVIE10');


-- ============================================================
-- 8. BOOKING_SEATS (Junction: Booking <-> Seat)
-- ============================================================
CREATE TABLE booking_seats (
    bs_id       INT PRIMARY KEY AUTO_INCREMENT,
    booking_id  INT NOT NULL,
    seat_id     INT NOT NULL,
    price_paid  DECIMAL(8,2),
    seat_status ENUM('BOOKED', 'CANCELLED', 'AVAILABLE') DEFAULT 'BOOKED',
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (seat_id)    REFERENCES seats(seat_id)
);

INSERT INTO booking_seats (booking_id, seat_id, price_paid, seat_status) VALUES
(1,  1,  350.00, 'BOOKED'),
(1,  2,  350.00, 'BOOKED'),
(2,  5,  250.00, 'BOOKED'),
(2,  6,  250.00, 'BOOKED'),
(3,  7,  200.00, 'BOOKED'),
(3,  8,  200.00, 'BOOKED'),
(4,  9,  270.00, 'CANCELLED'),
(5,  3,  400.00, 'BOOKED'),
(6,  10, 380.00, 'BOOKED'),
(7,  1,  220.00, 'BOOKED');


-- ============================================================
-- 9. PAYMENTS
-- ============================================================
CREATE TABLE payments (
    payment_id     INT PRIMARY KEY AUTO_INCREMENT,
    booking_id     INT NOT NULL,
    amount         DECIMAL(10,2),
    payment_mode   VARCHAR(50),
    transaction_id VARCHAR(100) UNIQUE,
    status         ENUM('SUCCESS', 'FAILED', 'REFUNDED', 'PENDING'),
    paid_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    gateway        VARCHAR(50),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

INSERT INTO payments (booking_id, amount, payment_mode, transaction_id, status, gateway) VALUES
(1,  700.00, 'UPI',         'TXN001BMS2025', 'SUCCESS',  'Razorpay'),
(2,  500.00, 'Credit Card', 'TXN002BMS2025', 'SUCCESS',  'PayU'),
(3,  400.00, 'Debit Card',  'TXN003BMS2025', 'SUCCESS',  'Stripe'),
(4,  270.00, 'Wallet',      'TXN004BMS2025', 'REFUNDED', 'Razorpay'),
(5,  800.00, 'UPI',         'TXN005BMS2025', 'SUCCESS',  'Razorpay'),
(6,  380.00, 'Net Banking', 'TXN006BMS2025', 'PENDING',  'HDFC Pay'),
(7,  660.00, 'UPI',         'TXN007BMS2025', 'SUCCESS',  'Google Pay'),
(8,  900.00, 'Credit Card', 'TXN008BMS2025', 'SUCCESS',  'PayU'),
(9,  360.00, 'Wallet',      'TXN009BMS2025', 'SUCCESS',  'Paytm'),
(10, 520.00, 'UPI',         'TXN010BMS2025', 'SUCCESS',  'PhonePe');


-- ============================================================
-- SAMPLE QUERIES
-- ============================================================

-- 1. All bookings by a specific user with movie & theatre details
SELECT b.booking_id, u.name, m.title, t.name AS theatre, s.show_date, s.show_time,
       b.total_amount, b.status
FROM bookings b
JOIN users u     ON b.user_id = u.user_id
JOIN shows s     ON b.show_id = s.show_id
JOIN movies m    ON s.movie_id = m.movie_id
JOIN screens sc  ON s.screen_id = sc.screen_id
JOIN theatres t  ON sc.theatre_id = t.theatre_id
WHERE u.user_id = 1;

-- 2. Available shows for a movie today
SELECT s.show_id, s.show_date, s.show_time, s.format,
       t.name AS theatre, sc.screen_name, s.price_regular
FROM shows s
JOIN screens sc ON s.screen_id = sc.screen_id
JOIN theatres t ON sc.theatre_id = t.theatre_id
WHERE s.movie_id = 2
  AND s.show_date = CURDATE();

-- 3. Total revenue per movie
SELECT m.title, SUM(p.amount) AS total_revenue, COUNT(b.booking_id) AS total_bookings
FROM payments p
JOIN bookings b ON p.booking_id = b.booking_id
JOIN shows s    ON b.show_id = s.show_id
JOIN movies m   ON s.movie_id = m.movie_id
WHERE p.status = 'SUCCESS'
GROUP BY m.movie_id
ORDER BY total_revenue DESC;

-- 4. Seats booked per show
SELECT sh.show_id, m.title, sh.show_date, sh.show_time,
       COUNT(bs.bs_id) AS seats_booked
FROM shows sh
JOIN movies m       ON sh.movie_id = m.movie_id
LEFT JOIN bookings b ON sh.show_id = b.show_id
LEFT JOIN booking_seats bs ON b.booking_id = bs.booking_id AND bs.seat_status = 'BOOKED'
GROUP BY sh.show_id;
