package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.ConstituencyDAO;
import com.model.Constituency;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ManageConstituencyControl")
public class ManageConstituencyControl extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ManageConstituencyControl() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String conname = request.getParameter("conname");
        if (conname != null && !conname.trim().isEmpty()) {
            ConstituencyDAO dao = new ConstituencyDAO();
            dao.addConstituency(conname);
            System.out.println("Constituency Added: " + conname);
        }else {
        	System.out.println("constituency not added");
        }
        // Redirect after add → goes to doGet()
        response.sendRedirect("ManageConstituencyControl");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ConstituencyDAO dao = new ConstituencyDAO();
        List<Constituency> list = dao.getAllConstituencies();
        System.out.println("Fetched constituencies: " + list.size());

        request.setAttribute("constituencies", list);
        request.getRequestDispatcher("constituency.jsp").forward(request, response);
    }
}
