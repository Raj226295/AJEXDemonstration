<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Home</title>
</head>
<body>
<h4>Welcome User </h4>


<p>Welcome,${sessionScope.user}</p>


<a href="LogoutServlet">Logout</a>


</body>
</html>
