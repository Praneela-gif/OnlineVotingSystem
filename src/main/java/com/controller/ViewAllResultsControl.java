package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.dao.CandidateDAO;
import com.dao.ConstituencyDAO;
import com.model.Candidate;
import com.model.Constituency;

@WebServlet("/ViewAllResultsControl")
public class ViewAllResultsControl extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public ViewAllResultsControl() {
		super();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String constidParam = request.getParameter("constid");
	    CandidateDAO cdao = new CandidateDAO();
	    List<Candidate> candidates = null;

	    // ✅ Fetch constituencies for dropdown
	    ConstituencyDAO consDao = new ConstituencyDAO();
	    List<Constituency> constituencies = consDao.getAllConstituencies();
	    request.setAttribute("constituencies", constituencies);

	    if (constidParam != null && !constidParam.isEmpty()) {
	        int constid = Integer.parseInt(constidParam);
	        candidates = cdao.getCandidatesByConstituency(constid);
	        request.setAttribute("constid", constid);
	    }

	    request.setAttribute("candidates", candidates);
	    request.getRequestDispatcher("viewAllResults.jsp").forward(request, response);
	}

	}


