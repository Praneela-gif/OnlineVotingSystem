<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
    String adminname = (String) session.getAttribute("adminname");
    if (adminname == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    // Voter stats
    Integer totalUsersObj = (Integer) request.getAttribute("totalUsers");
    int totalUsers = (totalUsersObj != null) ? totalUsersObj : 0;

    Integer votedUsersObj = (Integer) request.getAttribute("votedUsers");
    int votedUsers = (votedUsersObj != null) ? votedUsersObj : 0;

    Integer nonVotedUsersObj = (Integer) request.getAttribute("nonVotedUsers");
    int nonVotedUsers = (nonVotedUsersObj != null) ? nonVotedUsersObj : 0;

    Double votedUserPercentageObj = (Double) request.getAttribute("votedUserPercentage");
    double votedUserPercentage = (votedUserPercentageObj != null) ? votedUserPercentageObj : 0.0;

    Double nonVotedUserPercentageObj = (Double) request.getAttribute("nonVotedUserPercentage");
    double nonVotedUserPercentage = (nonVotedUserPercentageObj != null) ? nonVotedUserPercentageObj : 0.0;

    // Candidate stats
    Integer totalCandidatesObj = (Integer) request.getAttribute("totalCandidates");
    int totalCandidates = (totalCandidatesObj != null) ? totalCandidatesObj : 0;

    Integer votedCandidatesCountObj = (Integer) request.getAttribute("votedCandidatesCount");
    int votedCandidatesCount = (votedCandidatesCountObj != null) ? votedCandidatesCountObj : 0;

    Integer nonVotedCandidatesCountObj = (Integer) request.getAttribute("nonVotedCandidatesCount");
    int nonVotedCandidatesCount = (nonVotedCandidatesCountObj != null) ? nonVotedCandidatesCountObj : 0;

    Double votedCandPercentageObj = (Double) request.getAttribute("votedCandPercentage");
    double votedCandPercentage = (votedCandPercentageObj != null) ? votedCandPercentageObj : 0.0;

    Double nonVotedCandPercentageObj = (Double) request.getAttribute("nonVotedCandPercentage");
    double nonVotedCandPercentage = (nonVotedCandPercentageObj != null) ? nonVotedCandPercentageObj : 0.0;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Voting Percentage Statistics</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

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
	background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
	font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
	min-height: 100vh;
	color: #f8f9fa;
}

.main-card {
	background: rgb(255, 255, 255);
	backdrop-filter: blur(15px);
	border: 1px solid rgba(255, 255, 255, 0.15);
	border-radius: 24px;
	box-shadow: 0 20px 45px rgba(0, 0, 0, 0.3);
	color: #000000;
}

.section-card {
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 18px;
	padding: 25px;
	transition: all 0.3s ease;
}

.section-card:hover {
	transform: translateY(-3px);
	background: rgba(255, 255, 255, 0.08);
	border-color: rgba(255, 255, 255, 0.2);
}

.kpi-card {
	background: rgba(0, 0, 0, 0.2);
	border-radius: 12px;
	padding: 15px;
	text-align: center;
}

