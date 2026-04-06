package com.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/adminLoginControl")
public class adminLoginControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String adminName = request.getParameter("adminName");
        String adminPassword = request.getParameter("adminPassword");

        // Hardcoded admin credentials - replace with DB check if needed
        boolean isValidAdmin = 
            ("Admin1".equals(adminName) && "Admin@123".equals(adminPassword)) ||
            ("Admin2".equals(adminName) && "Admin@456".equals(adminPassword)) ||
            ("Admin3".equals(adminName) && "Admin@789".equals(adminPassword));

        if (isValidAdmin) {
            HttpSession session = request.getSession();
            session.setAttribute("adminname", adminName); // Optional: to show admin name in dashboard
            RequestDispatcher rd = request.getRequestDispatcher("adminDashboard.jsp");
            rd.forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Invalid admin credentials.");
            RequestDispatcher rd = request.getRequestDispatcher("adminLogin.jsp");
            rd.forward(request, response);
        }
    }
}
