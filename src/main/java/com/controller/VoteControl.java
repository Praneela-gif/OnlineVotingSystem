package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.CandidateDAO;
import com.dao.UserDAO;
import com.dao.VoteDAO;
import com.model.Candidate;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VoteControl")
public class VoteControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");

        if (u == null) {
            request.setAttribute("error", "Please login first!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // ✅ Fetch fresh user data with constituency
        UserDAO userdao = new UserDAO();
        User userById = userdao.getUserById(u.getUserid());

        if (userById == null) {
            request.setAttribute("error", "No constituency found for this user!");
            request.getRequestDispatcher("voteCast.jsp").forward(request, response);
            return;
        }

        VoteDAO voteDao = new VoteDAO();
        boolean alreadyVoted = voteDao.hasUserVoted(userById.getUserid());
        request.setAttribute("alreadyVoted", alreadyVoted);

        if (!alreadyVoted) {
            CandidateDAO dao = new CandidateDAO();
            List<Candidate> candidates = dao.getCandidatesByConstituency(userById.getConstid());
            request.setAttribute("candidates", candidates);
        }

        request.getRequestDispatcher("voteCast.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");

        if (u == null) {
            request.setAttribute("error", "User session expired, login again!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        int userid = u.getUserid();
        int canditid = Integer.parseInt(request.getParameter("canditid"));

        VoteDAO voteDao = new VoteDAO();
        CandidateDAO candidateDao = new CandidateDAO();
        
        Candidate candidateById = candidateDao.getCandidateById(canditid);
        System.out.println(candidateById.getVotes());
          System.out.println(candidateById);
        boolean updateCandidate = candidateDao.incrementVote(canditid);
        Candidate candidateById2 = candidateDao.getCandidateById(canditid);
        System.out.println(candidateById2+" after update user vote ");
      System.out.println("------------------------------UPdate------------------");
      System.out.println(updateCandidate);
        // ✅ Check if user already voted
        boolean alreadyVoted = voteDao.hasUserVoted(userid);

        if (alreadyVoted) {
            request.setAttribute("error", "⚠️ You have already voted.");
        } else {
            // First time voting → insert into user_vote + increment candidate votes
            boolean success = voteDao.castVote(userid, canditid);
            
            if (success) {
//                candidateDao.incrementVote(canditid); // ✅ increment candidate's vote count
              
                request.setAttribute("successMessage", "✅ Vote casted successfully!");
            } else {
                request.setAttribute("error", "⚠️ Something went wrong while casting your vote.");
            }
        }

        // After voting, reload constituency page
        doGet(request, response);
    }
}
