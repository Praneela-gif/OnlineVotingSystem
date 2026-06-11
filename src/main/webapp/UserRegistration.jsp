<%@ page import="java.util.*, com.dao.ConstituencyDAO, com.model.Constituency" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>User Registration - Online Voting System</title>

  <!-- Bootstrap & FontAwesome -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

  <style>
    body {
      background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 30px 15px;
    }
    .main-container {
      max-width: 950px;
      width: 100%;
      background: rgba(255, 255, 255, 0.95);
      box-shadow: 0 20px 45px rgba(0, 0, 0, 0.3);
      border-radius: 24px;
      overflow: hidden;
      display: flex;
      backdrop-filter: blur(10px);
      border: 1px solid rgba(255, 255, 255, 0.2);
      animation: fadeIn 0.6s cubic-bezier(0.16, 1, 0.3, 1) both;
    }
    .image-side {
      flex: 1;
      background: linear-gradient(135deg, rgba(30, 60, 114, 0.85) 0%, rgba(42, 82, 152, 0.85) 100%),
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
      background: linear-gradient(90deg, #ff9966, #ff5e62);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      margin-bottom: 20px;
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
      color: #1e3c72;
      margin-bottom: 25px;
      text-align: center;
    }
    .form-group {
      margin-bottom: 18px;
    }
    .input-group-text {
      background-color: #f1f5f9;
      border: 1px solid #cbd5e1;
      border-radius: 10px 0 0 10px;
      color: #64748b;
      min-width: 45px;
      justify-content: center;
    }
    .form-control, .form-select {
      border-radius: 0 10px 10px 0;
      border: 1px solid #cbd5e1;
      font-size: 15px;
      padding: 10px 12px;
    }
    .form-control:focus, .form-select:focus {
      box-shadow: none;
      border-color: #2575fc;
    }
    .btn-custom {
      background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
      color: white;
      font-weight: bold;
      border: none;
      border-radius: 10px;
      padding: 12px;
      box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
      transition: all 0.3s ease;
    }
    .btn-custom:hover {
      background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
      color: white;
      transform: translateY(-1px);
      box-shadow: 0 6px 20px rgba(37, 117, 252, 0.4);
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
    <i class="bi bi-person-badge-fill"></i>
    <h2>Secure Voter Sign Up</h2>
    <p class="text-white-50 px-2 mt-2">Get registered to cast your digital ballot. Your identity is fully encrypted and secure.</p>
  </div>
  <div class="form-side">
    <h2>Voter Registration</h2>
    <form name="registerForm" action="UserRegistrationController" method="post" onsubmit="return validateForm();">
      
      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-user-tag"></i></span>
          <input type="text" name="fullname" id="fullname" class="form-control" placeholder="Full Name" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
          <input type="number" name="age" id="age" class="form-control" placeholder="Age (Must be 18 or above)" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-phone"></i></span>
          <input type="tel" id="mobile" name="mobile" class="form-control" placeholder="Mobile Number" maxlength="10" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-user-circle"></i></span>
          <input type="text" name="username" class="form-control" placeholder="Username" required />
        </div>
      </div>

      <div class="form-group">
        <div class="input-group">
          <span class="input-group-text"><i class="fas fa-envelope"></i></span>
          <input type="email" name="email" class="form-control" placeholder="Email ID" required />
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
          <span class="input-group-text"><i class="fas fa-shield-halved"></i></span>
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

      <button type="submit" class="btn btn-custom w-100 mt-2">Register as Voter</button>
      <p class="text-center mt-3 mb-1">Already registered? <a href="UserLogin.jsp">Login here</a></p>
      <p class="text-center mb-0"><a href="index.jsp" class="text-secondary"><i class="bi bi-arrow-left"></i> Home</a></p>

    </form>
  </div>
</div>

<!-- success modal -->
<div class="modal fade" id="successModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 rounded-4 shadow">
      <div class="modal-header bg-success text-white border-0 py-3 rounded-top-4">
        <h5 class="modal-title w-100 fw-bold text-center"><i class="bi bi-check-circle-fill me-2"></i>Registration Success</h5>
      </div>
      <div class="modal-body py-4 fs-5 text-center">
        User <strong id="registeredUser" class="text-success"></strong> registered successfully!<br/>
        Redirecting to login portal...
      </div>
    </div>
  </div>
</div>

<!-- Already Registered Modal -->
<div class="modal fade" id="alreadyRegisteredModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 rounded-4 shadow">
      <div class="modal-header bg-warning text-dark border-0 py-3 rounded-top-4">
        <h5 class="modal-title w-100 fw-bold text-center"><i class="bi bi-exclamation-triangle-fill me-2"></i>Already Registered</h5>
      </div>
      <div class="modal-body py-4 fs-5 text-center">
        A user already exists with this Email ID or Username. Please try another!
      </div>
      <div class="modal-footer border-0 justify-content-center pb-4">
        <button class="btn btn-warning px-4 rounded-3" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function onlychars(event){
	var ch=event.which;
	if(!((ch==8)||(ch==32)||(ch>=65&&ch<=90)||(ch>=97&&ch<=122))){
		event.preventDefault();
	}
}
function onlynums(e) {
    const charCode = e.which ? e.which : e.keyCode;
    if (charCode < 48 || charCode > 57) {
      e.preventDefault();
    }
}

function validateForm() {
    const form = document.forms["registerForm"];
    const password = form["password"].value;
    const cpassword = form["cpassword"].value;
    const age = parseInt(form["age"].value);
    const error = document.getElementById("passwordError");

    // Secure password pattern matching
    const passwordPattern = /^[A-Z](?=.*[a-z])(?=.*[0-9])(?=.*[@#$%^&*!]).{5,20}$/;

    if (age < 18) {
      alert("⚠️ You must be at least 18 years old to register.");
      return false;
    }
    if (!passwordPattern.test(password)) {
      error.textContent = "⚠️ Password must start with a Capital letter, have lowercase, a number, a special char, and be 6-20 characters.";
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
  const already = params.get("already");

  if (success === "true" && username) {
    document.getElementById("registeredUser").textContent = username;
    const modal = new bootstrap.Modal(document.getElementById("successModal"));
    modal.show();

    setTimeout(() => {
      window.location.href = "UserLogin.jsp";
    }, 3000);
  }

  if (already === "true") {
    const alreadyModal = new bootstrap.Modal(document.getElementById("alreadyRegisteredModal"));
    alreadyModal.show();
  }

  document.getElementById("mobile").addEventListener("keypress", onlynums);
  document.getElementById("fullname").addEventListener("keypress", onlychars);
};
</script>
</body>
</html>
