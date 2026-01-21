<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<script>
function loginUser() {
    var uname = document.getElementById("uname").value;
    var pwd = document.getElementById("pwd").value;

    var xhr = new XMLHttpRequest();
    xhr.open("POST", "LoginServlet", true);
    xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            if (xhr.responseText === "user") {
                window.location = "userHome.jsp";
            } else if (xhr.responseText === "admin") {
                window.location = "admin.jsp";
            } else {
                document.getElementById("msg").innerHTML = "Invalid Login";
            }
        }
    };

    xhr.send("uname=" + uname + "&pwd=" + pwd);
}
</script>
</head>

<body>
<h2> Login page</h2>


<form action="LoginServlet" method="post">


Enter name: <input type="text" name="uname">


Enter password : <input type="password" name="pwd">


<input type="submit" value="login">


</form>
</body>
</html>
