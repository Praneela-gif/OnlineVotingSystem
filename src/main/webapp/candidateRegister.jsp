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
    <h2>Candidate Registration</h2>
    <form name="registerForm" action="candidateRegisterControl" method="post" onsubmit="return validateForm();">
      
      <div class="form-group">
        <input type="text" name="fullname" id="fullname" class="form-control" placeholder="Full Name" required />
      </div>

      <div class="form-group">
        <input type="tel" name="mobile" id="mobile" class="form-control" placeholder="Mobile Number" pattern="[6-9]{1}[0-9]{9}" maxlength="10" required />
      </div>

      <div class="form-group">
        <input type="text" name="partyname" id="partyname" class="form-control" placeholder="Party Name" required />
      </div>

      <div class="form-group">
        <input type="email" name="email" id="email" class="form-control" placeholder="Email ID" required />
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
    </form>
  </div>
</div>
 

<!-- Success Modal -->
<div class="modal fade" id="successModal" tabindex="-1" aria-labelledby="modalTitle" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-success">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title" id="modalTitle">Registration Successful</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <p>Candidate <strong id="registeredCandidate"></strong> has been registered successfully!</p>
      </div>
    </div>
  </div>
</div>

<script>
document.getElementById("fullname").addEventListener("keypress",onlyChars);
document.getElementById("partyname").addEventListener("keypress",onlyChars);
document.getElementById("mobile").addEventListener("keypress",onlyNums);



function onlyChars(event){
	var c=event.which;
	if(!((c>=65&&c<=90)||(c>=97&&c<=122)||(c==8)||(c==32))){
		event.preventDefault();
	}
	function onlyNums(e){
		var n=event.which;
		 if (charCode < 48 || charCode > 57) {
			event.preventDefault();
		}
	}
}


</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
