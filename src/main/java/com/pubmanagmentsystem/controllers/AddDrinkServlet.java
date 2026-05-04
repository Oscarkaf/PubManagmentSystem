package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.Drink;
import com.pubmanagmentsystem.model.User;
import com.pubmanagmentsystem.service.DrinkService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/addDrink")
public class AddDrinkServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final DrinkService drinkService = new DrinkService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        String name = req.getParameter("name");
        String priceParam = req.getParameter("price");
        String stockParam = req.getParameter("stock");

        if (name == null || name.trim().isEmpty()
                || priceParam == null || priceParam.trim().isEmpty()
                || stockParam == null || stockParam.trim().isEmpty()) {

            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
            return;
        }

        try {
            double price = Double.parseDouble(priceParam);
            int stock = Integer.parseInt(stockParam);

            Drink drink = new Drink();
            drink.setName(name.trim());
            drink.setPrice(price);
            drink.setStock(stock);

            boolean added = drinkService.addDrink(drink);

            if (added) {
                resp.sendRedirect(req.getContextPath() + "/viewDrinks");
            } else {
                req.setAttribute("error", "Could not add drink.");
                req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
            }

        } catch (NumberFormatException e) {
            req.setAttribute("error", "Price and stock must be valid numbers.");
            req.getRequestDispatcher("/WEB-INF/pages/addDrink.jsp").forward(req, resp);
        }
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return false;

        User user = (User) session.getAttribute("user");
        return user != null && "admin".equalsIgnoreCase(user.getRole());
    }
}