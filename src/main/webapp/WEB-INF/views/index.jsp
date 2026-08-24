<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Task Manager</title>

<style>

/* =========================
   BASIC RESET
   ========================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}


/* =========================
   BODY / BACKGROUND
   ========================= */

body {
    min-height: 100vh;

    background:
        linear-gradient(
            rgba(0, 0, 0, 0.40),
            rgba(0, 0, 0, 0.40)
        ),
        url("/images/photo1.jpg");

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    background-attachment: fixed;

    display: flex;
    flex-direction: column;
    align-items: center;
}


/* =========================
   TASK MANAGER HEADER
   ========================= */

.header {
    margin-top: 25px;

    padding: 12px 35px;

    background: rgba(255, 255, 255, 0.15);

    border: 1px solid rgba(255, 255, 255, 0.45);

    border-radius: 15px;

    backdrop-filter: blur(10px);
    -webkit-backdrop-filter: blur(10px);

    box-shadow:
        0 8px 25px rgba(0, 0, 0, 0.30);

    color: white;

    text-align: center;
}


/* Task Manager text */

.header h1 {
    font-size: 32px;
    letter-spacing: 1px;

    text-shadow:
        0 2px 6px rgba(0, 0, 0, 0.6);
}


/* =========================
   MAIN CONTAINER
   ========================= */

.container {

    width: 500px;

    margin: 65px auto;

    padding: 35px;

    background: rgba(255, 255, 255, 0.18);

    border: 1px solid rgba(255, 255, 255, 0.45);

    border-radius: 20px;

    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);

    box-shadow:
        0 15px 40px rgba(0, 0, 0, 0.35);

    text-align: center;

    color: white;
}


/* =========================
   WELCOME HEADING
   ========================= */

h2 {

    margin-bottom: 10px;

    color: white;

    font-size: 28px;

    text-shadow:
        0 2px 5px rgba(0, 0, 0, 0.5);
}


/* =========================
   DESCRIPTION
   ========================= */

p {

    margin-bottom: 25px;

    color: rgba(255, 255, 255, 0.9);

    font-size: 15px;
}


/* =========================
   USER INFO
   ========================= */

.user-info {

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 10px;

    margin: 20px 0 30px 0;

    padding: 12px 20px;

    background: rgba(255, 255, 255, 0.15);

    border: 1px solid rgba(255, 255, 255, 0.30);

    border-radius: 30px;

    backdrop-filter: blur(8px);
    -webkit-backdrop-filter: blur(8px);

    box-shadow:
        0 5px 15px rgba(0, 0, 0, 0.15);
}


/* User Icon */

.user-icon {
    font-size: 22px;
}


/* Welcome Text */

.welcome-text {

    color: white;

    font-size: 16px;
}


/* Email */

.email {

    color: white;

    font-weight: bold;

    background: rgba(52, 152, 219, 0.35);

    border: 1px solid rgba(255, 255, 255, 0.25);

    padding: 7px 14px;

    border-radius: 20px;

    backdrop-filter: blur(5px);
}


/* =========================
   BUTTON CONTAINER
   ========================= */

.buttons {

    display: flex;

    justify-content: center;

    gap: 15px;

    margin-top: 25px;
}


/* =========================
   BUTTONS
   ========================= */

.btn {

    display: inline-block;

    text-decoration: none;

    color: white;

    background: rgba(52, 152, 219, 0.80);

    padding: 13px 20px;

    border-radius: 8px;

    font-size: 16px;

    font-weight: bold;

    border: 1px solid rgba(255, 255, 255, 0.30);

    backdrop-filter: blur(5px);

    box-shadow:
        0 5px 15px rgba(0, 0, 0, 0.20);

    transition: all 0.3s ease;
}


/* Button Hover */

.btn:hover {

    background: rgba(41, 128, 185, 0.95);

    transform: translateY(-3px);

    box-shadow:
        0 8px 20px rgba(0, 0, 0, 0.30);
}


/* =========================
   FOOTER
   ========================= */

.footer {

    margin-top: 25px;

    color: rgba(255, 255, 255, 0.7);
}


/* =========================
   RESPONSIVE DESIGN
   ========================= */

@media (max-width: 600px) {

    .container {

        width: 90%;

        margin-top: 50px;

        padding: 25px;
    }

    .buttons {

        flex-direction: column;
    }

    .btn {

        width: 100%;
    }

}

</style>

</head>

<body>


<div class="header">

    <h1>Task Manager</h1>

</div>


<div class="container">

    <h2>Welcome</h2>

    <p>
        Manage your daily tasks quickly and easily.
    </p>


    <div class="user-info">

        <span class="user-icon">👤</span>

        <span class="welcome-text">
            Welcome
        </span>

        <span class="email">
            ${email}
        </span>

    </div>


    <div class="buttons">

        <a href="/addTasks/${email}" class="btn">
            ➕ Add New Task
        </a>

        <a href="/viewTasks/${email}" class="btn">
            📋 View All Tasks
        </a>

    </div>


    <div class="footer">

    </div>

</div>


</body>
</html>