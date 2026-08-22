<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Tasks</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#ecf0f1;
}

.header{
    background:#2c3e50;
    color:white;
    padding:20px;
    text-align:center;
}

.container{
    width:90%;
    margin:40px auto;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#2c3e50;
}

table{
    width:100%;
    border-collapse:collapse;
}

table th{
    background:#3498db;
    color:white;
    padding:12px;
}

table td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background:#f8f8f8;
}

.btn{
    text-decoration:none;
    color:white;
    padding:6px 12px;
    border-radius:4px;
}

.edit{
    background:#27ae60;
}

.delete{
    background:#e74c3c;
}

.back{
    display:inline-block;
    margin-top:20px;
    text-decoration:none;
    background:#2c3e50;
    color:white;
    padding:10px 20px;
    border-radius:5px;
}

</style>

</head>

<body>

<div class="header">
    <h1>Task Manager</h1>
</div>

<div class="container">

<h2>View All Tasks</h2>

<table>

<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Description</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<c:forEach var="task" items="${taskList}">

<tr>
    <td>${task.id}</td>
    <td>${task.title}</td>
    <td>${task.description}</td>
    <td>${task.status}</td>
    <td>
        <a href="/editTask?id=${task.id}" class="btn edit">Edit</a>
        <a href="/deleteTask?id=${task.id}" class="btn delete">Delete</a>
    </td>
</tr>

</c:forEach>

</table>
</div>

</body>
</html>