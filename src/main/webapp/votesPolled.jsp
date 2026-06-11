<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Candidate" %>
<%
    String adminname = (String) session.getAttribute("adminname");
    if (adminname == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    List<Candidate> votedCandidates = (List<Candidate>) request.getAttribute("votedCandidates");
    Integer totalPolledVotesObj = (Integer) request.getAttribute("totalPolledVotes");
    int totalPolledVotes = (totalPolledVotesObj != null) ? totalPolledVotesObj : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Votes Polled Details</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            min-height: 100vh;
        }
        .main-card {
            background: rgba(255, 255, 255, 0.95);
            border: none;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 15px;
            transition: transform 0.2s;
        }
        .stat-card:hover {
            transform: translateY(-3px);
        }
        .header-gradient {
            background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }
        .table-custom th {
            background-color: #6a11cb !important;
            color: white !important;
            font-weight: 600;
            border: none;
        }
        .table-custom td {
            vertical-align: middle;
        }
        .back-btn {
            background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
            color: white;
            border: none;
            font-weight: 600;
            padding: 12px 30px;
            border-radius: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(106, 17, 203, 0.4);
        }
        .back-btn:hover {
            background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(37, 117, 252, 0.5);
        }
    </style>
</head>
<body class="py-5">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            
            <!-- Main Content Card -->
            <div class="card main-card p-4 p-md-5">
                
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-5">
                    <div>
                        <h1 class="header-gradient mb-1">Votes Polled Standings</h1>
                        <p class="text-muted">Live candidate standings based on cast votes.</p>
                    </div>
                    <a href="adminDashboard.jsp" class="btn back-btn d-flex align-items-center mt-3 mt-md-0">
                        <i class="bi bi-arrow-left-circle-fill me-2 fs-5"></i> Back to Dashboard
                    </a>
                </div>

                <!-- Stats Counters row -->
                <div class="row g-4 mb-5">
                    <div class="col-md-6">
                        <div class="card stat-card p-4 shadow-sm text-center">
                            <i class="bi bi-envelope-open-fill fs-1 mb-2"></i>
                            <h4 class="mb-1 text-white-50">Total Votes Polled</h4>
                            <h2 class="display-6 fw-bold"><%= totalPolledVotes %></h2>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card stat-card p-4 shadow-sm text-center" style="background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);">
                            <i class="bi bi-people-fill fs-1 mb-2"></i>
                            <h4 class="mb-1 text-white-50">Voted Candidates</h4>
                            <h2 class="display-6 fw-bold"><%= (votedCandidates != null) ? votedCandidates.size() : 0 %></h2>
                        </div>
                    </div>
                </div>

                <!-- Table Section -->
                <% if (votedCandidates == null || votedCandidates.isEmpty()) { %>
                    <div class="text-center py-5">
                        <i class="bi bi-inbox-fill text-muted display-1 mb-3"></i>
                        <h4 class="text-muted">No votes have been polled yet!</h4>
                        <p class="text-muted">Once users cast their votes, they will appear here in real-time.</p>
                    </div>
                <% } else { %>
                    <div class="table-responsive rounded-3 overflow-hidden shadow-sm border">
                        <table class="table table-hover table-custom mb-0">
                            <thead>
                                <tr class="text-center">
                                    <th>Rank</th>
                                    <th class="text-start">Candidate Name</th>
                                    <th>Party</th>
                                    <th>Votes Received</th>
                                    <th>Vote Share %</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                    int rank = 1;
                                    for (Candidate c : votedCandidates) { 
                                        double voteShare = 0.0;
                                        if (totalPolledVotes > 0) {
                                            voteShare = ((double) c.getVotes() / totalPolledVotes) * 100;
                                        }
                                %>
                                    <tr class="text-center">
                                        <td class="fw-bold text-muted fs-5"><%= rank++ %></td>
                                        <td class="text-start fw-semibold py-3 fs-5 text-dark">
                                            <i class="bi bi-person-circle text-primary me-2"></i> <%= c.getCname() %>
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary px-3 py-2 rounded-pill fs-6"><%= c.getPartyname() %></span>
                                        </td>
                                        <td>
                                            <span class="badge bg-danger px-3 py-2 fs-6 rounded-3"><%= c.getVotes() %></span>
                                        </td>
                                        <td style="min-width: 180px;">
                                            <div class="d-flex align-items-center justify-content-center">
                                                <div class="progress flex-grow-1 me-3" style="height: 10px; border-radius: 5px;">
                                                    <div class="progress-bar progress-bar-striped progress-bar-animated bg-success" 
                                                         role="progressbar" 
                                                         style="width: <%= voteShare %>%; border-radius: 5px;" 
                                                         aria-valuenow="<%= voteShare %>" 
                                                         aria-valuemin="0" 
                                                         aria-valuemax="100">
                                                    </div>
                                                </div>
                                                <span class="fw-bold text-success"><%= String.format("%.1f", voteShare) %>%</span>
                                            </div>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>

            </div>
            
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
