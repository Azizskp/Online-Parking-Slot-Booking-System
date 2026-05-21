package com.parking.servlet;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/BookSlotServlet")
public class BookSlotServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("user_id");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int slotId = Integer.parseInt(request.getParameter("slot_id"));
        String vehicleNumber = request.getParameter("vehicle_number");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/parking_system", "root", "");

            // CHECK if already booked
            String checkSql = "SELECT * FROM bookings WHERE slot_id=? AND booking_date=CURDATE() AND status='active'";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setInt(1, slotId);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                response.sendRedirect("dashboard.jsp?error=Slot already booked!");
                return;
            }

            // ✅ INSERT booking with REAL TIME (FIXED)
            String sql = "INSERT INTO bookings (user_id, slot_id, booking_date, start_time, vehicle_number, status) VALUES (?, ?, CURDATE(), NOW(), ?, 'active')";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, userId);
            ps.setInt(2, slotId);
            ps.setString(3, vehicleNumber);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("dashboard.jsp?success=Slot booked successfully!");
            } else {
                response.sendRedirect("dashboard.jsp?error=Booking failed!");
            }

            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=" + e.getMessage());
        }
    }
}