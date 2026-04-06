package com.controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.dao.ConstituencyDAO;

@WebServlet("/DeleteConstituencyControl")
public class DeleteConstituencyControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteConstituencyControl() {}

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("constid");
        if (idParam != null) {
            int constid = Integer.parseInt(idParam);
            ConstituencyDAO dao = new ConstituencyDAO();
            boolean deleted = dao.deleteConstituency(constid);

            if (deleted) {
                response.sendRedirect("ManageConstituencyControl?status=deleted");
            } else {
                response.sendRedirect("ManageConstituencyControl?status=deleteFailed");
            }
        } else {
            response.sendRedirect("ManageConstituencyControl?status=invalidId");
        }
    }
}
