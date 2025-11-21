<%@ page language="java" 
    contentType="text/html; charset=ISO-8859-1" 
    pageEncoding="ISO-8859-1" %>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>   <!-- REQUIRED -->

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>All Students</title>
</head>
<body>
<h1><a href="/">Add New Student</a></h1>
<h2>Registred Students</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Gender</th>
        <th>Course</th>
        <th>Time</th>
    </tr>

    <c:forEach var="s" items="${studentData}">
        <tr>
            <td>${s.studentId}</td>
            <td>${s.name}</td>
            <td>${s.email}</td>
            <td>${s.gender}</td>
            <td>${s.course}</td>
            <td>${s.timings}</td>
        </tr>
    </c:forEach>

</table>

</body>
</html>
