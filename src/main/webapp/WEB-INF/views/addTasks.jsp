<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>Add Tasks</title>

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
    text-align:center;
    padding:20px;

}

.container{

    width:500px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;

}

h2{

    text-align:center;
    margin-bottom:25px;
    color:#2c3e50;

}

label{

    display:block;
    margin-top:15px;
    margin-bottom:5px;
    font-weight:bold;

}

input,textarea,select{

    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;

}

textarea{

    resize:none;
    height:100px;

}

.btn{

    width:100%;
    padding:12px;
    margin-top:20px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:5px;
    font-size:17px;
    cursor:pointer;

}

.btn:hover{

    background:#2980b9;

}

.back{

    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#2c3e50;

}

</style>

</head>

<body>

<div class="header">

<h1>Task Manager</h1>

</div>

<div class="container">

<h2>Add New Task</h2>

<form action="/saveTask/${email}" method="post"> <!-- <form action="/saveTask/${aman}" method="post"> -->

<label>Task Title</label>
<input type="text" name="title" required>

<label>Description</label>

<textarea name="description" required></textarea>

<label>Status</label>

<select name="status">

    <option value="PENDING">Pending</option>

    <option value="IN_PROGRESS">In Progress</option>

    <option value="COMPLETED">Completed</option>

</select>

<button class="btn">Save Task</button>

</form>

<a href="/index" class="back">⬅ Back to Home</a>

</div>

</body>

</html>