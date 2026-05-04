package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.Drink;
import com.pubmanagmentsystem.model.User;
import com.pubmanagmentsystem.service.DrinkService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/updateDrink")
public class UpdateDrinkServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final DrinkService drinkService = new DrinkService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String idParam = req.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/viewDrinks");
            return;
        }

        int id = Integer.parseInt(idParam);
        Drink drink = drinkService.getDrinkById(id);

        if (drink == null) {
            resp.sendRedirect(req.getContextPath() + "/viewDrinks");
            return;
        }

        req.setAttribute("drink", drink);
        req.getRequestDispatcher("/WEB-INF/pages/updateDrink.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = getUser(req);

        int id = Integer.parseInt(req.getParameter("id"));
        int stock = Integer.parseInt(req.getParameter("stock"));

        if ("admin".equalsIgnoreCase(user.getRole())) {
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));

            Drink drink = new Drink();
            drink.setId(id);
            drink.setName(name);
            drink.setPrice(price);
            drink.setStock(stock);

            drinkService.updateDrink(drink);
        } else {
            drinkService.updateStock(id, stock);
        }

        resp.sendRedirect(req.getContextPath() + "/viewDrinks");
    }

    private boolean isLoggedIn(HttpServletRequest req) {
        return getUser(req) != null;
    }

    private User getUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        return (User) session.getAttribute("user");
    }
}