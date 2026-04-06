<%@ page import="java.util.*, com.model.Candidate, com.model.Constituency" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Election Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
<div class="container">

    <h2 class="mb-4">View Election Results</h2>

    <!-- Constituency Dropdown -->
    <form action="ViewAllResultsControl" method="get" class="mb-4">
        <label for="constid" class="form-label">Select Constituency:</label>
        <select name="constid" id="constid" class="form-select w-50 d-inline">
            <option value="">-- Select --</option>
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
        <button type="submit" class="btn btn-primary ms-2">Show Results</button>
         <!-- Back button -->
    <a href="UserDashboard.jsp" class="btn btn-secondary ms-2">Back</a>
    </form>

    <!-- Results Table -->
    <%
        List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
        if (candidates == null) {
    %>
        <div class="alert alert-info"> Please select a constituency to see results.</div>
    <%
        } else if (candidates.isEmpty()) {
    %>
        <div class="alert alert-warning"> No candidates found for this constituency.</div>
    <%
        } else {
    %>
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Candidate ID</th>
                    <th>Name</th>
                    <th>Party</th>
                    <th>Votes</th>
                </tr>
            </thead>
            <tbody>
            <% for (Candidate c : candidates) { %>
                <tr>
                    <td><%= c.getCanditid() %></td>
                    <td><%= c.getCname() %></td>
                    <td><%= c.getPartyname() %></td>
                    <td><%= c.getVotes() %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    <%
        }
    %>
</div>
</body>
</html>
