package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.User;
import com.pubmanagmentsystem.service.DrinkService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "ViewDrinksServlet", urlPatterns = {"/drinks/view"})
public class ViewDrinksServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final DrinkService drinkService = new DrinkService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        req.setAttribute("drinks", drinkService.getAllDrinks());
        req.getRequestDispatcher("/WEB-INF/pages/viewDrinks.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // For simplicity allow POST to behave like GET (e.g., from search form or filters)
        doGet(req, resp);
    }
}
