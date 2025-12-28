<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Intelligent Tour Guide Finder</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/auth.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h1>Create Account</h1>
                <p>Join us and start your journey</p>
            </div>

            <% 
                // Display error message if any
                String error = request.getParameter("error");
                if (error != null) {
            %>
                <div style="background-color: #fee2e2; color: #dc2626; padding: 0.75rem; border-radius: 8px; margin-bottom: 1.5rem; text-align: center; font-size: 0.9rem;">
                    <%= error %>
                </div>
            <% } %>

            <form class="auth-form" action="RegisterServlet" method="POST">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required autofocus>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                </div>

                <div class="form-group">
                    <label>I am a:</label>
                    <div class="user-type-selector">
                        <div class="user-type-option">
                            <input type="radio" name="userType" id="guide" value="guide" required>
                            <label for="guide">Guide</label>
                        </div>
                        <div class="user-type-option">
                            <input type="radio" name="userType" id="tourist" value="tourist" required>
                            <label for="tourist">Tourist</label>
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%;">Register</button>
            </form>

            <div class="auth-footer">
                <p>Already have an account? <a href="login.jsp">Login here</a></p>
                <p><a href="index.jsp">Back to Home</a></p>
            </div>
        </div>
    </div>

    <script src="js/main.js"></script>
    <script src="js/auth.js"></script>
</body>
</html>

