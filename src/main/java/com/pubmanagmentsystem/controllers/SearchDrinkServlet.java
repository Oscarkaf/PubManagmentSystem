package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.Drink;
import com.pubmanagmentsystem.service.DrinkService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/searchDrink")
public class SearchDrinkServlet extends HttpServlet {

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

        String keyword = req.getParameter("keyword");

        List<Drink> drinks;

        if (keyword == null || keyword.trim().isEmpty()) {
            drinks = drinkService.getAllDrinks();
        } else {
            drinks = drinkService.searchDrinks(keyword.trim());
        }

        req.setAttribute("drinks", drinks);
        req.setAttribute("keyword", keyword);

        req.getRequestDispatcher("/WEB-INF/pages/viewDrinks.jsp").forward(req, resp);
    }
}