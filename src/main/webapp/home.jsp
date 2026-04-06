<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<!-- Page Content -->
<div class="content d-flex justify-content-center align-items-center text-center">
    <div class="welcome-container">
        <h1>Welcome to the Online Voting System</h1>
        <p>Empowering democracy with transparency and technology.</p>
    </div>
</div>

<%@ include file="Footer.jsp" %>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .content {
        flex: 1;
        /* 🎨 Multi-color linear gradient background */
        background: linear-gradient(135deg, #fbc2eb 0%, #a6c1ee 25%, #fcd5ce 50%, #d4fc79 75%, #96e6a1 100%);
        min-height: 80vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 50px 15px;
    }

    .welcome-container {
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(5px);
        border: 1px solid rgba(255, 255, 255, 0.1);
        padding: 40px 30px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        color: #333333;
        max-width: 600px;
        width: 100%;
        animation: fadeIn 0.8s ease-in-out;
    }

    .welcome-container h1 {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 20px;
    }

    .welcome-container p {
        font-size: 1.2rem;
        font-weight: 400;
    }

    .welcome-container .btn {
        border-radius: 25px;
        font-size: 1rem;
        font-weight: 600;
        background-color: #ffffff;
        color: #ff6f61;
        border: 2px solid #ff6f61;
        transition: 0.3s ease;
    }

    .welcome-container .btn:hover {
        background-color: #ff6f61;
        color: #ffffff;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>