.back-btn {
	background: linear-gradient(90deg, #ff9966 0%, #ff5e62 100%);
	color: white;
	border: none;
	font-weight: 600;
	padding: 12px 30px;
	border-radius: 10px;
	transition: all 0.3s ease;
	box-shadow: 0 4px 15px rgba(255, 94, 98, 0.4);
}

.back-btn:hover {
	background: linear-gradient(90deg, #ff5e62 0%, #ff9966 100%);
	color: white;
	transform: translateY(-2px);
	box-shadow: 0 6px 20px rgba(255, 94, 98, 0.5);
}

.progress {
	background-color: rgba(255, 255, 255, 0.1) !important;
	height: 25px;
	border-radius: 50px;
	overflow: hidden;
	box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
}

.progress-bar-voted {
	background: linear-gradient(45deg, #11998e, #38ef7d);
}

.progress-bar-nonvoted {
	background: linear-gradient(45deg, #ea00d9, #711c91);
}

.header-glow {
	text-shadow: 0 0 15px rgba(255, 255, 255, 0.3);
	font-weight: 800;
}
</style>
</head>
<body class="py-5">

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-10">

				<!-- Premium Statistics Container -->
				<div class="card main-card p-4 p-md-5">

					<!-- Page Title Header -->
					<div
						class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-5">
						<div>
							<h1 class="header-glow mb-1 text-black">Voting Turnout
								Analytics</h1>
							<p class="text-black-50">Breakdown of system activity,
								registration, and candidate voting percentages.</p>
						</div>
						<a href="adminDashboard.jsp"
							class="btn back-btn d-flex align-items-center mt-3 mt-md-0">
							<i class="bi bi-arrow-left-circle-fill me-2 fs-5"></i> Back to
							Dashboard
						</a>
					</div>

					<div class="row g-4">

						<!-- SECTION 1: Voter (User) Turnout Statistics -->
						<div class="col-12">
							<div class="section-card">
								<h3 class="mb-4 text-warning d-flex align-items-center">
									<i class="bi bi-people-fill me-2"></i> Voter Registration &
									Turnout Breakdown
								</h3>

								<!-- KPI blocks -->
								<div class="row g-3 mb-4">
									<div class="col-md-4">
										<div class="kpi-card">
											<div class="text-black-50 small mb-1">Total Users
												Registered</div>
											<div class="fs-3 fw-bold text-info"><%= totalUsers %></div>
										</div>
									</div>
									<div class="col-md-4">
										<div class="kpi-card">
											<div class="text-black-50 small mb-1">Users Voted</div>
											<div class="fs-3 fw-bold text-success"><%= votedUsers %>
												<span class="fs-6">(<%= String.format("%.1f", votedUserPercentage) %>%)
												</span>
											</div>
										</div>
									</div>
									<div class="col-md-4">
										<div class="kpi-card">
											<div class="text-black-50 small mb-1">Users Non-Voted</div>
											<div class="fs-3 fw-bold text-danger"><%= nonVotedUsers %>
												<span class="fs-6">(<%= String.format("%.1f", nonVotedUserPercentage) %>%)
												</span>
											</div>
										</div>
									</div>
								</div>

								<!-- Progress Bar representation -->
								<h5 class="mb-2 text-black-50 small">Turnout Proportion:</h5>
								<div class="progress mb-3">
									<div
										class="progress-bar progress-bar-voted progress-bar-striped progress-bar-animated"
										role="progressbar" style="width: <%= votedUserPercentage %>%"
										aria-valuenow="<%= votedUserPercentage %>" aria-valuemin="0"
										aria-valuemax="100">
										<%= String.format("%.1f", votedUserPercentage) %>% Voted
									</div>
									<div class="progress-bar progress-bar-nonvoted"
										role="progressbar"
										style="width: <%= nonVotedUserPercentage %>%"
										aria-valuenow="<%= nonVotedUserPercentage %>"
										aria-valuemin="0" aria-valuemax="100">
										<%= String.format("%.1f", nonVotedUserPercentage) %>% Not
										Voted
									</div>
								</div>

								<!-- Detailed Summary Info -->
								<div class="d-flex justify-content-between text-black-50 small">
									<span><i class="bi bi-circle-fill text-success me-1"></i>
										Voted: <%= votedUsers %> Voters</span> <span><i
										class="bi bi-circle-fill text-danger me-1"></i> Non-Voted: <%= nonVotedUsers %>
										Voters</span>
								</div>
							</div>
						</div>

						<!-- SECTION 2: Candidate Statistics -->
						<div class="col-12">
							<div class="section-card">
								<h3 class="mb-4 text-warning d-flex align-items-center">
									<i class="bi bi-person-badge-fill me-2"></i> Candidate Voting
									Standings Breakdown
								</h3>

								<!-- KPI blocks -->
								<div class="row g-3 mb-4">
									<div class="col-md-4">
										<div class="kpi-card">
											<div class="text-black-50 small mb-1">Total Registered
												Candidates</div>
											<div class="fs-3 fw-bold text-info"><%= totalCandidates %></div>
										</div>
									</div>
									<div class="col-md-4">
										<div class="kpi-card">
											<div class="text-black-50 small mb-1">Voted Candidates
												(Votes &gt; 0)</div>
											<div class="fs-3 fw-bold text-success"><%= votedCandidatesCount %>
												<span class="fs-6">(<%= String.format("%.1f", votedCandPercentage) %>%)
												</span>
											</div>
										</div>
									</div>
									<div class="col-md-4">
										<div class="kpi-card">
											<div class="text-black-50 small mb-1">Non-Voted
												Candidates (Votes = 0)</div>
											<div class="fs-3 fw-bold text-danger"><%= nonVotedCandidatesCount %>
												<span class="fs-6">(<%= String.format("%.1f", nonVotedCandPercentage) %>%)
												</span>
											</div>
										</div>
									</div>
								</div>

								<!-- Progress Bar representation -->
								<h5 class="mb-2 text-black-50 small">Candidate Standing
									Proportion:</h5>
								<div class="progress mb-3">
									<div
										class="progress-bar progress-bar-voted progress-bar-striped progress-bar-animated"
										role="progressbar" style="width: <%= votedCandPercentage %>%"
										aria-valuenow="<%= votedCandPercentage %>" aria-valuemin="0"
										aria-valuemax="100">
										<%= String.format("%.1f", votedCandPercentage) %>% Voted
									</div>
									<div class="progress-bar progress-bar-nonvoted"
										role="progressbar"
										style="width: <%= nonVotedCandPercentage %>%"
										aria-valuenow="<%= nonVotedCandPercentage %>"
										aria-valuemin="0" aria-valuemax="100">
										<%= String.format("%.1f", nonVotedCandPercentage) %>% Not
										Voted
									</div>
								</div>

								<!-- Detailed Summary Info -->
								<div class="d-flex justify-content-between text-black-50 small">
									<span><i class="bi bi-circle-fill text-success me-1"></i>
										Voted For: <%= votedCandidatesCount %> Candidates</span> <span><i
										class="bi bi-circle-fill text-danger me-1"></i> Not Voted For:
										<%= nonVotedCandidatesCount %> Candidates</span>
								</div>
							</div>
						</div>

					</div>

				</div>

			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
