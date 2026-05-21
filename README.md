# 🚗 Online Parking Slot Booking System

A web-based parking management system developed using Java Servlets, JSP, JDBC, and MySQL.  
The system allows users to register, login, view parking slots, book slots, and calculate parking cost in real time.

---

## 📌 Features

- User Registration and Login
- Session Management
- Dynamic Parking Slot Display
- Slot Booking System
- Double Booking Prevention
- Booking Cancellation
- Real-Time Timer
- Dynamic Cost Calculation
- Responsive User Interface

---

## 🛠️ Technologies Used

### Frontend
- HTML
- CSS
- JSP
- JavaScript

### Backend
- Java Servlets

### Database
- MySQL

### Connectivity
- JDBC

### Server
- Apache Tomcat

---

## 🏗️ System Architecture

The project follows MVC (Model-View-Controller) architecture:

- **View** → JSP Pages
- **Controller** → Java Servlets
- **Model** → MySQL Database using JDBC

---

## 📂 Project Structure

```text
ParkingSystem/
│
├── index.jsp
├── login.jsp
├── register.jsp
├── dashboard.jsp
│
└── WEB-INF
    ├── web.xml
    ├── classes
    │   └── com
    │       └── parking
    │           └── servlet
    │               ├── RegisterServlet.java
    │               ├── LoginServlet.java
    │               ├── BookSlotServlet.java
    │               ├── CancelBookingServlet.java
    │               └── LogoutServlet.java
    │
    └── lib
        └── mysql-connector-j-9.6.0.jar

---

## 🗄️ Database Tables

### users
- id
- name
- email
- password
- phone

### parking_slots
- slot_id
- slot_number

### bookings
- booking_id
- user_id
- slot_id
- booking_date
- start_time
- end_time
- total_cost
- vehicle_number
- status

---

## ⚙️ Setup Instructions

### 1. Clone Repository

```bash
git clone https://github.com/yourusername/Online-Parking-Slot-Booking-System.git
```

### 2. Configure Database

Create database:

```sql
CREATE DATABASE parking_system;
```

Import tables into MySQL.

---

### 3. Add MySQL Connector

Place:

```text
mysql-connector-j-9.6.0.jar
```

inside:

```text
WEB-INF/lib/
```

and Tomcat lib folder.

---

### 4. Deploy Project

Copy project into:

```text
Apache Tomcat/webapps/
```

Start Tomcat server.

---

### 5. Run Project

Open browser:

```text
http://localhost:8080/ParkingSystem
```

---

## 📸 Screenshots

- Login Page
- Registration Page
- Dashboard
- Slot Booking
- Timer and Cost Calculation

(Add screenshots here)

---

## 🚀 Future Enhancements

- Online Payment Integration
- Admin Dashboard
- Mobile Application
- Email/SMS Notifications
- Parking Analytics

---

## 📖 Conclusion

The Online Parking Slot Booking System improves parking management by automating slot booking, tracking parking duration, and calculating cost dynamically. It reduces manual effort and prevents booking conflicts.

---

## 👨‍💻 Developed By

Aziz  
B.E Computer Science Engineering  
BIET Davangere
