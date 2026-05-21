<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
if(session.getAttribute("user_id") == null) {
    response.sendRedirect("login.jsp");
    return;
}

String userName = (String) session.getAttribute("user_name");
String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>
<meta charset="UTF-8">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body { font-family: Arial; margin: 0; background: linear-gradient(135deg, #667eea, #764ba2); }
.container { padding: 20px; }

.header {
    background: white; padding: 20px; border-radius: 10px;
    display: flex; justify-content: space-between; align-items: center;
}

.nav-btn, .logout {
    color: white; padding: 10px 15px;
    border-radius: 5px; text-decoration: none;
}

.nav-btn { background: #667eea; margin-right: 10px; }
.logout { background: red; }

.slots {
    margin-top: 30px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px,1fr));
    gap: 20px;
}

.card {
    background: linear-gradient(rgba(255,255,255,0.9), rgba(255,255,255,0.9)),
                url("images/bg0.png");
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
    padding: 20px;
    border-radius: 10px;
    text-align: center;
    transition: 0.3s;
}

.card:hover { transform: scale(1.05); }

.available { border: 3px solid green; }
.booked { border: 3px solid red; opacity: 0.7; }

.btn {
    margin-top: 10px; padding: 8px 15px;
    background: green; color: white;
    border: none; border-radius: 5px;
}

.table-box {
    margin-top: 40px;
    background: white; padding: 20px;
    border-radius: 10px;
}

table { width: 100%; border-collapse: collapse; }

th, td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

th { background: #667eea; color: white; }

.cancel {
    background: red; color: white;
    padding: 5px 10px; border-radius: 5px;
    text-decoration: none;
}

.toast {
    position: fixed; top: 20px; right: 20px;
    padding: 15px; display: none; color: white;
}
.success { background: green; }
.error { background: red; }
</style>
</head>

<body>

<div id="toast" class="toast"></div>

<div class="container">

<div class="header">
    <h2><i class="fa-solid fa-user"></i> Welcome, <%= userName %></h2>
    <div>
        <a href="index.jsp" class="nav-btn"><i class="fa-solid fa-house"></i> Home</a>
        <a href="LogoutServlet" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </div>
</div>

<h3 style="color:white;">Available Slots</h3>

<div class="slots">

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/parking_system","root","");

    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM parking_slots");

    while(rs.next()) {
        int id = rs.getInt("slot_id");
        String num = rs.getString("slot_number");

        PreparedStatement ps = conn.prepareStatement(
        "SELECT * FROM bookings WHERE slot_id=? AND booking_date=CURDATE() AND status='active'");
        ps.setInt(1,id);
        ResultSet rs2 = ps.executeQuery();

        boolean booked = rs2.next();
%>

<div class="card <%= booked ? "booked" : "available" %>">
    <h2><i class="fa-solid fa-car"></i> Slot <%= num %></h2>

    <p><b><i class="fa-solid fa-indian-rupee-sign"></i> Price:</b> ₹50/hr</p>

    <p>
    <span style="background:<%= booked ? "red" : "green" %>; color:white; padding:5px 10px;">
    <%= booked ? "Booked" : "Available" %>
    </span>
    </p>

    <% if(!booked) { %>
    <button class="btn" onclick="book(<%= id %>)">Book</button>
    <% } else { %>
    <button class="btn">Booked</button>
    <% } %>
</div>

<%
    }
    conn.close();
} catch(Exception e) { out.println(e); }
%>

</div>

<div class="table-box">
<h3>My Bookings</h3>

<table>
<tr>
<th>Slot</th>
<th>Start</th>
<th>End</th>
<th>Time</th>
<th>Cost</th>
<th>Vehicle</th>
<th>Action</th>
</tr>

<%
try {
    int userId = (int)session.getAttribute("user_id");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/parking_system","root","");

    PreparedStatement ps = conn.prepareStatement(
    "SELECT b.*, p.slot_number FROM bookings b JOIN parking_slots p ON b.slot_id=p.slot_id WHERE user_id=?");
    ps.setInt(1,userId);

    ResultSet rs = ps.executeQuery();

    while(rs.next()) {
%>

<tr>
<td><%= rs.getString("slot_number") %></td>
<td><%= rs.getTime("start_time") %></td>

<td>
<%= rs.getTime("end_time") == null ? "-" : rs.getTime("end_time") %>
</td>

<td id="time_<%= rs.getInt("booking_id") %>">--</td>

<td id="cost_<%= rs.getInt("booking_id") %>">
<%= rs.getDouble("total_cost") == 0 ? "Running..." : rs.getDouble("total_cost") %>
</td>

<td><%= rs.getString("vehicle_number") %></td>

<td>
<% if(rs.getString("status").equals("active")) { %>
<a class="cancel" href="CancelBookingServlet?booking_id=<%= rs.getInt("booking_id") %>">Cancel</a>
<% } else { %>
Completed
<% } %>
</td>
</tr>

<%
    }
    conn.close();
} catch(Exception e) { out.println(e); }
%>

</table>
</div>

</div>

<script>
function book(id){
    var v = prompt("Enter vehicle number:");
    if(v){
        window.location = "BookSlotServlet?slot_id="+id+"&vehicle_number="+v;
    }
}

// ✅ FIXED TIMER
function updateTimers(){
    document.querySelectorAll("[id^='time_']").forEach(el=>{
        let id = el.id.split("_")[1];
        let row = el.parentElement;

        let startTime = row.children[1].innerText;
        let endTime = row.children[2].innerText;

        let today = new Date().toISOString().split('T')[0];
        let start = new Date(today+"T"+startTime);

        let end = (endTime === "-") ? new Date() : new Date(today+"T"+endTime);

        let diff = Math.floor((end-start)/1000);

        let h=Math.floor(diff/3600);
        let m=Math.floor((diff%3600)/60);
        let s=diff%60;

        el.innerText = h+"h "+m+"m "+s+"s";

        let cost=(diff/3600)*50;
        let costCell=document.getElementById("cost_"+id);

        if(costCell.innerText==="Running..."){
            costCell.innerText=cost.toFixed(2);
        }
    });
}

setInterval(updateTimers,1000);
updateTimers();

function showToast(msg,type){
    let t=document.getElementById("toast");
    t.innerText=msg;
    t.className="toast "+type;
    t.style.display="block";
    setTimeout(()=>t.style.display="none",3000);
}
</script>

<% if(success!=null){ %>
<script>showToast("<%= success %>","success")</script>
<% } %>

<% if(error!=null){ %>
<script>showToast("<%= error %>","error")</script>
<% } %>

</body>
</html>