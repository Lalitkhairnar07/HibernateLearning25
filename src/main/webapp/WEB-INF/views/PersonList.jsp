<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Person List</title>

<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f8f9fa;
}

.table-container {
	margin-top: 40px;
}

.table thead {
	background-color: #0d6efd;
	color: white;
}
</style>
</head>

<body>

	<div class="container table-container">
		<h2 class="text-center mb-4">Person List</h2>

		<div class="table-responsive shadow-lg rounded-3">
			<table class="table table-striped table-hover align-middle">
				<thead>
					<tr>
						<th>ID</th>
						<th>First Name</th>
						<th>Last Name</th>
						<th>Email</th>
						<th>Gender</th>
						<th>Role</th>
						<th>Action</th>
						<!-- New column -->
					</tr>
				</thead>

				<tbody>
					<c:forEach var="p" items="${students}">
						<tr>
							<td>${p.personId}</td>
							<td>${p.firstName}</td>
							<td>${p.lastName}</td>
							<td>${p.email}</td>
							<td>${p.gender}</td>
							<td>${p.role}</td>

							<!-- Action Button -->
							<td><a href="viewperson?personId=${p.personId}"
								class="btn btn-primary btn-sm"> View </a></td>

						</tr>
					</c:forEach>
				</tbody>

			</table>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
