package com.controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.dao.CandidateDAO;
import com.model.Candidate;

@WebServlet("/EditCandidateControl")
public class EditCandidateControl extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    public EditCandidateControl() {
    	
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int candidateid = Integer.parseInt(request.getParameter("candidateid"));
        CandidateDAO dao = new CandidateDAO();
        Candidate candidate = dao.getCandidateById(candidateid);

        request.setAttribute("candidate", candidate);
        RequestDispatcher rd = request.getRequestDispatcher("editCandidate.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("candidateid"));
        String name = request.getParameter("name");
        String party = request.getParameter("party");
        String email = request.getParameter("email");
        long mobile = Long.parseLong(request.getParameter("mobile"));

        Candidate c = new Candidate();
        c.setCanditid(id);
        c.setCname(name);
        c.setPartyname(party);
        c.setEmail(email);
        c.setMobile(mobile);

        CandidateDAO dao = new CandidateDAO();
        dao.updateCandidate(c);

        // Redirect back to the updated list
        response.sendRedirect("GetAllCandidatesControl?success=1");
    }
}
