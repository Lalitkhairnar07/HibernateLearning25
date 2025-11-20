<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>

<!-- Bootstrap 5 -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f2f6fc;
}

.card {
	border-radius: 15px;
}

.form-control, .form-select {
	height: 45px;
	border-radius: 10px;
}

textarea {
	border-radius: 10px;
}

.btn {
	height: 45px;
	border-radius: 10px;
	font-size: 17px;
}
</style>
</head>

<body>

	<div class="container d-flex justify-content-center mt-4">
		<div class="col-lg-7 col-md-9 col-sm-12">

			<div class="card shadow">
				<div class="card-header bg-primary text-white text-center">
					<h3 class="mb-0">Student Details</h3>
				</div>

				<div class="card-body p-4">

					<form action="saveStudentDetails" method="post"
						enctype="multipart/form-data">

						<!-- Select Student (Person) -->
						<div class="mb-3">
							<label class="form-label">Select Student</label> <select
								name="personEntity.personId" class="form-select" required>
								<option value="">-- Select Student --</option>

								<c:forEach var="p" items="${persons}">
									<option value="${p.personId}">${p.firstName}
										${p.lastName}</option>
								</c:forEach>

							</select>
						</div>

						<!-- Father Name -->
						<div class="mb-3">
							<label class="form-label">Father Name</label> <input type="text"
								name="fatherName" class="form-control"
								placeholder="Enter father name" required>
						</div>

						<!-- Father Contact -->
						<div class="mb-3">
							<label class="form-label">Father Contact No</label> <input
								type="number" name="fatherContactNum" class="form-control"
								placeholder="Enter contact number" required>
						</div>

						<!-- Mother Name -->
						<div class="mb-3">
							<label class="form-label">Mother Name</label> <input type="text"
								name="motherName" class="form-control"
								placeholder="Enter mother name" required>
						</div>

						<!-- Mother Contact -->
						<div class="mb-3">
							<label class="form-label">Mother Contact No</label> <input
								type="number" name="motherContactNum" class="form-control"
								placeholder="Enter contact number" required>
						</div>

						<!-- Address -->
						<div class="mb-3">
							<label class="form-label">Address</label>
							<textarea name="address" class="form-control" rows="3"
								placeholder="Enter address" required></textarea>
						</div>

						<!-- School / College Name -->
						<div class="mb-3">
							<label class="form-label">School / College Name</label> <input
								type="text" name="school_college_name" class="form-control"
								placeholder="Enter name" required>
						</div>

						<!-- Standard -->
						<div class="mb-3">
							<label class="form-label">Standard</label> <input type="text"
								name="standard" class="form-control"
								placeholder="Enter standard (e.g. 10th, FY BSc)" required>
						</div>

						<!-- Stream -->
						<div class="mb-3">
							<label class="form-label">Stream</label> <input type="text"
								name="stream" class="form-control"
								placeholder="Enter stream (e.g. Science/Commerce/Arts)" required>
						</div>

						<!-- Date of Birth -->
						<div class="mb-3">
							<label class="form-label">Date of Birth</label> <input
								type="date" name="dateOfBirth" class="form-control" required>
						</div>

						<!-- Profile Picture -->
						<div class="mb-3">
							<label class="form-label">Profile Picture</label> <input
								type="file" name="profilePicURL" class="form-control"
								accept="image/*">
						</div>

						<!-- Submit -->
						<button type="submit" class="btn btn-success w-100 mt-2">Save
							Details</button>

					</form>

				</div>
			</div>

		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
