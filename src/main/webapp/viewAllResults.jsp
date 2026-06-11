<%@ page import="java.util.*, com.model.Candidate, com.model.Constituency" %>
<%
    // Dynamically calculate back button target based on who is logged in
    String backUrl = "index.jsp"; // default fallback
    if (session.getAttribute("adminname") != null) {
        backUrl = "adminDashboard.jsp";
    } else if (session.getAttribute("user") != null) {
        backUrl = "UserDashboard.jsp";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Election Results</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    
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
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
            backdrop-filter: blur(10px);
        }
        .header-gradient {
            background: linear-gradient(90deg, #1e3c72 0%, #2a5298 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }
        .table-custom th {
            background-color: #1e3c72 !important;
            color: white !important;
            font-weight: 600;
            border: none;
        }
        .table-custom td {
            vertical-align: middle;
        }
        .btn-custom-primary {
            background: linear-gradient(90deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            border: none;
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(30, 60, 114, 0.3);
            transition: all 0.3s ease;
        }
        .btn-custom-primary:hover {
            background: linear-gradient(90deg, #2a5298 0%, #1e3c72 100%);
            color: white;
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(30, 60, 114, 0.4);
        }
        .btn-custom-secondary {
            background: #6c757d;
            color: white;
            border: none;
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .btn-custom-secondary:hover {
            background: #5a6268;
            color: white;
            transform: translateY(-1px);
        }
    </style>
</head>
<body class="py-5">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="card main-card p-4 p-md-5">
                <div class="d-flex justify-content-between align-items-center mb-5 border-bottom pb-3">
                    <div>
                        <h2 class="header-gradient mb-1">Election Results Portal</h2>
                        <p class="text-muted">Select a constituency below to view real-time polling tallies.</p>
                    </div>
                    <i class="bi bi-bar-chart-fill text-primary fs-1"></i>
                </div>

                <!-- Constituency Dropdown Form -->
                <form action="ViewAllResultsControl" method="get" class="row g-3 align-items-end mb-5">
                    <div class="col-md-6">
                        <label for="constid" class="form-label fw-bold text-secondary">Select Constituency:</label>
                        <select name="constid" id="constid" class="form-select py-2">
                            <option value="">-- Select Constituency --</option>
                            <%
                                List<Constituency> constituencies = (List<Constituency>) request.getAttribute("constituencies");
                                Integer selectedConst = (Integer) request.getAttribute("constid");
                                if (constituencies != null) {
                                    for (Constituency cons : constituencies) {
                                        String selected = (selectedConst != null && selectedConst == cons.getConstid()) ? "selected" : "";
                            %>
                                <option value="<%= cons.getConstid() %>" <%= selected %>><%= cons.getConname() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    <div class="col-md-6 d-flex gap-2">
                        <button type="submit" class="btn btn-custom-primary flex-grow-1">
                            <i class="bi bi-search me-1"></i> Show Results
                        </button>
                        <a href="<%= backUrl %>" class="btn btn-custom-secondary px-4">
                            <i class="bi bi-arrow-left-circle-fill me-1"></i> Back
                        </a>
                    </div>
                </form>

                <!-- Results Table -->
                <%
                    List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
                    if (candidates == null) {
                %>
                    <div class="alert alert-info py-4 rounded-3 text-center border-0 bg-light shadow-sm">
                        <i class="bi bi-info-circle-fill fs-3 text-primary mb-2 d-block"></i>
                        <span class="fw-semibold">Please select a constituency from the dropdown above to view results.</span>
                    </div>
                <%
                    } else if (candidates.isEmpty()) {
                %>
                    <div class="alert alert-warning py-4 rounded-3 text-center border-0 bg-light shadow-sm">
                        <i class="bi bi-exclamation-triangle-fill fs-3 text-warning mb-2 d-block"></i>
                        <span class="fw-semibold">No candidates are registered for the selected constituency.</span>
                    </div>
                <%
                    } else {
                %>
                    <div class="table-responsive rounded-3 overflow-hidden shadow-sm border">
                        <table class="table table-hover table-custom mb-0">
                            <thead>
                                <tr class="text-center">
                                    <th>Candidate ID</th>
                                    <th class="text-start">Candidate Name</th>
                                    <th>Party Affiliation</th>
                                    <th>Votes Tallied</th>
                                </tr>
                            </thead>
                            <tbody>
                            <% for (Candidate c : candidates) { %>
                                <tr class="text-center">
                                    <td><span class="badge bg-light text-dark border px-3 py-2 fs-6">#<%= c.getCanditid() %></span></td>
                                    <td class="text-start fw-semibold py-3 text-dark"><%= c.getCname() %></td>
                                    <td><span class="badge bg-secondary px-3 py-2 rounded-pill fs-6"><%= c.getPartyname() %></span></td>
                                    <td><span class="badge bg-success px-4 py-2 fs-6 rounded-3"><%= c.getVotes() %></span></td>
                                </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>
                <%
                    }
                %>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
