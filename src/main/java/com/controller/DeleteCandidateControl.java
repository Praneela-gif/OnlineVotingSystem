package com.controller;

import com.dao.CandidateDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/DeleteCandidateControl")
public class DeleteCandidateControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1️⃣ Get candidate ID from request
        String idParam = request.getParameter("candidateid");

        if (idParam != null && !idParam.isEmpty()) {
            try {
                int candidateId = Integer.parseInt(idParam);

                // 2️⃣ Call DAO to delete candidate
                CandidateDAO dao = new CandidateDAO();
                boolean deleted = dao.deleteCandidate(candidateId);

                // 3️⃣ Redirect to updated candidate list with status
                if (deleted) {
                    response.sendRedirect("GetAllCandidatesControl?deleted=1");
                } else {
                    response.sendRedirect("GetAllCandidatesControl?deleted=0");
                }

            } catch (NumberFormatException e) {
                e.printStackTrace();
                response.sendRedirect("GetAllCandidatesControl?deleted=0");
            }
        } else {
            response.sendRedirect("GetAllCandidatesControl?deleted=0");
        }
    }
}
