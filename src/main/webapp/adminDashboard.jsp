<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
<%@ page import="com.model.User" %>
<%@ page import="com.model.Candidate" %>
<%@ page import="com.dao.UserDAO" %>
<%@ page import="com.dao.CandidateDAO" %>
    <%
    String adminname = (String) session.getAttribute("adminname");
    if(adminname == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<%
    UserDAO ud = new UserDAO();
    List<User> totalUsers = ud.getAllUsers();
    request.setAttribute("totalUsers", totalUsers);
    int totalUserCount = totalUsers.size();
    int votesPolled = ud.getVotersPolled();
    request.setAttribute("votesPolled", votesPolled);

    int votingPercentage = 0;
    if (totalUserCount > 0) {
        votingPercentage = (int) (((double) votesPolled / totalUserCount) * 100);
    }
    request.setAttribute("votingPercentage", votingPercentage);

    CandidateDAO cdao = new CandidateDAO();
    List<Candidate> totalCandidates = cdao.getAllCandidates();
    request.setAttribute("totalCandidates", totalCandidates);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Election Commission Dashboard</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
	rel="stylesheet" />

<style>
body {
	background: linear-gradient(to right, #fceabb, #f8b500);
	font-family: 'Segoe UI', sans-serif;
	min-height: 100vh;
	margin: 0;
	padding: 0;
}

.navbar {
	background: linear-gradient(90deg, #6a11cb, #2575fc);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
}

.navbar-brand {
	font-weight: bold;
	color: #fff !important;
	font-size: 22px;
}

.nav-link {
	color: #f1f1f1 !important;
	font-weight: 500;
	transition: all 0.3s ease;
	margin-left: 15px;
}

.nav-link:hover {
	color: #ffdd57 !important;
	text-decoration: underline;
}

.info-box {
	background-color: #fff;
	border-radius: 12px;
	padding: 30px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
	text-align: center;
	transition: transform 0.3s ease;
	text-decoration: none !important;
	color: inherit;
}

.info-box:hover {
	transform: translateY(-5px);
}

.info-title {
	font-size: 18px;
	font-weight: 600;
	color: #333;
	margin-bottom: 10px;
}

.info-box i {
	margin-bottom: 12px;
}

.info-value {
	font-size: 22px;
	font-weight: bold;
	color: #222;
}

a.info-link {
	text-decoration: none !important;
	color: inherit !important;
}
</style>
</head>
<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark px-4">
		<a class="navbar-brand" href="#">Election Commission</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarNav">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse justify-content-end"
			id="navbarNav">
			<ul class="navbar-nav">
				
				<li class="nav-item"><a class="nav-link"
					href="candidateRegister.jsp">Candidate Registration</a></li>
					<li class="nav-item"><a class="nav-link"
					href="ManageConstituencyControl">Manage Constituency</a></li>
				<li class="nav-item"><a class="nav-link" href="ViewAllResultsControl">View
						Results</a></li>
			    <li class="nav-item">
  <a class="nav-link text-warning" href="#" data-bs-toggle="modal" data-bs-target="#logoutModal">
    <i class="bi bi-box-arrow-right me-1"></i>Logout
  </a>
</li>
			</ul>
		</div>
	</nav>

	<!-- Dashboard Info Boxes -->
	<div class="container mt-5">
		<div class="row g-4 text-center">

			<div class="col-md-3">
				<a href="GetAllUserControl" class="info-link">
					<div class="info-box">
						<i class="bi bi-people-fill fs-1 text-primary"></i>
						<div class="info-title">Total Users</div>
 						<div class="info-value"><%=totalUserCount %></div> 
					</div>
				</a>
			</div>

			<div class="col-md-3">
				<a href="GetAllCandidatesControl" class="info-link">
					<div class="info-box">
						<i class="bi bi-person-badge-fill fs-1 text-success"></i>
						<div class="info-title">Total Candidates</div>
 						<div class="info-value"><%=totalCandidates.size()%></div> 
					</div>
				</a>
			</div>

			<div class="col-md-3">
				<a href="VotesPolledControl" class="info-link">
					<div class="info-box">
						<i class="bi bi-check-circle-fill fs-1 text-danger"></i>
						<div class="info-title">votesPolled</div>
 						<div class="info-value"><%=votesPolled%></div>
					</div>
				</a>
			</div>

			<div class="col-md-3">
				<a href="VotingPercentageControl" class="info-link">
					<div class="info-box">
						<i class="bi bi-bar-chart-fill fs-1 text-warning"></i>
						<div class="info-title">Voters voted %</div>
 						<div class="info-value"><%= votingPercentage %>
						</div>
					</div>
				</a>
			</div>

		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
		<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<!-- Logout Confirmation Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1" aria-labelledby="logoutModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title" id="logoutModalLabel">Confirm Logout</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body text-center">
        <p>Are you sure you want to logout?</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <!-- ✅ This calls your servlet only if user confirms -->
        <a href="LogoutControl" class="btn btn-danger">Yes, Logout</a>
      </div>
    </div>
  </div>
</div>
</body>
</html>
