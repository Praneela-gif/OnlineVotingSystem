package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.CandidateDAO;
import com.model.Candidate;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ShowAllCandidates
 */
@WebServlet("/GetAllCandidatesControl")
public class GetAllCandidateControl extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public GetAllCandidateControl() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC");
		CandidateDAO cdao=new CandidateDAO();
		List<Candidate> canditList=cdao.getAllCandidates();
		System.out.println(canditList);
		request.setAttribute("canditList", canditList);
		RequestDispatcher rd = request.getRequestDispatcher("GetAllCandidates.jsp");
		rd.forward(request, response);
		
		
	}

}
