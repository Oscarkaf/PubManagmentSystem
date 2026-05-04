package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.User;
import com.pubmanagmentsystem.service.DrinkService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(name = "DashboardServlet", urlPatterns = {"/dashboard"})
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final DrinkService drinkService = new DrinkService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");

        req.setAttribute("user", user);
        req.setAttribute("drinks", drinkService.getAllDrinks());

        if ("admin".equalsIgnoreCase(user.getRole())) {
            req.getRequestDispatcher("/WEB-INF/pages/adminDashboard.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/WEB-INF/pages/dashboard.jsp").forward(req, resp);
        }
    }
}