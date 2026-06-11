<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.ConstituencyDAO, com.model.Constituency"%>
<%
    String adminname = (String) session.getAttribute("adminname");
    if (adminname == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
    String status = request.getParameter("status");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Constituencies</title>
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
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
    backdrop-filter: blur(10px);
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
  .btn-custom-primary {
    background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
    color: white;
    border: none;
    font-weight: 600;
    padding: 10px 25px;
    border-radius: 8px;
    box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
    transition: all 0.3s ease;
  }
  .btn-custom-primary:hover {
    background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
    color: white;
    transform: translateY(-1px);
    box-shadow: 0 6px 20px rgba(37, 117, 252, 0.4);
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
  
  /* Smooth popup animation */
  .modal-content {
    border-radius: 15px;
    animation: popupIn 0.3s ease-out;
  }

  @keyframes popupIn {
    from { transform: scale(0.9); opacity: 0; }
    to { transform: scale(1); opacity: 1; }
  }

  /* Custom colors for modal headers */
  .modal-header.bg-success {
    background: linear-gradient(45deg, #28a745, #218838) !important;
  }

  .modal-header.bg-danger {
    background: linear-gradient(45deg, #dc3545, #bd2130) !important;
  }

  .modal-header.bg-warning {
    background: linear-gradient(45deg, #ffc107, #e0a800) !important;
  }

  #statusMessage {
    font-size: 1.1rem;
    font-weight: 500;
    text-align: center;
    padding: 15px 0;
  }
</style>
<script>
	function submitAddForm() {
		const nameInput = document.getElementById("conname").value.trim();
		if (nameInput === "") {
			alert("⚠️ Constituency Name cannot be empty.");
			return;
		}
		document.getElementById("addForm").submit();
	}
</script>
</head>
<body class="py-5">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="card main-card p-4 p-md-5">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-5 border-bottom pb-3">
                    <div>
                        <h2 class="header-gradient mb-1">Manage Constituencies</h2>
                        <p class="text-muted">Register and configure voting districts in the system.</p>
                    </div>
                    <a href="adminDashboard.jsp" class="btn btn-custom-secondary mt-3 mt-md-0">
                        <i class="bi bi-arrow-left-circle-fill me-1"></i> Back to Dashboard
                    </a>
                </div>

                <!-- Add New Constituency Form -->
                <form id="addForm" action="ManageConstituencyControl" method="post" class="row g-3 align-items-center mb-5 bg-light p-4 rounded-3 border">
                    <h5 class="fw-bold mb-3 text-secondary"><i class="bi bi-plus-circle-fill me-1 text-primary"></i> Add New Constituency</h5>
                    <div class="col-md-8">
                        <input type="text" name="conname" id="conname" class="form-control py-2" placeholder="Enter Constituency Name (e.g. District A)" required />
                    </div>
                    <div class="col-md-4">
                        <button type="button" onclick="submitAddForm()" class="btn btn-custom-primary w-100 py-2">
                            <i class="bi bi-file-earmark-plus-fill me-1"></i> Register Constituency
                        </button>
                    </div>
                </form>

                <!-- Table of Constituencies -->
                <div class="table-responsive rounded-3 overflow-hidden shadow-sm border">
                    <table class="table table-hover table-custom mb-0">
                        <thead>
                            <tr class="text-center">
                                <th>Constituency ID</th>
                                <th class="text-start">Constituency Name</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            List<Constituency> list = (List<Constituency>) request.getAttribute("constituencies");
                            if (list != null && !list.isEmpty()) {
                                for (Constituency c : list) {
                            %>
                            <tr class="text-center">
                                <td><span class="badge bg-light text-dark border px-3 py-2 fs-6">#<%=c.getConstid()%></span></td>
                                <td class="text-start fw-semibold py-3 text-dark"><%=c.getConname()%></td>
                                <td>
                                    <div class="d-flex justify-content-center gap-2">
                                        <a href="EditConstituencyControl?constid=<%=c.getConstid()%>" class="btn btn-warning btn-sm px-3 rounded-2 fw-semibold">
                                            <i class="bi bi-pencil-square me-1"></i> Edit
                                        </a>
                                        <a href="DeleteConstituencyControl?constid=<%=c.getConstid()%>" 
                                           onclick="return confirm('⚠️ Are you sure you want to delete this constituency? This might impact candidates and voters in this district.');"
                                           class="btn btn-danger btn-sm px-3 rounded-2 fw-semibold">
                                            <i class="bi bi-trash-fill me-1"></i> Delete
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                }
                            } else {
                            %>
                            <tr>
                                <td colspan="3" class="text-center text-muted py-5">
                                    <i class="bi bi-info-circle fs-1 mb-2 d-block"></i> No constituencies found in the database.
                                </td>
                            </tr>
                            <%
                            }
                            %>
                        </tbody>
                    </table>
                </div>

            </div>

        </div>
    </div>
</div>

<!-- Bootstrap Modal for statuses -->
<div class="modal fade" id="statusModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content shadow-lg border-0 rounded-4">
      <div class="modal-header text-white border-0 py-3 rounded-top-4">
        <h5 class="modal-title fw-bold" id="statusTitle">Status</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body py-4" id="statusMessage"></div>
      <div class="modal-footer border-0 justify-content-center pb-4">
        <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">OK</button>
      </div>
    </div>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  <% if ("updated".equals(status)) { %>
    var message = "✅ Constituency updated successfully!";
    var title = "Success";
    var headerClass = "bg-success text-white";
  <% } else if ("deleted".equals(status)) { %>
    var message = "🗑️ Constituency deleted successfully!";
    var title = "Deleted";
    var headerClass = "bg-danger text-white";
  <% } else if ("deleteFailed".equals(status)) { %>
    var message = "❌ Failed to delete constituency. Active candidates or voters are linked here.";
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
    
    // Clean URL parameter
    setTimeout(() => {
        const url = new URL(window.location.href);
        url.searchParams.delete('status');
        window.history.replaceState({}, document.title, url.toString());
    }, 100);
  }
</script>
</body>
</html>