<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>Edit Task</title>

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

input,
textarea,
select{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:16px;
}

textarea{
    resize:none;
    height:100px;
}

.btn{
    width:100%;
    padding:12px;
    margin-top:20px;
    background:#27ae60;
    color:white;
    border:none;
    border-radius:5px;
    font-size:17px;
    cursor:pointer;
}

.btn:hover{
    background:#219150;
}

.back{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#2c3e50;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="header">

    <h1>Task Manager</h1>

</div>

<div class="container">

    <h2>Edit Task</h2>

    <form action="updateTask" method="post">

        <!-- Hidden ID -->
        <input type="hidden" name="id" value="1">

        <label>Task Title</label>

        <input type="text" name="title" value="Learn Spring Boot" required>

        <label>Description</label>

        <textarea name="description" required>Practice Spring Boot Project</textarea>

        <label>Status</label>

        <select name="status">

            <option>Pending</option>

            <option selected>Completed</option>

        </select>

        <button class="btn">Update Task</button>

    </form>

    <a href="viewTasks" class="back">⬅ Back to View Tasks</a>

</div>

</body>
</html>