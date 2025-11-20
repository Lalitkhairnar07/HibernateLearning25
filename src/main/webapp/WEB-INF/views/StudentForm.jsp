<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background:#eef2f7; }
        .card { border-radius:12px; max-width:1250px; margin:auto; }
        .form-control, .form-select { height:40px; border-radius:6px; }
        textarea { border-radius:6px; }
        .section-title {
            font-size: 16px;
            font-weight: 600;
            border-left: 4px solid #0d6efd;
            padding-left: 8px;
            margin: 10px 0 5px 0;
        }
        .form-label{
        	margin-bottom:0px;
        }
    </style>
</head>

<body>

<div class="container mt-3">
    <div class="card shadow-sm p-4">

        <h4 class="text-center text-primary mb-3">Student Registration</h4>

        <form action="saveStudents" method="post" enctype="multipart/form-data">

            <!-- Use 3 columns so everything fits in one screen -->
            <div class="row g-3">

				
                <!-- PERSONAL -->
                
<!--                 <div class="section-title">Personal Information</div>
 -->
                <div class="col-md-4">
                    <label class="form-label">First Name</label>
                    <input type="text" name="firstName" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Last Name</label>
                    <input type="text" name="lastName" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Gender</label>
                    <select name="gender" class="form-select" required>
                        <option value="">Select</option>
                        <option>Male</option>
                        <option>Female</option>
                        <option>Other</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Contact Number</label>
                    <input type="number" name="contactNum" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Date of Birth</label>
                    <input type="date" name="dateOfBirth" class="form-control" required>
                </div>


                <!-- ACADEMIC -->
<!--                 <div class="section-title">Academic Details</div>
 -->
                <div class="col-md-4">
                    <label class="form-label">School / College</label>
                    <input type="text" name="school_college_name" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Standard</label>
                    <input type="text" name="standard" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Stream</label>
                    <input type="text" name="stream" class="form-control" required>
                </div>


                <!-- PARENTS -->
    <!--             <div class="section-title">Parents Information</div>
 -->
                <div class="col-md-4">
                    <label class="form-label">Father Name</label>
                    <input type="text" name="fatherName" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Father Contact</label>
                    <input type="number" name="fatherContactNum" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Mother Name</label>
                    <input type="text" name="motherName" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Mother Contact</label>
                    <input type="number" name="motherContactNum" class="form-control" required>
                </div>


                <!-- ADDRESS -->
    <!--             <div class="section-title">Address</div> -->
                <div class="col-md-12">
                    <label class="form-label">Address</label>
                  
                    <textarea name="address" rows="2" class="form-control" required></textarea>
                </div>


                <!-- PROFILE --><!-- 
                <div class="section-title">Profile Picture</div> -->
                <div class="col-md-4">
                    <input type="file" name="profilePicURL" class="form-control" accept="image/*">
                </div>

            </div>

            <button type="submit" class="btn btn-success w-100 mt-3">Submit</button>

        </form>

    </div>
</div>

</body>
</html>
