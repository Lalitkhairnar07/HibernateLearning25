<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
    }
    h2 {
        color: #333;
        margin-bottom: 10px;
    }
    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .search-container {
        text-align: right;
    }
    input[type="text"] {
        padding: 8px;
        width: 250px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    button {
        padding: 8px 12px;
        background-color: #4CAF50;
        border: none;
        color: white;
        border-radius: 4px;
        cursor: pointer;
    }
    button:hover {
        background-color: #45a049;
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

<div class="header">
    <h2>Student List</h2>
    
    <!-- 🔍 Search Form (Right side) -->
    <div class="search-container">
        <form action="searchstudent" method="post">
            <input type="text" name="firstName" placeholder="Search..." value="${param.keyword}">
            <button type="submit">Search</button>
            <a href="liststudent" style="margin-left:10px; color:red;">Clear</a>
        </form>
    </div>
</div>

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
                    </a> |
                    <a href="editstudent?studentId=${student.studentId}">EDIT</a> 
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>
