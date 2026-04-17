package com.pubmanagmentsystem.controllers;

import com.pubmanagmentsystem.model.User;
import com.pubmanagmentsystem.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Handles user login: displays login form on GET and processes authentication on POST.
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(LoginServlet.class.getName());
    private static final long serialVersionUID = 1L;

    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            // already logged in
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            LOGGER.info("=== LOGIN ATTEMPT ===");
            LOGGER.info("Email provided: " + (email != null ? email.toLowerCase() : "null"));
            LOGGER.info("Password provided: " + (password != null ? "yes" : "null"));

            // Validate email is provided
            if (email == null || email.trim().isEmpty()) {
                LOGGER.warning("Login failed: Email is required");
                req.setAttribute("error", "Email is required.");
                req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
                return;
            }

            // Password can be null/empty/blank - convert null to empty string
            if (password == null) {
                password = "";
            }

            // Attempt authentication
            email = email.trim().toLowerCase();
            LOGGER.info("Attempting authentication for: " + email);
            User user = userService.loginUser(email, password);
            
            if (user != null) {
                LOGGER.info("LOGIN SUCCESS for: " + email);
                
                HttpSession session = req.getSession(true);
                // store minimal user info in session
                session.setAttribute("user", user);
                session.setAttribute("role", user.getRole());
                session.setMaxInactiveInterval(30 * 60); // 30 minutes

                LOGGER.info("Session created for user: " + user.getName() + " (Role: " + user.getRole() + ")");
                
                // redirect to dashboard
                resp.sendRedirect(req.getContextPath() + "/dashboard");
            } else {
                LOGGER.warning("LOGIN FAILED for: " + email + " - Invalid credentials");
                req.setAttribute("error", "Invalid email or password. Please try again.");
                req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "LOGIN ERROR", e);
            req.setAttribute("error", "An error occurred while processing your login. Please try again.");
            req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
        }
    }
}
