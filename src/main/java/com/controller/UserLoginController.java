package com.controller;

import java.io.IOException;
import com.dao.UserDAO;
import com.dao.VoteDAO;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UserLoginController")
public class UserLoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserLoginController() {}

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Store in user object
        User u = new User();
        u.setUsername(username);
        u.setPassword(password);

        // Check from DAO
        UserDAO ud = new UserDAO();
        User user = ud.selectUser(u);
          VoteDAO voteDAO = new VoteDAO();
//         
          
        if (user != null) {
            HttpSession session = request.getSession();
            boolean hasUserVoted = voteDAO.hasUserVoted(user.getUserid());
            session.setAttribute("user", user);
            session.setAttribute("hasUserVoted", hasUserVoted);
            session.setAttribute("username", user.getUsername());

            // Redirect directly to user dashboard after login
            response.sendRedirect("UserDashboard.jsp");
        } else {
            // Redirect back to login page with error modal
            response.sendRedirect("UserLogin.jsp?status=error");
        }
    }
}
