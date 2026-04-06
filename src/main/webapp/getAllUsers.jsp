<%@ page import="java.util.*, com.model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Details</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<!-- Bootstrap Icons (optional) -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
	rel="stylesheet" />

<style>
body {
	background: linear-gradient(to right, #e3f2fd, #f1f8e9);
	font-family: 'Segoe UI', sans-serif;
}

.table-container {
	background-color: #ffffff;
	padding: 30px;
	border-radius: 20px;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
	margin-top: 50px;
}

h2 {
	color: #0d6efd;
	font-weight: 600;
	margin-bottom: 30px;
	text-shadow: 1px 1px 1px rgba(0, 0, 0, 0.1);
}

th {
	background-color: #0d6efd !important;
	color: #fff !important;
}

tr:hover {
	background-color: #f0f8ff;
}

td {
	vertical-align: middle;
}

.btn-back {
	background-color: #6c757d;
	color: white;
	padding: 8px 20px;
	border-radius: 10px;
	text-decoration: none;
	transition: 0.3s ease;
}

.btn-back:hover {
	background-color: #495057;
	text-decoration: none;
}

.empty-msg {
	font-style: italic;
	color: #888;
}

.bi-arrow-left-circle {
	margin-right: 5px;
}
</style>
</head>
<body>
	<div class="container">
		<div class="table-container">
			<h2 class="text-center">All Registered Users</h2>

			<table
				class="table table-bordered table-hover text-center align-middle">
				<thead>
					<tr>
						<th>ID</th>
						<th>Full Name</th>
						<th>Username</th>
						<th>Age</th>
						<th>Email</th>
						<th>Mobile</th>
					</tr>
				</thead>
				<tbody>
					<%
					List<User> userList = (List<User>) request.getAttribute("userList");
					if (userList != null && !userList.isEmpty()) {
						for (User user : userList) {
					%>
					<tr>
						<td><%=user.getUserid()%></td>
						<td><%=user.getFullname()%></td>
						<td><%=user.getUsername()%></td>
						<td><%=user.getAge()%></td>
						<td><%=user.getEmail()%></td>
						<td><%=user.getMobile()%></td>
					</tr>
					<%
					}
					} else {
					%>
					<tr>
						<td colspan="6" class="empty-msg">No users found in the
							database.</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>

			<div class="text-center mt-4">
				<a href="adminDashboard.jsp" class="btn btn-back"> <i
					class="bi bi-arrow-left-circle"></i>Back to Dashboard
				</a>
			</div>
		</div>
	</div>
</body>
</html>