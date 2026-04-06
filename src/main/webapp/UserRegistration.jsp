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

  <style>
    body {
      background: #f0f4f8;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .main-container {
      margin: 40px auto;
      max-width: 900px;
      background: #fff;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
      border-radius: 12px;
      overflow: hidden;
      display: flex;
    }
    .image-side {
      flex: 1;
      background: #eaf2ff;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 30px;
    }
    .image-side img {
      max-width: 250px;
    }
    .form-side {
      flex: 1;
      padding: 40px;
    }
    .form-side h2 {
      text-align: center;
      margin-bottom: 30px;
    }
    .form-group {
      margin-bottom: 20px;
    }
    .btn-custom {
      background: #007bff;
      color: white;
      font-weight: bold;
    }
    .btn-custom:hover {
      background: #0056b3;
    }
    .modal-body strong {
      color: green;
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
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Register" />
  </div>
  <div class="form-side">
    <h2>Register</h2>
    <form name="registerForm" action="UserRegistrationController" method="post" onsubmit="return validateForm();">
      
      <div class="form-group">
        <input type="text" name="fullname" id="fullname" class="form-control" placeholder="Full Name" required />
      </div>
      <div class="form-group">
        <input type="number" name="age" id="age" class="form-control" placeholder="Age (Must be >18)" required />
      </div>
      <div class="form-group">
        <input type="tel" id="mobile" name="mobile" class="form-control" placeholder="Mobile Number" maxlength="10" required />
      </div>
      <div class="form-group">
        <input type="text" name="username" class="form-control" placeholder="Username" required />
      </div>
      <div class="form-group">
        <input type="email" name="email" class="form-control" placeholder="Email ID" required />
      </div>
      <div class="form-group">
        <input type="password" id="password" name="password" class="form-control" placeholder="Password" required />
        <small id="passwordError" class="text-danger"></small>
      </div>
      <div class="form-group">
        <input type="password" name="cpassword" class="form-control" placeholder="Confirm Password" required />
      </div>

      <!-- NEW Constituency Dropdown -->
      <div class="form-group">
        <label for="constid">Select Constituency</label>
        <select name="constid" id="constid" class="form-control" required>
          <option value="">-- Select Constituency --</option>
          <%
            for(Constituency c : constituencyList){
          %>
             <option value="<%=c.getConstid()%>"><%=c.getConname()%></option>
          <%
            }
          %>
        </select>
      </div>

      <button type="submit" class="btn btn-custom w-100">Register</button>
      <p class="text-center mt-3">Already have an account? <a href="UserLogin.jsp">Login here</a></p>
     <p class="mt-2 text-center"><a href="home.jsp">← Back to Home</a></p>

    </form>
  </div>
</div>

<!-- Bootstrap Modal for success -->
<div class="modal fade" id="successModal" tabindex="-1" aria-labelledby="modalTitle" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-success">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title" id="modalTitle">Registration Successful</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <p>User <strong id="registeredUser"></strong> has been registered successfully!</p>
      </div>
    </div>
  </div>
</div>

<!-- Already Registered Modal -->
<div class="modal fade" id="alreadyRegisteredModal" tabindex="-1" aria-labelledby="alreadyModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-warning">
      <div class="modal-header bg-warning text-dark">
        <h5 class="modal-title" id="alreadyModalLabel">Already Registered</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        You are already registered with this email or username.
      </div>
    </div>
  </div>
</div>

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
      e.preventDefault(); // allow only numbers
    }
}

function validateForm() {
    const form = document.forms["registerForm"];
    const password = form["password"].value;
    const cpassword = form["cpassword"].value;
    const age = parseInt(form["age"].value);
    const error = document.getElementById("passwordError");

    // Password must start with capital, have lowercase, 1 digit, 1 special char, and length 6-12
    const passwordPattern = /^[A-Z][a-z]*(?=.*[0-9])(?=.*[@#$%^&*!]).{5,11}$/;

    if (age < 18) {
      alert("You must be at least 18 years old to register.");
      return false;
    }
    if (!passwordPattern.test(password)) {
      error.textContent = "Password must start with a capital, have lowercase, number, special char, and 6–12 chars.";
      return false;
    }
    if (password !== cpassword) {
      alert("Passwords do not match.");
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
