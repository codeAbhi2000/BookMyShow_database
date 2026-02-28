# BookMyShow Database Schema

## Overview
This repository contains the database schema and sample data for a simplified version of a movie ticket booking system similar to BookMyShow. The schema is designed to efficiently handle users, movies, theatres, screens, seats, shows, bookings, and payments.

## Entity-Relationship Diagram (ERD)
An ER Diagram representing the database architecture is provided below:

![ER Diagram](./ER.png)

## Database Entities (Tables)

### 1. `users`
Stores all the registered users on the platform.
- **Primary Key:** `user_id`
- **Fields:** `name`, `email`, `phone`, `password_hash`, `dob`, `city`, `created_at`

### 2. `movies`
Stores details about the movies available for booking.
- **Primary Key:** `movie_id`
- **Fields:** `title`, `genre`, `language`, `duration_min`, `rating`, `release_date`, `director`, `description`, `poster_url`

### 3. `theatres`
Stores details about the cinema theatres where movies are exhibited.
- **Primary Key:** `theatre_id`
- **Fields:** `name`, `city`, `address`, `state`, `pincode`, `total_screens`, `contact`

### 4. `screens`
Represents the individual screens (auditoriums/halls) inside a theatre building.
- **Primary Key:** `screen_id`
- **Foreign Key:** `theatre_id` (References `theatres`)
- **Fields:** `screen_name`, `total_seats`, `screen_type`, `sound_system`

### 5. `seats`
Stores all individual seats inside a specific screen, defining their type and location.
- **Primary Key:** `seat_id`
- **Foreign Key:** `screen_id` (References `screens`)
- **Fields:** `seat_number`, `row_label`, `seat_type`, `is_available`

### 6. `shows`
Represents movie showtimes. A specific movie playing on a specific screen at a given date and time.
- **Primary Key:** `show_id`
- **Foreign Keys:**
  - `movie_id` (References `movies`)
  - `screen_id` (References `screens`)
- **Fields:** `show_date`, `show_time`, `language`, `format`, `price_regular`, `price_premium`

### 7. `bookings`
Stores user ticket booking transactions for specific shows.
- **Primary Key:** `booking_id`
- **Foreign Keys:**
  - `user_id` (References `users`)
  - `show_id` (References `shows`)
- **Fields:** `booking_date`, `total_amount`, `status`, `payment_method`, `num_seats`, `coupon_code`, `created_at`

### 8. `booking_seats`
A junction table mapping bookings to the specific seats booked, acting as a line-item for the booked seats.
- **Primary Key:** `bs_id`
- **Foreign Keys:**
  - `booking_id` (References `bookings`)
  - `seat_id` (References `seats`)
- **Fields:** `price_paid`, `seat_status`

### 9. `payments`
Tracks payment transactions made against bookings through various gateways.
- **Primary Key:** `payment_id`
- **Foreign Key:** `booking_id` (References `bookings`)
- **Fields:** `amount`, `payment_mode`, `transaction_id`, `status`, `paid_at`, `gateway`

## Key Relationships
- **Theatre & Screens:** A `theatre` has **many** `screens`. (1:N)
- **Screen & Seats:** A `screen` has **many** `seats`. (1:N)
- **Movie & Shows:** A `movie` can have **many** `shows`. (1:N)
- **Screen & Shows:** A `screen` can host **many** `shows`. (1:N)
- **User & Bookings:** A `user` can make **many** `bookings`. (1:N)
- **Show & Bookings:** A `show` can have **many** `bookings`. (1:N)
- **Booking & Seats (Booking_Seats):** A `booking` consists of **many** `seats`, and a `seat` can be part of **many** `bookings` over time (handled via the `booking_seats` junction table). (M:N)
- **Booking & Payments:** A `booking` covers a `payment` transaction. (1:1 / 1:N depending on payment attempts)

## Example Queries Included
The `bookmyshow_database.sql` script also includes useful queries for retrieving the following reports:
1. Detailed user bookings along with movie and theatre details.
2. Available shows for a specific movie on a given day alongside ticket prices.
3. Total revenue generated per movie based on successful payments.
4. Total count of seats booked per specific show.

---
**Getting Started:** To set up the database locally, simply execute the `bookmyshow_database.sql` script in your MySQL environment.
