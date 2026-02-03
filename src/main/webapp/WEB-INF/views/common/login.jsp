<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Leave Management System</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #f0f4f8, #ffffff);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-card {
            background: white;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            width: 350px;
            animation: slideDown 0.8s ease-in-out;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-50px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-card h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #0d6efd;
            font-weight: 700;
        }

        .form-control {
            border-radius: 50px;
            padding-left: 40px;
            border: 1px solid #ccc;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #0d6efd;
        }

        .form-group {
            position: relative;
            margin-bottom: 20px;
        }

        .btn-login {
            border-radius: 50px;
            padding: 10px;
            background: #0d6efd;
            color: white;
            font-weight: 500;
            transition: 0.3s;
        }

        .btn-login:hover {
            background: #0056b3;
        }

        .msg {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }

        .links {
            text-align: center;
            margin-top: 15px;
        }

        .links a {
            color: #0d6efd;
            text-decoration: none;
            font-size: 14px;
        }

        .links a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="login-card">

    <h2><i class="fa-solid fa-lock"></i>Login</h2>

    <!-- Show login failure using JSTL -->
    <c:if test="${not empty loginFailed}">
        <p class="msg">Invalid email or password</p>
    </c:if>

    <form action="<%=request.getContextPath()%>/perform-login" method="post">

        <div class="form-group">
            <i class="fa-solid fa-envelope input-icon"></i>
            <input type="text" name="emailOrId" class="form-control" placeholder="Email/Employee Id" required />
        </div>

        <div class="form-group">
            <i class="fa-solid fa-key input-icon"></i>
            <input type="password" name="pass" class="form-control" placeholder="Password" required />
        </div>

        <button type="submit" class="btn btn-login w-100">Login</button>
    </form>

    <div class="links">
        <a href="<%=request.getContextPath()%>/">&larr; Back to Home</a>
    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>