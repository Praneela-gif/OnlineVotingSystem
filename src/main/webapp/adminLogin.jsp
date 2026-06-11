<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Login - Online Voting System</title>
    
    <!-- Bootstrap & Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #1f2937 0%, #111827 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            padding: 20px;
        }
        .login-container {
            max-width: 480px;
            width: 100%;
            background: rgba(255, 255, 255, 0.95);
            padding: 45px 35px;
            border-radius: 24px;
            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeIn 0.6s cubic-bezier(0.16, 1, 0.3, 1) both;
        }
        .login-title {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 25px;
            background: linear-gradient(90deg, #f59e0b 0%, #d97706 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-align: center;
        }
        .form-icon {
            text-align: center;
            font-size: 60px;
            color: #d97706;
            margin-bottom: 10px;
        }
        .input-group-text {
            background-color: #f3f4f6;
            border: 1px solid #d1d5db;
            border-radius: 12px 0 0 12px;
            color: #4b5563;
        }
        .form-control {
            border-radius: 0 12px 12px 0;
            border: 1px solid #d1d5db;
            font-size: 15px;
            padding: 12px 15px;
        }
        .form-control:focus {
            box-shadow: none;
            border-color: #d97706;
        }
        .btn-custom {
            background: linear-gradient(90deg, #f59e0b 0%, #d97706 100%);
            color: #fff;
            font-weight: 600;
            font-size: 16px;
            padding: 12px;
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(217, 119, 6, 0.3);
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            background: linear-gradient(90deg, #d97706 0%, #b45309 100%);
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(217, 119, 6, 0.4);
        }
        #errorMsg {
            color: #dc2626;
            font-size: 14px;
            font-weight: 600;
            text-align: center;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="login-container">
    <div class="form-icon">
        <i class="fa-solid fa-user-shield"></i>
    </div>
    <h2 class="login-title">Admin Control Portal</h2>
    
    <% if (errorMessage != null) { %>
        <div class="alert alert-danger text-center border-0 py-2 mb-3 rounded-3" role="alert">
            <i class="bi bi-exclamation-octagon-fill me-1"></i> <%= errorMessage %>
        </div>
    <% } %>

    <form name="adminLoginForm" action="adminLoginControl" method="post" autocomplete="off" onsubmit="return validateAdminForm()">
        <div class="mb-3">
            <label for="adminName" class="form-label fw-bold text-secondary">Admin Username</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-user-gear"></i></span>
                <input type="text" class="form-control" id="adminName" name="adminName"
                       placeholder="Enter admin username" onkeypress="return isAlphabet(event)" autocomplete="off" required>
            </div>
        </div>
       
        <div class="mb-3">
            <label for="adminPassword" class="form-label fw-bold text-secondary">Secure Password</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-key"></i></span>
                <input type="password" class="form-control" id="adminPassword" name="adminPassword"
                       placeholder="Enter password" autocomplete="new-password" required>
            </div>
        </div>
        
        <div id="errorMsg" class="mb-3"></div>
        
        <button type="submit" class="btn btn-custom w-100 mt-2">
            <i class="fa-solid fa-right-to-bracket me-1"></i> Authenticate & Login
        </button>
        
        <p class="text-center mt-4 mb-0"><a href="index.jsp" class="text-secondary text-decoration-none fw-semibold"><i class="bi bi-arrow-left"></i> Return to Homepage</a></p>
    </form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- JavaScript Validations -->
<script>
    // Block non-alphabetic characters in username
    function isAlphabet(e) {
        const charCode = e.which ? e.which : e.keyCode;
        const char = String.fromCharCode(charCode);
        const regex = /^[a-zA-Z0-9]+$/; // Let's allow numbers in username as well since default accounts are 'Admin1', 'Admin2', etc.!
        return regex.test(char);
    }

    function validateAdminForm() {
        const name = document.getElementById("adminName").value.trim();
        const passwordVal = document.getElementById("adminPassword").value.trim();
        const errorMsg = document.getElementById("errorMsg");

        // Secure password: starts uppercase, contains lowercase, number, special character, length 6+
        const passwordPattern = /^[A-Z](?=.*[a-z])(?=.*[0-9])(?=.*[@#$%^&*!]).{5,20}$/;

        if (passwordVal.length < 6) {
            errorMsg.innerText = "⚠️ Password must be at least 6 characters.";
            return false;
        }

        if (!passwordPattern.test(passwordVal)) {
            errorMsg.innerText = "⚠️ Password must start with uppercase and contain lowercase, numbers, and a special character.";
            return false;
        }

        errorMsg.innerText = "";
        return true;
    }
</script>

</body>
</html>
