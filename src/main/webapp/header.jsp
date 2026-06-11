<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Online Voting System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>
    
    <!-- Premium Global Stylesheet -->
    <link href="css/style.css" rel="stylesheet" />
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg shadow-sm fixed-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="bi bi-ballot-fill"></i> Online Polling Portal
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item"><a class="nav-link px-3" href="index.jsp"><i class="bi bi-house-door me-1"></i> Home</a></li>

                <!-- User Dropdown -->
                <li class="nav-item dropdown px-2">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown" role="button" aria-expanded="false">
                        <i class="bi bi-people-fill me-1"></i> Voter Portal
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end border-0 shadow">
                        <li><a class="dropdown-item" href="UserRegistration.jsp"><i class="bi bi-pencil-square me-2 text-primary"></i>Register Voter</a></li>
                        <li><a class="dropdown-item" href="UserLogin.jsp"><i class="bi bi-box-arrow-in-right me-2 text-success"></i>Voter Login</a></li>
                    </ul>
                </li>

                <!-- Admin Dropdown -->
                <li class="nav-item dropdown px-2">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown" role="button" aria-expanded="false">
                        <i class="bi bi-shield-lock-fill me-1"></i> Admin Portal
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end border-0 shadow">
                        <li><a class="dropdown-item" href="adminLogin.jsp"><i class="bi bi-person-badge-fill me-2 text-warning"></i>Admin Login</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Push content below the fixed navbar -->
<div style="margin-top: 76px; display: flex; flex-direction: column; flex: 1;">

