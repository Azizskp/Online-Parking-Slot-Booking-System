<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Parking System</title>
    <meta charset="UTF-8">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
    font-family: Arial;
    margin: 0;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                 url("images/bg.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    color: rgb(14, 13, 13);
}

        .container {
            text-align: center;
            padding: 40px;
        }

        .header {
            background: rgb(236, 229, 229);
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
        }

        .btn {
            padding: 12px 25px;
            margin: 10px;
            border-radius: 5px;
            text-decoration: none;
            color: rgb(14, 13, 13);
            background: #667eea;
            transition: 0.3s;
        }

        .btn:hover {
            background: #5a67d8;
            transform: scale(1.05);
        }

        .features {
            margin-top: 30px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .card {
            background: rgb(240, 233, 233);
            padding: 20px;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .icon {
            font-size: 30px;
            margin-bottom: 10px;
            color: #667eea;
        }

        h3 {
            margin: 10px 0;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1><i class="fa-solid fa-car"></i> Online Parking Slot Booking System</h1>
        <p>Book your parking slot easily and quickly!</p>
    </div>

    <div>
        <a href="login.jsp" class="btn">
            <i class="fa-solid fa-right-to-bracket"></i> Login
        </a>

        <a href="register.jsp" class="btn">
            <i class="fa-solid fa-user-plus"></i> Register
        </a>
    </div>

    <div class="features">

        <div class="card" onclick="goToDashboard()">
            <div class="icon"><i class="fa-solid fa-chart-column"></i></div>
            <h3>View Slots</h3>
            <p>See available parking slots</p>
        </div>

        <div class="card" onclick="goToDashboard()">
            <div class="icon"><i class="fa-solid fa-car"></i></div>
            <h3>Book Slot</h3>
            <p>Book your parking instantly</p>
        </div>

        <div class="card" onclick="goToDashboard()">
            <div class="icon"><i class="fa-solid fa-file"></i></div>
            <h3>My Bookings</h3>
            <p>Check your bookings</p>
        </div>

        <div class="card" onclick="goToDashboard()">
            <div class="icon"><i class="fa-solid fa-xmark"></i></div>
            <h3>Cancel Booking</h3>
            <p>Cancel anytime</p>
        </div>

        <div class="card" onclick="goToDashboard()">
            <div class="icon"><i class="fa-solid fa-clock"></i></div>
            <h3>24/7 Access</h3>
            <p>Available anytime</p>
        </div>

    </div>

</div>

<script>
function isLoggedIn() {
    return <%= (session.getAttribute("user_id") != null) ? "true" : "false" %>;
}

function goToDashboard() {
    if(isLoggedIn()){
        window.location.href = "dashboard.jsp";
    } else {
        window.location.href = "login.jsp";
    }
}
</script>

</body>
</html>