# KN Cineplex – Online Movie Booking System

## Project Overview

KN Cineplex is a web-based movie booking system developed as a final-year university project. The project aims to improve the traditional cinema booking process by providing customers with an online platform to browse movies, check showtimes, select seats and book movie tickets.

The system includes separate customer, admin and staff functions. Customers can manage their bookings and submit payment screenshots, while administrators and staff can manage movie information, showtimes, bookings and payment records.

The website was developed using HTML, CSS, JavaScript, PHP and MySQL, covering front-end development, back-end development and database implementation.

---

## Project Objectives

- Develop a user-friendly online movie booking platform.
- Allow customers to browse movies, check showtimes and select available seats.
- Provide a convenient online ticket booking and payment submission process.
- Help administrators manage movies, showtimes, customer bookings and payment records.
- Store and manage customer, movie, booking and payment information using a MySQL database.
- Reduce manual work and improve booking management and customer service.

---

## Technologies Used

**Front End**
- HTML
- CSS
- JavaScript

**Back End**
- PHP
- MySQL

**Development Tools**
- XAMPP
- phpMyAdmin
- Visual Studio Code

---

## Main Features

### Customer

- Register and log in to an account.
- Browse and search for movies.
- Filter available movies.
- View movie details and showtimes.
- Check available seats.
- Select seats and book movie tickets.
- Choose a payment method.
- Upload payment screenshots.
- View booking details and booking information.
- Submit feedback.

### Admin

- Manage movie information.
- Manage genres and movie details.
- Manage theatre information.
- Manage movie showtimes.
- Generate showtimes for the next 30 days across three theatres.
- Manage customer bookings.
- View and verify payment submissions.
- Manage staff accounts.
- View booking reports.

### Staff

- Log in to the staff account.
- View customer booking information.
- Check submitted payment screenshots.
- Verify customer payments.
- Manage booking information.

---

## Database Design

The project uses MySQL to store and manage the information required by the online booking system.

The `KN_Cineplex` database consists of 19 tables:

| Database Area | Tables |
|---|---|
| Movie Information | Movie, Genre, Director |
| Movie Cast | Cast, CastRole, MovieCast |
| Theatre and Seats | Theatre, Seat, SeatType |
| Showtimes | Showtime |
| Customer and Booking | Customer, Booking, BookingSeat |
| Payment | Payment, PaymentMethod |
| Feedback | Feedback |
| Staff Management | StaffMember, Role, StaffMember_Booking |

The database uses primary keys and foreign keys to establish relationships between tables and maintain data integrity.

---

## ER Diagram

![Uploading image.png…](ER_Diagram.png)

---

## Detailed Class Diagram

![Uploading image.png…](Detailed_Class_Diagram.png)

---

## Database & SQL Implementation

SQL was used to create and manage the database structure and its relationships.

The implementation includes:

- Creating the `KN_Cineplex` database.
- Creating 19 database tables.
- Defining primary keys and foreign keys.
- Establishing relationships between related tables.
- Inserting sample data into the database.
- Applying constraints to maintain data integrity.
- Managing movie, genre, director and cast information.
- Organising theatre, seat and showtime information.
- Connecting customer bookings with showtimes and selected seats.
- Managing payment methods and payment records.
- Storing customer feedback and staff information.
- Generating sample seat and showtime records.

---

## Development Methodology and Testing

Agile methodology was used during the development process to support continuous improvements and testing.

The project involved:

- Requirements analysis for customers, administrators and staff.
- System design using diagrams and database planning.
- User interface design using Figma.
- Front-end and back-end implementation.
- Database creation and connectivity.
- Session management and user authentication.
- Functional and usability testing.

System functions such as login, seat selection, movie booking, payment upload and management features were tested to check that they worked as expected.

---

## Project Screenshots

The following screenshots demonstrate the website interface and selected system functions.

### Customer Homepage

![Customer Homepage](customer_interface.jpg)

### Movies Page

![Movie Details](movies.png)

### Showtimes

![Seat Selection](seat_and_showtime.png)

### Booking Process

![Booking](payment.png)

### Admin Dashboard

![Admin Dashboard](admin_dashboard.png)

### Staff Dashboard

![Staff Dashboard](staff_dashboard.png)

---

## Limitations / Future Improvements

- Integration with an online payment gateway.
- Additional cinema branches.
- Promotions and discount features.

---

## Project Information

**Project:** KN Cineplex – Online Movie Booking System

**Project Type:** Final-Year University Project

**Development Areas:** Front-End Development, Back-End Development and Database Design

**Development Methodology:** Agile

**Technologies:** HTML, CSS, JavaScript, PHP and MySQL

---

## Source Code

The source code is not included in this public repository. This repository is intended to showcase the project overview, main features, database structure, development process and website screenshots.

## Developed By

- **NWE NWE TIN WIN**
- Project: KN Cineplex – Online Movie Booking System
- Tools Used: HTML, CSS, JavaScript, PHP, MySQL, Visual Studio Code, XAMPP and phpMyAdmin.

---

## License

This project is developed for academic and portfolio purposes. No open-source license has been applied to this repository. All rights are reserved by the developer.
