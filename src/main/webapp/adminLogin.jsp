<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Online Voting System</title>
    
    <!-- Bootstrap & Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: #f0f2f5;
            font-family: 'Segoe UI', sans-serif;
        }
        .login-container {
            max-width: 450px;
            margin: 100px auto;
            background: #fff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
        }
        .login-title {
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 30px;
            color: #0d6efd;
            text-align: center;
        }
        .form-control {
            height: 45px;
        }
        .btn-custom {
            background: #0d6efd;
            color: #fff;
            font-weight: 500;
        }
        .btn-custom:hover {
            background: #0b5ed7;
        }
        #errorMsg {
            color: red;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="login-container">
    <h2 class="login-title"><i class="fa-solid fa-user-shield me-2"></i>Admin Login</h2>
    <form name="adminLoginForm"  action="adminLoginControl" method="post"  autocomplete="off"  onsubmit="return validateAdminForm()">
        <div class="mb-3">
            <label for="adminName" class="form-label">Admin Name</label>
            <input type="text" class="form-control" id="adminName" name="adminName"
                   placeholder="Enter admin name" onkeypress="return isAlphabet(event)" autocomplete="off" required>
        </div>
       
        <div class="mb-3">
            <label for="adminPassword" class="form-label">Password</label>
            <input type="password" class="form-control" id="adminPassword" name="adminPassword"
                   placeholder="Enter password" autocomplete="new-password" required>
        </div>
        <div id="errorMsg" class="mb-2"></div>
        <button type="submit" class="btn btn-custom w-100"><i class="fa-solid fa-right-to-bracket me-1"></i>Login</button>
    </form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- JavaScript Validations -->
<script>
    // Block non-alphabetic characters
    function isAlphabet(e) {
        const char = String.fromCharCode(e.which);
        const regex = /^[a-zA-Z]+$/;
        return regex.test(char);
    }

    function validateAdminForm() {
        const name = document.getElementById("adminName").value.trim();
        const password = document.getElementById("adminPassword").value.trim();
        const errorMsg = document.getElementById("errorMsg");

        // Email: 1st letter capital, contains lowercase, number, special character
        const password= /^[A-Z][a-z0-9._%+-]*@[a-z0-9.-]+\.[a-z]{2,}$/;

        if (!password.test(password)) {
            errorMsg.innerText = "password must start with uppercase and contain lowercase letters, numbers, and symbols.";
            return false;
        }

        if (password.length < 6) {
            errorMsg.innerText = "Password must be at least 6 characters.";
            return false;
        }

        errorMsg.innerText = "";
        return true;
    }
</script>

</body>
</html>
