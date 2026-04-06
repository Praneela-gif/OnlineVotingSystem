<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>
<%
    String loginStatus = request.getParameter("status"); // You can pass ?status=success, error, user
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Online Voting System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: linear-gradient(to right, #2980b9, #2c3e50);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .login-container {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
            display: flex;
            max-width: 800px;
            width: 100%;
            min-height: 550px;
            overflow: hidden;
        }

        .image-section {
            background: url('https://img.freepik.com/free-vector/election-voting-concept-illustration_114360-7628.jpg') no-repeat center center;
            background-size: cover;
            flex: 1;
            min-height: 550px;
        }

        .form-section {
            flex: 1;
            padding: 40px 30px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background-color: #f5f5f5;
        }

        .form-section h3 {
            text-align: center;
            font-weight: 700;
            color: #232526;
            margin-bottom: 25px;
        }

        .form-section .form-icon {
            text-align: center;
            font-size: 50px;
            color: #654ea3;
            margin-bottom: 15px;
        }

        .input-group {
            margin-bottom: 18px;
        }

        .input-group-text {
            background-color: #ddd;
            border: none;
            border-radius: 8px 0 0 8px;
        }

        .form-control {
            border-radius: 0 8px 8px 0;
            border: 1px solid #ccc;
            font-size: 15px;
            padding: 12px;
        }

        .btn-custom {
            background: linear-gradient(to right, #654ea3, #eaafc8);
            color: #fff;
            font-size: 16px;
            padding: 12px;
            font-weight: 600;
            border: none;
            border-radius: 12px;
            width: 100%;
            transition: 0.3s ease-in-out;
        }

        .btn-custom:hover {
            background: linear-gradient(to left, #eaafc8, #654ea3);
            transform: scale(1.02);
            color: #fff;
        }

        .form-section p {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }

        .form-section a {
            text-decoration: none;
            color: #654ea3;
            font-weight: 600;
        }

        .form-section a:hover {
            text-decoration: underline;
            color: #eaafc8;
        }

        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
                max-width: 95%;
                min-height: auto;
            }

            .image-section {
                display: none;
            }

            .form-section {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="image-section"></div>

    <div class="form-section">
        <div class="form-icon">
            <i class="fas fa-person-booth"></i>
        </div>
        <h3>Login</h3>
        <form method="post" action="UserLoginController" autocomplete="off">
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-user"></i></span>
                <input type="text" class="form-control" name="username" placeholder="Username" autocomplete="off" required>
            </div>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                <input type="password" class="form-control" name="password" placeholder="Password" autocomplete="off" required>
            </div>
            <button type="submit" class="btn btn-custom">Login</button>
            <p class="mt-3">Don't have an account? <a href="UserRegistration.jsp">Register Here</a></p>
        </form>
    </div>
</div>

<!-- Modals -->
<div class="modal fade" id="registerSuccessModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content text-center">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">Registration Successful</h5>
            </div>
            <div class="modal-body">You have registered successfully. Please log in.</div>
            <div class="modal-footer">
                <button class="btn btn-success" data-bs-dismiss="modal">Okay</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="userModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content text-center">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">Welcome User</h5>
            </div>
            <div class="modal-body">
                Hello <strong><%= username != null ? username : "User" %></strong>, welcome to the User Dashboard!
            </div>
            <div class="modal-footer">
                <button class="btn btn-primary" onclick="window.location.href='userDashboard.jsp'">Okay</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="errorModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content text-center">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">Login Failed</h5>
            </div>
            <div class="modal-body">Invalid username or password. Please try again!</div>
            <div class="modal-footer">
                <button class="btn btn-danger" data-bs-dismiss="modal">Retry</button>
            </div>
        </div>
    </div>
</div>

<!-- Script to auto-trigger modals based on login status -->
<script>
    const loginStatus = "<%= loginStatus != null ? loginStatus : "" %>";

    window.onload = function () {
        if (loginStatus === "success") {
            new bootstrap.Modal(document.getElementById('registerSuccessModal')).show();
        } else if (loginStatus === "user") {
            new bootstrap.Modal(document.getElementById('userModal')).show();
        } else if (loginStatus === "error") {
            new bootstrap.Modal(document.getElementById('errorModal')).show();
        }
    };
</script>
</body>
</html>
