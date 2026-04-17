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

@WebServlet(name = "UpdateDrinkServlet", urlPatterns = {"/drinks/update"})
public class UpdateDrinkServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(UpdateDrinkServlet.class.getName());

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

        String idStr = req.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            Drink drink = drinkService.getDrinkById(id);
            if (drink == null) {
                req.setAttribute("error", "Drink not found.");
                req.getRequestDispatcher("/WEB-INF/pages/viewDrinks.jsp").forward(req, resp);
                return;
            }
            req.setAttribute("drink", drink);
            req.getRequestDispatcher("/WEB-INF/pages/updateDrink.jsp").forward(req, resp);
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid drink id.");
            req.getRequestDispatcher("/WEB-INF/pages/viewDrinks.jsp").forward(req, resp);
        }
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
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String category = req.getParameter("category");
            double price = Double.parseDouble(req.getParameter("price"));
            int stock = Integer.parseInt(req.getParameter("stock"));

            Drink drink = new Drink();
            drink.setId(id);
            drink.setName(name.trim());
            drink.setCategory(category != null ? category.trim() : "");
            drink.setPrice(price);
            drink.setStock(stock);

            boolean updated = drinkService.updateDrink(drink);
            if (updated) {
                resp.sendRedirect(req.getContextPath() + "/drinks/view");
            } else {
                req.setAttribute("error", "Failed to update drink.");
                req.setAttribute("drink", drink);
                req.getRequestDispatcher("/WEB-INF/pages/updateDrink.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error updating drink", e);
            req.setAttribute("message", "An internal error occurred while updating the drink.");
            req.getRequestDispatcher("/WEB-INF/pages/error.jsp").forward(req, resp);
        }
    }

    private boolean isAdmin(HttpSession session) {
        if (session == null) return false;
        User user = (User) session.getAttribute("user");
        return user != null && "admin".equalsIgnoreCase(user.getRole());
    }
}
