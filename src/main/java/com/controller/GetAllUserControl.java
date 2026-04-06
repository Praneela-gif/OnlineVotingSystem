package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.dao.UserDAO;
import com.model.User;

@WebServlet("/GetAllUserControl")
public class GetAllUserControl extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		UserDAO dao = new UserDAO();
        List<User> allUsers = dao.getAllUsers();

        request.setAttribute("userList", allUsers); 
        RequestDispatcher rd = request.getRequestDispatcher("getAllUsers.jsp");
        rd.forward(request, response);
	}

}
