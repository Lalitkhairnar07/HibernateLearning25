<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Student</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 30px;
    }
    .container {
        width: 400px;
        margin: auto;
        padding: 20px;
        border: 1px solid #ccc;
        border-radius: 10px;
        background-color: #f9f9f9;
    }
    h2 {
        text-align: center;
    }
    .field {
        margin-bottom: 10px;
    }
    .label {
        font-weight: bold;
    }
    a {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        background-color: #2196F3;
        color: white;
        padding: 8px 12px;
        border-radius: 5px;
    }
</style>
</head>
<body>

<div class="container">
    <h2>Student Details</h2>

    <div class="field"><span class="label">Student ID:</span> ${student.studentId}</div>
    <div class="field"><span class="label">First Name:</span> ${student.firstName}</div>
    <div class="field"><span class="label">Last Name:</span> ${student.lastName}</div>
    <div class="field"><span class="label">Email:</span> ${student.email}</div>
    <div class="field"><span class="label">Batch Name:</span> ${student.batchName}</div>

    <a href="liststudent">Back to List</a>
</div>

</body>
</html>
