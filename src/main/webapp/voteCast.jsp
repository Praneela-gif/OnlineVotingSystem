<%@ page import="java.util.*, com.model.Candidate"%>
<%
List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
Boolean hasUserVoted = (Boolean) session.getAttribute("hasUserVoted");
if (hasUserVoted == null)
	hasUserVoted = false;
%>

<!DOCTYPE html>
<html>
<head>
<title>Cast Your Vote</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body style="background: linear-gradient(to right, #e3f2fd, #bbdefb);">

	<div class="container mt-5">
		<div class="card shadow p-4 rounded-4">
			<h2 class="text-center mb-4 text-primary fw-bold">Cast Your Vote</h2>

			<%
			if (hasUserVoted) {
			%>
			<!-- Already Voted Modal -->
			<div class="modal fade" id="alreadyVotedModal" tabindex="-1">
				<div class="modal-dialog modal-dialog-centered">
					<div class="modal-content rounded-4">
						<div class="modal-header bg-danger text-white">
							<h5 class="modal-title">Vote Already Cast</h5>
						</div>
						<div class="modal-body text-center">⚠️ You have already cast
							your vote. Redirecting to home page...</div>
					</div>
				</div>
			</div>
			<%
			} else {
			%>
			<table class="table table-bordered table-hover text-center">
				<thead class="table-primary">
					<tr>
						<th>Candidate ID</th>
						<th>Full Name</th>
						<th>Party</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<%
					if (candidates != null && !candidates.isEmpty()) {
						for (Candidate c : candidates) {
					%>
					<tr>
						<td><%=c.getCanditid()%></td>
						<td><%=c.getCname()%></td>
						<td><%=c.getPartyname()%></td>
						<td><a href="VoteControl?candidateId=<%=c.getCanditid()%>"
							class="btn btn-success btn-sm voteBtn"
							data-cid="<%=c.getCanditid()%>" data-cname="<%=c.getCname()%>">
								Vote </a></td>

					</tr>
					<%
					}
					} else {
					%>
					<tr>
						<td colspan="4" class="text-danger fw-bold">There is no
							Candidate for this constituency</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
			<%
			}
			%>
		</div>
	</div>

	<!-- Confirm Vote Modal -->
	<div class="modal fade" id="confirmModal" tabindex="-1">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content rounded-4">
				<div class="modal-header bg-primary text-white">
					<h5 class="modal-title">Confirm Your Vote</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
				</div>
				<div class="modal-body">
					<p id="confirmText"></p>
				</div>
				<div class="modal-footer">
					<button class="btn btn-secondary" data-bs-dismiss="modal">No</button>
					<button class="btn btn-success" id="confirmYesBtn">Yes</button>
				</div>
			</div>
		</div>
	</div>

	<!-- Success Modal -->
	<div class="modal fade" id="successModal" tabindex="-1">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content rounded-4">
				<div class="modal-header bg-success text-white">
					<h5 class="modal-title">Vote Casted</h5>
				</div>
				<div class="modal-body text-center">✅ Your vote has been cast
					successfully!</div>
			</div>
		</div>
	</div>

	<script>
<%if (hasUserVoted) {%>
    let alreadyVotedModal = new bootstrap.Modal(document.getElementById("alreadyVotedModal"));
    alreadyVotedModal.show();
    setTimeout(() => {
        alreadyVotedModal.hide();
        window.location.href = "UserDashboard.jsp";
    }, 5000);
<%} else {%>
    let selectedCandidateid = null;
    let selectedCandidateName = null;
    
    document.querySelectorAll(".voteBtn").forEach(btn => {
        btn.addEventListener("click", function(event) {
            event.preventDefault(); // stop anchor navigation

            selectedCandidateid = this.getAttribute("data-cid");
            selectedCandidateName = this.getAttribute("data-cname");

            document.getElementById("confirmText").innerText =
                "Are you sure you want to vote for " + selectedCandidateName + "?";

            let confirmModal = new bootstrap.Modal(document.getElementById("confirmModal"));
            confirmModal.show();
        });
    });


    document.getElementById("confirmYesBtn").addEventListener("click", function() {
        // Call backend via fetch()
       fetch("VoteControl", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: "canditid=" + encodeURIComponent(selectedCandidateid)
})

        .then(res => res.text())
        .then(data => {
            bootstrap.Modal.getInstance(document.getElementById("confirmModal")).hide();
            let successModal = new bootstrap.Modal(document.getElementById("successModal"));
            successModal.show();
            setTimeout(() => {
                successModal.hide();
                window.location.href = "UserDashboard.jsp";
            }, 3000);
        });
    });
<%}%>
</script>

</body>
</html>
