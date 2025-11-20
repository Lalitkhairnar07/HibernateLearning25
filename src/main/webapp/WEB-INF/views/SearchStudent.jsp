<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student List</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
    }
    h2 {
        color: #333;
        margin-bottom: 10px;
    }
    table {
        width: 80%;
        border-collapse: collapse;
        margin: 20px 0;
    }
    th, td {
        border: 1px solid #ccc;
        padding: 10px;
        text-align: left;
    }
    th {
        background-color: #f2f2f2;
    }
    a {
        text-decoration: none;
        color: blue;
    }
</style>
</head>
<body>

<h2>Search Student Results</h2>

<table>
    <thead>
        <tr>
            <th>Student ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Batch Name</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="student" items="${students}">
            <tr>
                <td>${student.studentId}</td>
                <td>${student.firstName}</td>
                <td>${student.lastName}</td>
                <td>${student.email}</td>
                <td>${student.batchName}</td>
                <td>
                    <a href="viewstudent?studentId=${student.studentId}">VIEW</a> |
                    <a href="deletestudent?studentId=${student.studentId}"
                       onclick="return confirm('Are you sure you want to delete this student?');">
                       DELETE
                    </a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<c:if test="${empty students}">
    <p style="color:red;">No students found with that name.</p>
</c:if>

<a href="liststudent" style="text-decoration:none; color:white; background-color:#4CAF50; padding:8px 12px; border-radius:5px;">Back to Student List</a>

</body>
</html>
