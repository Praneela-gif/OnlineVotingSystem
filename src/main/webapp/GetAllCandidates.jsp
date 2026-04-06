<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.*, com.model.Candidate ,com.model.Constituency"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>All Candidates</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Bootstrap + Font Awesome -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f6f9;
	font-family: 'Segoe UI', sans-serif;
}

.table-container {
	margin-top: 50px;
	padding: 30px;
	background: white;
	border-radius: 16px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

th {
	background-color: #28a745;
	color: white;
}

tr:hover {
	background-color: #eefaf1;
}

.center-toast {
	position: fixed;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%);
	z-index: 9999;
}
</style>
</head>
<body>

	<div class="container">
		<div class="table-container">
			<div class="d-flex justify-content-between align-items-center mb-3">
				<h2 class="mb-0">
					<i class="fas fa-users"></i> All Candidates
				</h2>
				<a href="adminDashboard.jsp" class="btn btn-secondary"><i
					class="fas fa-arrow-left"></i> Back</a>
			</div>

			<table
				class="table table-bordered table-hover align-middle text-center">
				<thead>
					<tr>
						<th>Candidate Id</th>
						<th>Candidate Name</th>
						<th>Party Name</th>
						<th>Email</th>
						<th>Mobile Number</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>
					<%
					List<Candidate> candidates = (List<Candidate>) request.getAttribute("canditList");
					if (candidates == null || candidates.isEmpty()) {
					%>
					<tr>
						<td colspan="6" class="text-center text-muted fs-5"><i
							class="fas fa-info-circle"></i> No candidates found.</td>
					</tr>
					<%
					} else {
					for (Candidate c : candidates) {
						
					%>
					<tr>
						<td><%=c.getCanditid()%></td>
						<td><%=c.getCname()%></td>
						<td><%=c.getPartyname()%></td>
						<td><%=c.getEmail()%></td>
						<td><%=c.getMobile()%></td>
<%-- 						<td><%=c.getConname()%></td> --%>
						<td>
							<!-- Edit Button (Modal trigger) -->
							<button class="btn btn-primary btn-sm" data-bs-toggle="modal"
								data-bs-target="#editModal<%=c.getCanditid()%>">
								<i class="fas fa-edit"></i> Edit
							</button> <!-- Delete Button (Modal trigger) -->
							<button class="btn btn-danger btn-sm" data-bs-toggle="modal"
								data-bs-target="#deleteModal<%=c.getCanditid()%>">
								<i class="fas fa-trash-alt"></i> Delete
							</button>
						</td>
					</tr>

					<!-- Edit Modal -->
					<div class="modal fade" id="editModal<%=c.getCanditid()%>"
						tabindex="-1">
						<div class="modal-dialog modal-dialog-centered">
							<div class="modal-content">
								<div class="modal-header bg-primary text-white">
									<h5 class="modal-title">Edit Candidate</h5>
									<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
								</div>
								<form action="EditCandidateControl" method="post">
									<div class="modal-body">
										<input type="hidden" name="candidateid"
											value="<%=c.getCanditid()%>">

										<div class="mb-3">
											<label class="form-label">Candidate Name</label> <input
												type="text" class="form-control" name="cname"
												value="<%=c.getCname()%>" required>
										</div>

										<div class="mb-3">
											<label class="form-label">Party Name</label> <input
												type="text" class="form-control" name="partyname"
												value="<%=c.getPartyname()%>" required>
										</div>

										<div class="mb-3">
											<label class="form-label">Email</label> <input type="email"
												class="form-control" name="email" value="<%=c.getEmail()%>"
												required>
										</div>

										<div class="mb-3">
											<label class="form-label">Mobile Number</label> <input
												type="text" class="form-control" name="mobile"
												value="<%=c.getMobile()%>" required>
										</div>
<!-- 										<div class="mb-3"> -->
<!-- 											<label class="form-label">constituency</label> <input -->
<!-- 												type="text" class="form-control" name="constituency" -->
<%-- 												value="<%=c.getConname()%>" required> --%>
<!-- 										</div> -->
									</div>
									<div class="modal-footer">
										<button type="button" class="btn btn-secondary"
											data-bs-dismiss="modal">Cancel</button>
										<button type="submit" class="btn btn-primary">Save
											Changes</button>
									</div>
								</form>
							</div>
						</div>
					</div>

					<!-- Delete Modal -->
					<div class="modal fade" id="deleteModal<%=c.getCanditid()%>"
						tabindex="-1">
						<div class="modal-dialog modal-dialog-centered">
							<div class="modal-content">
								<div class="modal-header bg-danger text-white">
									<h5 class="modal-title">Confirm Delete</h5>
									<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
								</div>
								<div class="modal-body">
									Are you sure you want to delete <strong><%=c.getCname()%></strong>?
								</div>
								<div class="modal-footer">
									<button type="button" class="btn btn-secondary"
										data-bs-dismiss="modal">No</button>
									<a
										href="${pageContext.request.contextPath}/DeleteCandidateControl?candidateid=<%=c.getCanditid()%>"
										class="btn btn-danger"> Yes, Delete </a>
								</div>
							</div>
						</div>
					</div>

					<%
					}
					
					%>
				</tbody>
			</table>
		</div>
	</div>

	<!-- Success Toast -->
	<%
	String success = request.getParameter("success");
	String deleted = request.getParameter("deleted");
	if ("1".equals(success) || "1".equals(deleted)) {
		String message = "1".equals(success)
		? "<i class='fas fa-check-circle'></i> Candidate details updated successfully!"
		: "<i class='fas fa-check-circle'></i> Candidate deleted successfully!";
	%>
	<div class="center-toast">
		<div id="actionToast"
			class="toast align-items-center text-bg-success border-0"
			role="alert">
			<div class="d-flex">
				<div class="toast-body fs-5"><%=message%></div>
			</div>
		</div>
	</div>
	<%
	}
	}
	%>

	<!-- Scripts -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		document.addEventListener("DOMContentLoaded", function() {
			var toastEl = document.getElementById("actionToast");
			if (toastEl) {
				var toast = new bootstrap.Toast(toastEl, {
					delay : 5000
				});
				toast.show();
				setTimeout(function() {
					window.location.href = "GetAllCandidatesControl";
				}, 5000);
			}
		});
	</script>

</body>
</html>
