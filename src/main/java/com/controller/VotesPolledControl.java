package com.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.dao.CandidateDAO;
import com.model.Candidate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VotesPolledControl")
public class VotesPolledControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public VotesPolledControl() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String adminname = (String) session.getAttribute("adminname");
        
        // Ensure admin is logged in
        if (adminname == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        CandidateDAO cdao = new CandidateDAO();
        List<Candidate> allCandidates = cdao.getAllCandidates();
        List<Candidate> votedCandidates = new ArrayList<>();

        int totalPolledVotes = 0;
        if (allCandidates != null) {
            for (Candidate c : allCandidates) {
                if (c.getVotes() > 0) {
                    votedCandidates.add(c);
                    totalPolledVotes += c.getVotes();
                }
            }
        }

        // Sort voted candidates by votes descending
        votedCandidates.sort((c1, c2) -> Integer.compare(c2.getVotes(), c1.getVotes()));

        request.setAttribute("votedCandidates", votedCandidates);
        request.setAttribute("totalPolledVotes", totalPolledVotes);

        request.getRequestDispatcher("votesPolled.jsp").forward(request, response);
    }
}
