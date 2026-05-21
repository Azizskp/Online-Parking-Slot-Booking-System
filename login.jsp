<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<title>Login - Parking System</title>
<meta charset="UTF-8">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url("images/bg.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

.container {
    max-width: 400px;
    margin: 100px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
}

input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
}

button {
    width: 100%;
    padding: 12px;
    background: #667eea;
    color: white;
    border: none;
}
.home-btn {
    position: absolute;
    top: 20px;
    right: 20px;
    background: #667eea;
    color: white;
    padding: 10px 15px;
    border-radius: 5px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.home-btn:hover {
    background: #4c51bf;
}
.toast {
    position: fixed;
    top: 20px;
    right: 20px;
    background: #dc3545;
    color: white;
    padding: 15px;
    display: none;
}
</style>
</head>

<body>
<a href="index.jsp" class="home-btn">
    <i class="fa-solid fa-house"></i> Home
</a>
<div id="toast" class="toast"></div>

<div class="container">
    <h2><i class="fa-solid fa-right-to-bracket"></i> Login</h2>

    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="📧 Email Address" required>
        <input type="password" name="password" placeholder="🔒 Password" required>
        <button type="submit"><i class="fa-solid fa-lock"></i> Login</button>
    </form>

    <p style="text-align:center;">
        <a href="register.jsp">Create Account</a>
    </p>
</div>

<script>
function showToast(msg){
    let t=document.getElementById("toast");
    t.innerText=msg;
    t.style.display="block";
    setTimeout(()=>t.style.display="none",3000);
}
</script>

<% if(error!=null){ %>
<script>showToast("<%= error %>")</script>
<% } %>

</body>
</html>