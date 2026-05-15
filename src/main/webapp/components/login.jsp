<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
.login_form {
    width: 350px;
    margin: 60px auto;
    padding: 25px;
    border-radius: 8px;
    background-color: #f4f6f7;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}

.login_form label {
    font-weight: bold;
    display: block;
    margin-top: 12px;
}

.login_form input {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.login_form button {
    width: 100%;
    margin-top: 18px;
    padding: 10px;
    background-color: #0a3d62;
    color: white;
    border: none;
    font-size: 16px;
    cursor: pointer;
    border-radius: 5px;
}

.login_form button:hover {
    background-color: #07426a;
}

.signup-link {
    text-align: center;
    margin-top: 15px;
    font-size: 14px;
}

.signup-link a {
    color: #0a3d62;
    text-decoration: none;
    font-weight: bold;
}

.signup-link a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

    <jsp:include page="/components/header.jsp"/>

    <!-- ✅ FIXED ACTION -->
    <form class="login_form"
          method="post"
          action="${pageContext.request.contextPath}/LoginServlet"
          onsubmit="return validatelogin()">

        <label>Enter Username</label>
        <input type="text" id="name" name="username">

        <label>Enter Password</label>
        <input type="password" id="pass" name="password">

        <button type="submit">Login</button>
        
        <div class="signup-link">
            Don’t have an account?
            <a href="${pageContext.request.contextPath}/components/register.jsp">Sign up</a>
        </div>

    </form>

<script>
function validatelogin() {

    let n = document.getElementById("name").value.trim();
    let p = document.getElementById("pass").value.trim();

    if (n === "") {
        alert("Enter username");
        return false;
    }

    if (p === "") {
        alert("Enter password");
        return false;
    }

    let regex_n = /^[a-zA-Z0-9._]{4,20}$/;
    let regex_p = .*[!@#$%^&*(),.?":{}|<>].*;

    if (!regex_n.test(n)) {
        alert("Username must be 4–20 characters");
        return false;
    }

    if (!regex_p.test(p)) {
        alert("Password must contain uppercase, lowercase, number & special character");
        return false;
    }

    return true;
}
</script>

</body>
</html>











