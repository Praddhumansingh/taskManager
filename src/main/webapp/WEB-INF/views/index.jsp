<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Task Manager</title>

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
    background:white;
    margin:60px auto;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
    text-align:center;

}

h2{

    margin-bottom:10px;
    color:#2c3e50;

}

p{

    margin-bottom:30px;
    color:#666;

}

.btn{

    display:block;
    text-decoration:none;
    background:#3498db;
    color:white;
    padding:15px;
    margin:15px 0;
    border-radius:5px;
    font-size:18px;

}

.btn:hover{

    background:#2980b9;

}

.footer{

    margin-top:25px;
    color:gray;

}

</style>

</head>

<body>

<div class="header">

<h1>Task Manager</h1>

</div>

<div class="container">

<h2>Welcome</h2>

<p>Manage your daily tasks quickly and easily.</p>
<a href="addTasks/${email}" class="btn">Add New Task</a>

${email}
<a href="/viewTasks/${email}" class="btn">View All Tasks</a>

</a>

<div class="footer">



</div>

</div>

</body>
</html>