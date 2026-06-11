<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.model.Constituency" %>
<%@ page import="com.dao.ConstituencyDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Candidate Registration - Online Voting System</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

  <style>
    body {
      background: linear-gradient(135deg, #111827 0%, #1f2937 100%);
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 30px 15px;
      color: #f3f4f6;
    }
    .main-container {
      max-width: 950px;
      width: 100%;
      background: rgba(255, 255, 255, 0.95);
      box-shadow: 0 20px 45px rgba(0, 0, 0, 0.5);
      border-radius: 24px;
      overflow: hidden;
      display: flex;
      backdrop-filter: blur(10px);
      border: 1px solid rgba(255, 255, 255, 0.1);
      animation: fadeIn 0.6s cubic-bezier(0.16, 1, 0.3, 1) both;
      color: #111827;
    }
    .image-side {
      flex: 1;
      background: linear-gradient(135deg, rgba(31, 41, 55, 0.85) 0%, rgba(17, 24, 39, 0.85) 100%),
                  url('https://img.freepik.com/free-vector/election-voting-concept-illustration_114360-7628.jpg') no-repeat center center;
      background-size: cover;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      padding: 40px;
      color: white;
      text-align: center;
    }
    .image-side i {
      font-size: 80px;
      color: #f59e0b;
      margin-bottom: 20px;
      text-shadow: 0 4px 10px rgba(0,0,0,0.3);
    }
    .image-side h2 {
      font-weight: 800;
      text-shadow: 0 2px 4px rgba(0,0,0,0.2);
    }
    .form-side {
      flex: 1.2;
      padding: 45px;
      background: #ffffff;
    }
    .form-side h2 {
      font-weight: 800;
      color: #1f2937;
      margin-bottom: 25px;
      text-align: center;
    }
    .form-group {
      margin-bottom: 18px;
    }
    .input-group-text {
      background-color: #f3f4f6;
      border: 1px solid #d1d5db;
      border-radius: 10px 0 0 10px;
      color: #4b5563;
      min-width: 45px;
      justify-content: center;
    }
    .form-control, .form-select {
      border-radius: 0 10px 10px 0;
      border: 1px solid #d1d5db;
      font-size: 15px;
      padding: 10px 12px;
    }
    .form-control:focus, .form-select:focus {
      box-shadow: none;
      border-color: #f59e0b;
    }
    .btn-custom {
      background: linear-gradient(90deg, #f59e0b 0%, #d97706 100%);
      color: white;
      font-weight: bold;
      border: none;
      border-radius: 10px;
      padding: 12px;
      box-shadow: 0 4px 15px rgba(217, 119, 6, 0.3);
      transition: all 0.3s ease;
    }
    .btn-custom:hover {
      background: linear-gradient(90deg, #d97706 0%, #b45309 100%);
      color: white;
      transform: translateY(-1px);
      box-shadow: 0 6px 20px rgba(217, 119, 6, 0.4);
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }
    @media (max-width: 900px) {
      .main-container {
        flex-direction: column;
        max-width: 95%;
      }
      .image-side {
        display: none;
      }
      .form-side {
        padding: 35px 20px;
      }
    }
  </style>
</head>
<body>
<%
   // Fetch constituency list
   ConstituencyDAO dao = new ConstituencyDAO();
   List<Constituency> constituencyList = dao.getAllConstituencies();
%>

<div class="main-container">
  <div class="image-side">
    <i class="fa-solid fa-user-tie"></i>
    <h2>Candidate Registration</h2>
    <p class="text-white-50 px-2 mt-2">Nominate candidates to join the democratic process. All registrations require official verification.</p>
  </div>

  <div class="form-side">
    <h2>Register Candidate</h2>
    <form name="registerForm" action="candidateRegisterControl" method="post" onsubmit="return validateForm();">
      
      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-user"></i></span>
          <input type="text" name="fullname" id="fullname" class="form-control" placeholder="Full Name" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-phone"></i></span>
          <input type="tel" name="mobile" id="mobile" class="form-control" placeholder="Mobile Number (e.g. 9876543210)" pattern="[6-9]{1}[0-9]{9}" maxlength="10" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-flag"></i></span>
          <input type="text" name="partyname" id="partyname" class="form-control" placeholder="Party Name" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-envelope"></i></span>
          <input type="email" name="email" id="email" class="form-control" placeholder="Email ID" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-lock"></i></span>
          <input type="password" id="password" name="password" class="form-control" placeholder="Password" required />
        </div>
        <small id="passwordError" class="text-danger mt-1 d-block"></small>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-lock-open"></i></span>
          <input type="password" name="cpassword" class="form-control" placeholder="Confirm Password" required />
        </div>
      </div>

      <!-- Constituency Dropdown -->
      <div class="form-group">
        <label for="constid" class="form-label fw-bold text-secondary">Select Constituency</label>
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-map-location-dot"></i></span>
          <select name="constid" id="constid" class="form-select" required style="border-radius: 0 10px 10px 0;">
            <option value="">-- Choose Constituency --</option>
            <%
              if (constituencyList != null) {
                for(Constituency c : constituencyList){
            %>
               <option value="<%=c.getConstid()%>"><%=c.getConname()%></option>
            <%
                }
              }
            %>
          </select>
        </div>
      </div>

      <button type="submit" class="btn btn-custom w-100 mt-2">Register Candidate</button>
      <p class="text-center mt-3 mb-0"><a href="adminDashboard.jsp" class="text-secondary text-decoration-none fw-semibold"><i class="bi bi-arrow-left"></i> Return to Admin Dashboard</a></p>
    </form>
  </div>
</div>

<!-- Success Modal -->
<div class="modal fade" id="successModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 rounded-4 shadow">
      <div class="modal-header bg-success text-white border-0 py-3 rounded-top-4">
        <h5 class="modal-title w-100 fw-bold text-center"><i class="bi bi-check-circle-fill me-2"></i>Registration Successful</h5>
      </div>
      <div class="modal-body py-4 fs-5 text-center">
        Candidate <strong id="registeredCandidate" class="text-success"></strong> registered successfully!
      </div>
      <div class="modal-footer border-0 justify-content-center pb-4">
         <button class="btn btn-success px-4 rounded-3" onclick="window.location.href='GetAllCandidatesControl'">View Candidate List</button>
      </div>
    </div>
  </div>
</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Prevent numbers and special characters in full name and party name
function onlyChars(event){
	const charCode = event.which ? event.which : event.keyCode;
	if(!((charCode==8)||(charCode==32)||(charCode>=65&&charCode<=90)||(charCode>=97&&charCode<=122))){
		event.preventDefault();
	}
}

// Prevent non-number input in mobile number field
function onlyNums(event){
	const charCode = event.which ? event.which : event.keyCode;
	if (charCode < 48 || charCode > 57) {
		event.preventDefault();
	}
}

function validateForm() {
    const form = document.forms["registerForm"];
    const password = form["password"].value;
    const cpassword = form["cpassword"].value;
    const error = document.getElementById("passwordError");

    // Secure password: starts uppercase, contains lowercase, number, special character, length 6-20
    const passwordPattern = /^[A-Z](?=.*[a-z])(?=.*[0-9])(?=.*[@#$%^&*!]).{5,20}$/;

    if (!passwordPattern.test(password)) {
      error.textContent = "⚠️ Password must start with uppercase and contain lowercase, numbers, and a special character.";
      return false;
    }
    if (password !== cpassword) {
      alert("⚠️ Passwords do not match.");
      return false;
    }
    return true;
}

window.onload = function () {
  const params = new URLSearchParams(window.location.search);
  const success = params.get("success");
  const username = params.get("username");

  if (success === "true" && username) {
    document.getElementById("registeredCandidate").textContent = username;
    const modal = new bootstrap.Modal(document.getElementById("successModal"));
    modal.show();
  }

  document.getElementById("fullname").addEventListener("keypress", onlyChars);
  document.getElementById("partyname").addEventListener("keypress", onlyChars);
  document.getElementById("mobile").addEventListener("keypress", onlyNums);
};
</script>
</body>
</html>
