<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>
<%
    String loginStatus = request.getParameter("status"); 
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Online Voting System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            padding: 20px;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 24px;
            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.3);
            display: flex;
            max-width: 850px;
            width: 100%;
            overflow: hidden;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeIn 0.6s cubic-bezier(0.16, 1, 0.3, 1) both;
        }

        .image-section {
            background: linear-gradient(135deg, rgba(30, 60, 114, 0.9) 0%, rgba(42, 82, 152, 0.9) 100%),
                        url('https://img.freepik.com/free-vector/election-voting-concept-illustration_114360-7628.jpg') no-repeat center center;
            background-size: cover;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            padding: 40px;
            text-align: center;
        }

        .image-section h2 {
            font-weight: 800;
            margin-top: 15px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        .form-section {
            flex: 1;
            padding: 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background-color: #ffffff;
        }

        .form-section h3 {
            font-weight: 800;
            color: #1e3c72;
            margin-bottom: 25px;
            text-align: center;
        }

        .form-section .form-icon {
            text-align: center;
            font-size: 55px;
            background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group-text {
            background-color: #f1f5f9;
            border: 1px solid #cbd5e1;
            border-radius: 12px 0 0 12px;
            color: #64748b;
        }

        .form-control {
            border-radius: 0 12px 12px 0;
            border: 1px solid #cbd5e1;
            font-size: 15px;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            box-shadow: none;
            border-color: #3b82f6;
        }

        .btn-custom {
            background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
            color: #fff;
            font-size: 16px;
            padding: 12px;
            font-weight: 600;
            border: none;
            border-radius: 12px;
            width: 100%;
            box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
            transition: all 0.3s ease-in-out;
        }

        .btn-custom:hover {
            background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(37, 117, 252, 0.4);
            color: #fff;
        }

        .form-section p {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #64748b;
        }

        .form-section a {
            text-decoration: none;
            color: #2575fc;
            font-weight: 600;
        }

        .form-section a:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
                max-width: 95%;
            }

            .image-section {
                display: none;
            }

            .form-section {
                padding: 35px 25px;
            }
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="image-section">
        <i class="bi bi-shield-check fs-1 text-warning mb-2"></i>
        <h2>Online Polling Portal</h2>
        <p class="text-white-50 px-2 mt-2">Every vote builds a stronger foundation for the future. Log in securely to exercise your rights.</p>
    </div>

    <div class="form-section">
        <div class="form-icon">
            <i class="fas fa-person-booth"></i>
        </div>
        <h3>Voter Login</h3>
        <form method="post" action="UserLoginController" autocomplete="off">
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-user"></i></span>
                <input type="text" class="form-control" name="username" placeholder="Username" autocomplete="off" required>
            </div>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                <input type="password" class="form-control" name="password" placeholder="Password" autocomplete="off" required>
            </div>
            <button type="submit" class="btn btn-custom mt-2">Login Securely</button>
            <p class="mt-4 mb-2">Don't have an account? <a href="UserRegistration.jsp">Register Here</a></p>
            <p class="mt-0 mb-0"><a href="index.jsp" class="text-secondary"><i class="bi bi-arrow-left"></i> Back to Home</a></p>
        </form>
    </div>
</div>

<!-- Success Modal -->
<div class="modal fade" id="registerSuccessModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content text-center border-0 rounded-4 shadow">
            <div class="modal-header bg-success text-white border-0 rounded-top-4 py-3">
                <h5 class="modal-title w-100 fw-bold"><i class="bi bi-check-circle-fill me-2"></i>Registration Successful</h5>
            </div>
            <div class="modal-body py-4 fs-5">
                You have registered successfully! You can now log in.
            </div>
            <div class="modal-footer border-0 justify-content-center pb-4">
                <button class="btn btn-success px-4 py-2 rounded-3" data-bs-dismiss="modal">Okay, Login</button>
            </div>
        </div>
    </div>
</div>

<!-- Welcome User Modal -->
<div class="modal fade" id="userModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content text-center border-0 rounded-4 shadow">
            <div class="modal-header bg-primary text-white border-0 rounded-top-4 py-3">
                <h5 class="modal-title w-100 fw-bold"><i class="bi bi-person-heart me-2"></i>Welcome Back</h5>
            </div>
            <div class="modal-body py-4 fs-5">
                Hello <strong><%= username != null ? username : "User" %></strong>, welcome back to the Online Voting System!
            </div>
            <div class="modal-footer border-0 justify-content-center pb-4">
                <button class="btn btn-primary px-4 py-2 rounded-3" onclick="window.location.href='UserDashboard.jsp'">Enter Dashboard</button>
            </div>
        </div>
    </div>
</div>

<!-- Login Failed Modal -->
<div class="modal fade" id="errorModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content text-center border-0 rounded-4 shadow">
            <div class="modal-header bg-danger text-white border-0 rounded-top-4 py-3">
                <h5 class="modal-title w-100 fw-bold"><i class="bi bi-exclamation-triangle-fill me-2"></i>Login Failed</h5>
            </div>
            <div class="modal-body py-4 fs-5 text-danger fw-semibold">
                Invalid username or password. Please try again!
            </div>
            <div class="modal-footer border-0 justify-content-center pb-4">
                <button class="btn btn-danger px-4 py-2 rounded-3" data-bs-dismiss="modal">Retry</button>
            </div>
        </div>
    </div>
</div>

<!-- Script to auto-trigger modals based on login status -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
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
