package com.controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.dao.ConstituencyDAO;
import com.model.Constituency;

@WebServlet("/EditConstituencyControl")
public class EditConstituencyControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public EditConstituencyControl() {}

    // Load constituency details for editing
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int constid = Integer.parseInt(request.getParameter("constid"));
        ConstituencyDAO dao = new ConstituencyDAO();
        Constituency c = dao.getConstituencyById(constid);

        request.setAttribute("constituency", c);
        RequestDispatcher rd = request.getRequestDispatcher("editConstituency.jsp");
        rd.forward(request, response);
    }

    // Update constituency details
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("constid"));
        String conname = request.getParameter("conname");

        Constituency c = new Constituency();
        c.setConstid(id);
        c.setConname(conname);

        ConstituencyDAO dao = new ConstituencyDAO();
        dao.updateConstituency(c);

        // redirect back with success popup trigger
        response.sendRedirect("ManageConstituencyControl?status=updated");
    }
}
