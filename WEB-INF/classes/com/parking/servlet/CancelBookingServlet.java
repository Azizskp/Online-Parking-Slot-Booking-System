package com.parking.servlet;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("user_id");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int bookingId = Integer.parseInt(request.getParameter("booking_id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/parking_system", "root", "");

           String sql = "UPDATE bookings SET status='cancelled', end_time=NOW(), total_cost = TIMESTAMPDIFF(SECOND, start_time, NOW())/3600 * 50 WHERE booking_id=? AND user_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, bookingId);
            ps.setInt(2, userId);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("dashboard.jsp?success=Booking cancelled!");
            } else {
                response.sendRedirect("dashboard.jsp?error=Cancel failed!");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=" + e.getMessage());
        }
    }
}