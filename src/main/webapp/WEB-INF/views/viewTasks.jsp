<%@ page contentType="text/html;charset=UTF-8" language="java" %>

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

<tr>
    <td>1</td>
    <td>Learn Spring</td>
    <td>Practice Spring Boot Project</td>
    <td>Pending</td>
    <td>
        <a href="editTask" class="btn edit">Edit</a>
        <a href="#" class="btn delete">Delete</a>
    </td>
</tr>

<tr>
    <td>2</td>
    <td>MySQL</td>
    <td>Create Database</td>
    <td>Completed</td>
    <td>
        <a href="editTask" class="btn edit">Edit</a>
        <a href="#" class="btn delete">Delete</a>
    </td>
</tr>

</table>

<a href="/" class="back">Back to Home</a>

</div>

</body>
</html>