package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.net.URLEncoder;

import com.dao.UserDAO;
import com.model.User;

@WebServlet("/UserRegistrationController")
public class UserRegistrationController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String fullname = request.getParameter("fullname");
		int age = Integer.parseInt(request.getParameter("age"));
		long mobile = Long.parseLong(request.getParameter("mobile"));
		String username = request.getParameter("username");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		int constid = Integer.parseInt(request.getParameter("constid"));
		User u = new User();
		u.setFullname(fullname);
		u.setPassword(password);
		u.setUsername(username);
		u.setAge(age);
		u.setEmail(email);
		u.setMobile(mobile);
         u.setConstid(constid);
         
         System.out.println(u+" userrrr ");
		UserDAO ud = new UserDAO();

		// ✅ Check if user already exists
		if (ud.selectUser(u) != null) {
			// User already registered
			response.sendRedirect("UserRegistration.jsp?already=true");
		} else {
			// Try to insert new user
			boolean status = ud.insertUser(u);

			if (status) {
				// Registration success
				response.sendRedirect("UserRegistration.jsp?success=true&username=" + URLEncoder.encode(username, "UTF-8"));
			} else {
				// Registration failed due to DB or unknown error
				request.setAttribute("Error", "Registration Failed");
				RequestDispatcher rd = request.getRequestDispatcher("UserRegistration.jsp");
				rd.forward(request, response);
			}
		}
	}
}
