<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Course</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        form {
            background-color: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
            width: 350px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        select, input[type="text"] {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        input[type="submit"] {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <form action="saveCourse" method="post">
        <h2>Add Course</h2>

        <label for="name">Course Name</label>
        <select id="name" name="name">
            <option value="">-- Select Course --</option>
            <option value="Computer Technology">Computer Technology</option>
            <option value="Information Technology">Information Technology</option>
            <option value="Mechanical Engineering">Mechanical Engineering</option>
            <option value="Civil Engineering">Civil Engineering</option>
            <option value="Electrical Engineering">Electrical Engineering</option>
        </select>
        ${result.getFieldError("name").getDefaultMessage()}

        <label for="fees">Course Fees</label>
        <input type="text" id="fees" name="fees" >
		${result.getFieldError("fees").getDefaultMessage()}

        <label for="duration">Duration</label>
        <input type="text" id="duration" name="duration" >
		${result.getFieldError("duration").getDefaultMessage()}

        <input type="submit" value="Save Course">
    </form>
</body>
</html>
