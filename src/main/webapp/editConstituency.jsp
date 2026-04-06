<%@ page import="com.model.Constituency" %>
<%
    Constituency c = (Constituency) request.getAttribute("constituency");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Constituency</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<div class="container mt-5">
    <h3>Edit Constituency</h3>
    <form action="EditConstituencyControl" method="post" onsubmit="return confirm('Do you want to update this constituency?');">
        <input type="hidden" name="constid" value="<%=c.getConstid()%>"/>
        
        <div class="mb-3">
            <label class="form-label">Constituency Name</label>
            <input type="text" name="conname" class="form-control" value="<%=c.getConname()%>" required/>
        </div>

        <button type="submit" class="btn btn-primary">Update</button>
        <a href="ManageConstituencyControl" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>
