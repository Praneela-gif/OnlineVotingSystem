package com.controller;

import java.io.IOException;
import java.net.URLEncoder;

import com.dao.CandidateDAO;
import com.model.Candidate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/candidateRegisterControl")
public class candidateRegisterControl extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String fullname = request.getParameter("fullname");
		long mobile = Long.parseLong(request.getParameter("mobile"));
		String partyname = request.getParameter("partyname");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		int constid=Integer.parseInt(request.getParameter("constid"));
        Candidate c = new Candidate();
		c.setCname(fullname);
		c.setMobile(mobile);
		c.setPartyname(partyname);
		c.setEmail(email);
		c.setPassword(password);
		c.setConstid(constid);
		System.out.println("cccccccccccccc");
        CandidateDAO cdao = new CandidateDAO();
		boolean status = cdao.insertCandidate(c);
			if (status) {
				// Redirect to AdminDashboard.jsp after successful registration
				response.sendRedirect("adminDashboard.jsp?success=true&cname=" + URLEncoder.encode(fullname, "UTF-8"));
			} else {
				// Registration failed
				response.sendRedirect("candidateRegister.jsp?error=true");
			}
		}
	}

