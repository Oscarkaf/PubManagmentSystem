package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.service.DrinkService;
import com.pubmanagmentsystem.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(name = "ReduceStockServlet", urlPatterns = {"/drinks/reduce"})
public class ReduceStockServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final DrinkService drinkService = new DrinkService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // 🔒 Authentication check
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            int drinkId = Integer.parseInt(req.getParameter("drinkId"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));

            if (quantity <= 0) {
                req.setAttribute("error", "Quantity must be greater than 0.");
                req.getRequestDispatcher("/WEB-INF/pages/viewDrinks.jsp").forward(req, resp);
                return;
            }

            boolean success = drinkService.reduceStock(drinkId, quantity);

            if (success) {
                resp.sendRedirect(req.getContextPath() + "/drinks/view");
            } else {
                req.setAttribute("error", "Not enough stock available!");
                req.getRequestDispatcher("/WEB-INF/pages/viewDrinks.jsp").forward(req, resp);
            }

        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid input.");
            req.getRequestDispatcher("/WEB-INF/pages/error.jsp").forward(req, resp);
        }
    }
}