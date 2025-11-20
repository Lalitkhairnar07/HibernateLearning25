<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Person</title>

<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f8f9fa;
}

.card {
	border-radius: 15px;
}

.label {
	font-weight: bold;
}
</style>
</head>

<body>

	<div class="container mt-5">

		<div class="row justify-content-center">
			<div class="col-md-6">

				<div class="card shadow-lg p-4">
					<h3 class="text-center mb-4">Person Details</h3>

					<p>
						<span class="label">ID: </span> ${person.personId}
					</p>
					<p>
						<span class="label">First Name: </span> ${person.firstName}
					</p>
					<p>
						<span class="label">Last Name: </span> ${person.lastName}
					</p>
					<p>
						<span class="label">Email: </span> ${person.email}
					</p>
					<p>
						<span class="label">Gender: </span> ${person.gender}
					</p>
					<p>
						<span class="label">Role: </span> ${person.role}
					</p>

					<div class="text-center mt-4">
						<a href="/studentlist" class="btn btn-primary">Back to List</a>
					</div>
				</div>

			</div>
		</div>

	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html> 
