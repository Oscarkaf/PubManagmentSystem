package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.Drink;
import com.pubmanagmentsystem.model.User;
import com.pubmanagmentsystem.service.DrinkService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "AddDrinkServlet", urlPatterns = {"/drinks/add"})
public class AddDrinkServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(AddDrinkServlet.class.getName());

    private final DrinkService drinkService = new DrinkService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (!isAdmin(session)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (!isAdmin(session)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            String name = req.getParameter("name");
            String category = req.getParameter("category");
            String priceStr = req.getParameter("price");
            String stockStr = req.getParameter("stock");

            if (name == null || name.trim().isEmpty()) {
                req.setAttribute("error", "Name is required.");
                req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
                return;
            }

            double price = 0.0;
            int stock = 0;
            try {
                price = Double.parseDouble(priceStr);
                stock = Integer.parseInt(stockStr);
            } catch (NumberFormatException e) {
                req.setAttribute("error", "Price and stock must be numeric.");
                req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
                return;
            }

            Drink drink = new Drink();
            drink.setName(name.trim());
            drink.setCategory(category != null ? category.trim() : "");
            drink.setPrice(price);
            drink.setStock(stock);

            boolean added = drinkService.addDrink(drink);
            if (added) {
                resp.sendRedirect(req.getContextPath() + "/drinks/view");
            } else {
                req.setAttribute("error", "Failed to add drink. Please try again.");
                req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error adding drink", e);
            req.setAttribute("message", "An internal error occurred while adding the drink.");
            req.getRequestDispatcher("/WEB-INF/pages/error.jsp").forward(req, resp);
        }
    }

    private boolean isAdmin(HttpSession session) {
        if (session == null) return false;
        User user = (User) session.getAttribute("user");
        return user != null && "admin".equalsIgnoreCase(user.getRole());
    }
}
