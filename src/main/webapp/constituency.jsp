<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*, com.dao.ConstituencyDAO, com.model.Constituency"%>
<!DOCTYPE html>
<html>
<head>
<title>Manage Constituencies</title>
<style>
  /* Smooth popup animation */
  .modal-content {
    border-radius: 15px;
    animation: popupIn 0.4s ease;
  }

  @keyframes popupIn {
    from { transform: scale(0.8); opacity: 0; }
    to { transform: scale(1); opacity: 1; }
  }

  /* Custom colors for modal headers */
  .modal-header.bg-success {
    background: linear-gradient(45deg, #28a745, #218838);
  }

  .modal-header.bg-danger {
    background: linear-gradient(45deg, #dc3545, #bd2130);
  }

  .modal-header.bg-warning {
    background: linear-gradient(45deg, #ffc107, #e0a800);
  }

  /* Message styling */
  #statusMessage {
    font-size: 1.1rem;
    font-weight: 500;
    text-align: center;
    padding: 10px 0;
  }

  /* Emoji size bigger */
  #statusMessage::first-letter {
    font-size: 1.5rem;
  }

  /* OK button rounded & shadow */
  .modal-footer .btn {
    border-radius: 25px;
    padding: 6px 20px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    transition: all 0.3s ease;
  }

  .modal-footer .btn:hover {
    transform: scale(1.05);
  }
</style>
	

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
	<!-- Add inside <head> before </head> -->
	<%
    String status = request.getParameter("status");
    if ("updated".equals(status)) {
%>
<script>
    alert("Constituency updated successfully!");
</script>
<%
    }
%>
	
<script>
	function submitAddForm() {
		document.getElementById("addForm").submit();
	}
</script>
</head>
<body class="p-4">
	<h2>Manage Constituencies</h2>
	<!-- Add New Constituency Form -->
	<form id="addForm" action="ManageConstituencyControl" method="post"
		class="mb-4">
		<div class="row g-3 align-items-center">
			<div class="col-auto">
				<input type="text" name="conname" class="form-control"
					placeholder="Constituency Name" required />
			</div>
			<div class="col-auto">
				<!-- Anchor tag styled as button -->
				<a href="javascript:void(0);" onclick="submitAddForm()"
					class="btn btn-primary">Add</a>
			</div>
			<div class="col text-end">
				<a href="adminDashboard.jsp" class="btn btn-secondary">Back</a>
			</div>
		</div>
	</form>
	<!-- Table of Constituencies -->
	<table class="table table-bordered table-striped">
		<thead>
			<tr>
				<th>Constituency ID</th>
				<th>Constituency Name</th>
				<th>Actions</th>
			</tr>
		</thead>
		<tbody>
			<%
			List<Constituency> list = (List<Constituency>) request.getAttribute("constituencies");
			if (list != null && !list.isEmpty()) {
				for (Constituency c : list) {
			%>
			<tr>
				<td><%=c.getConstid()%></td>
				<td><%=c.getConname()%></td>
				<td><a href="EditConstituencyControl?constid=<%=c.getConstid()%>"
   						class="btn btn-warning btn-sm">Edit</a>

					
					 <a href="DeleteConstituencyControl?constid=<%=c.getConstid()%>"
       					onclick="return confirm('Are you sure to delete this constituency?');"
      					 class="btn btn-danger btn-sm">Delete</a>
			</tr>
			<%
			}
			} else {
			%>
			<tr>
				<td colspan="3" class="text-center">No constituencies found.</td>
			</tr>
			<%
			}
			%>
		</tbody>
	</table>
	<!-- Bootstrap Modal -->
<div class="modal fade" id="statusModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content shadow-lg rounded-3">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title" id="statusTitle">Status</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body" id="statusMessage"></div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">OK</button>
      </div>
    </div>
  </div>
</div>

<script>
  <% if ("updated".equals(status)) { %>
    var message = "✅ Constituency updated successfully!";
    var title = "Success";
    var headerClass = "bg-success text-white";
  <% } else if ("deleted".equals(status)) { %>
    var message = "🗑 Constituency deleted successfully!";
    var title = "Deleted";
    var headerClass = "bg-danger text-white";
  <% } else if ("deleteFailed".equals(status)) { %>
    var message = "❌ Failed to delete constituency.";
    var title = "Error";
    var headerClass = "bg-warning text-dark";
  <% } else { %>
    var message = null;
  <% } %>

  if (message) {
    document.getElementById("statusMessage").innerHTML = message;
    document.getElementById("statusTitle").innerHTML = title;
    document.querySelector("#statusModal .modal-header").className = "modal-header " + headerClass;

    var myModal = new bootstrap.Modal(document.getElementById("statusModal"));
    myModal.show();
  }
</script>
	
</body>
</html>