<%@ page import="com.model.Candidate" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Candidate candidate = (Candidate) request.getAttribute("candidate");
    if (candidate == null) {
%>
    <h3 style="color:red;">Candidate details not found!</h3>
    <a href="GetAllCandidatesControl" class="btn btn-primary">Back to List</a>
<%
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Candidate</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-warning text-dark">
            <h4 class="mb-0">Edit Candidate</h4>
        </div>
        <div class="card-body">
            <form action="EditCandidateControl" method="post">
                <!-- Hidden ID -->
                <input type="hidden" name="candidateid" value="<%= candidate.getCanditid() %>">

                <div class="mb-3">
                    <label class="form-label">Candidate Name</label>
                    <input type="text" class="form-control" name="name" 
                           value="<%= candidate.getCname() %>" required>
                </div>

	<div class="mb-3">
                    <label class="form-label">Party</label>
                    <input type="text" class="form-control" name="party" 
                           value="<%= candidate.getPartyname() %>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="text" class="form-control" name="email" 
                           value="<%= candidate.getEmail() %>" required>
                </div>
	 			<div class="mb-3">
                    <label class="form-label">Mobile</label>
                    <input type="text" class="form-control" name="mobile" 
                           value="<%= candidate.getMobile() %>" required>
                </div>

                <div class="d-flex justify-content-between">
                    <a href="GetAllCandidatesControl" class="btn btn-secondary">Cancel</a>
                    <button type="submit" class="btn btn-success">Update Candidate</button>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>
