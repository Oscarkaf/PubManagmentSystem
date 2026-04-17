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
import java.util.regex.Pattern;

/**
 * Handles user registration. Displays the registration form on GET
 * and processes submissions on POST. Saves new users to the database.
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(RegisterServlet.class.getName());
    private static final long serialVersionUID = 1L;

    private final UserService userService = new UserService();

    // Email validation pattern - strict but realistic
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Check if already logged in
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        
        LOGGER.info("Displaying registration form");
        req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        LOGGER.info("Processing user registration request");

        try {
            // Get form parameters
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String confirmPassword = req.getParameter("confirmPassword");

            LOGGER.info("Registration attempt for email: " + (email != null ? email.toLowerCase() : "null"));

            // Validate input fields
            String validationError = validateInput(name, email, password, confirmPassword);
            if (validationError != null) {
                LOGGER.warning("Registration validation failed: " + validationError);
                req.setAttribute("error", validationError);
                req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
                return;
            }

            // Create user object
            User user = new User();
            user.setName(name.trim());
            user.setEmail(email.trim().toLowerCase());
            user.setPassword(password); // Will be hashed by UserService
            user.setRole("user"); // Default role for new registrations

            // Attempt to register user in database
            LOGGER.info("Attempting to save user to database: " + user.getEmail());
            boolean registrationSuccess = userService.registerUser(user);

            if (registrationSuccess) {
                LOGGER.info("User registration successful: " + user.getEmail());
                
                // Set success message in session
                HttpSession session = req.getSession(true);
                session.setAttribute("successMessage", "Registration successful! Please log in with your credentials.");
                
                // Redirect to login page
                resp.sendRedirect(req.getContextPath() + "/login");
            } else {
                LOGGER.warning("User registration failed - email may already exist: " + user.getEmail());
                req.setAttribute("error", "Registration failed. This email address may already be registered. Please try a different email or login with your existing account.");
                req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Unexpected error during user registration", e);
            req.setAttribute("error", "An unexpected error occurred during registration. Please try again later.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
        }
    }

    /**
     * Validates user input for registration
     * @param name User's full name
     * @param email User's email address
     * @param password User's password
     * @param confirmPassword Password confirmation
     * @return Error message if validation fails, null if valid
     */
    private String validateInput(String name, String email, String password, String confirmPassword) {
        // Validate name
        if (name == null || name.trim().isEmpty()) {
            return "Full name is required.";
        }
        if (name.trim().length() < 2) {
            return "Full name must be at least 2 characters long.";
        }
        if (name.trim().length() > 100) {
            return "Full name must be less than 100 characters.";
        }

        // Validate email
        if (email == null || email.trim().isEmpty()) {
            return "Email address is required.";
        }
        email = email.trim().toLowerCase();
        if (!EMAIL_PATTERN.matcher(email).matches()) {
            return "Please enter a valid email address.";
        }

        // Validate password
        if (password == null || password.isEmpty()) {
            return "Password is required.";
        }
        if (password.length() < 6) {
            return "Password must be at least 6 characters long.";
        }
        if (password.length() > 128) {
            return "Password must be less than 128 characters.";
        }

        // Validate password confirmation
        if (confirmPassword == null || !password.equals(confirmPassword)) {
            return "Password confirmation does not match. Please ensure both passwords are identical.";
        }

        return null; // All validations passed
    }
}