package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.CandidateDAO;
import com.dao.UserDAO;
import com.model.Candidate;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VotingPercentageControl")
public class VotingPercentageControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public VotingPercentageControl() {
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

        // 1. Voter (User) Statistics
        UserDAO udao = new UserDAO();
        List<User> totalUsers = udao.getAllUsers();
        int totalUserCount = (totalUsers != null) ? totalUsers.size() : 0;
        int votedUserCount = udao.getVotersPolled();
        int nonVotedUserCount = Math.max(0, totalUserCount - votedUserCount);

        double votedUserPercentage = 0.0;
        double nonVotedUserPercentage = 0.0;
        if (totalUserCount > 0) {
            votedUserPercentage = ((double) votedUserCount / totalUserCount) * 100;
            nonVotedUserPercentage = ((double) nonVotedUserCount / totalUserCount) * 100;
        }

        // 2. Candidate Statistics (to cover candidate voted/non-voted interpretations)
        CandidateDAO cdao = new CandidateDAO();
        List<Candidate> allCandidates = cdao.getAllCandidates();
        int totalCandidatesCount = (allCandidates != null) ? allCandidates.size() : 0;
        int votedCandidatesCount = 0;
        
        if (allCandidates != null) {
            for (Candidate c : allCandidates) {
                if (c.getVotes() > 0) {
                    votedCandidatesCount++;
                }
            }
        }
        int nonVotedCandidatesCount = Math.max(0, totalCandidatesCount - votedCandidatesCount);

        double votedCandPercentage = 0.0;
        double nonVotedCandPercentage = 0.0;
        if (totalCandidatesCount > 0) {
            votedCandPercentage = ((double) votedCandidatesCount / totalCandidatesCount) * 100;
            nonVotedCandPercentage = ((double) nonVotedCandidatesCount / totalCandidatesCount) * 100;
        }

        // Set voter attributes
        request.setAttribute("totalUsers", totalUserCount);
        request.setAttribute("votedUsers", votedUserCount);
        request.setAttribute("nonVotedUsers", nonVotedUserCount);
        request.setAttribute("votedUserPercentage", votedUserPercentage);
        request.setAttribute("nonVotedUserPercentage", nonVotedUserPercentage);

        // Set candidate attributes
        request.setAttribute("totalCandidates", totalCandidatesCount);
        request.setAttribute("votedCandidatesCount", votedCandidatesCount);
        request.setAttribute("nonVotedCandidatesCount", nonVotedCandidatesCount);
        request.setAttribute("votedCandPercentage", votedCandPercentage);
        request.setAttribute("nonVotedCandPercentage", nonVotedCandPercentage);

        request.getRequestDispatcher("votingPercentage.jsp").forward(request, response);
    }
}
