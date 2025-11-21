<%@ page language="java" 
    contentType="text/html; charset=ISO-8859-1" 
    pageEncoding="ISO-8859-1" %>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Form</title>
</head>
<body>

<h2>Student Registration Form</h2>
<font color='green'>${msg}</font>
<form action="save" method="POST" modelAttribute="student">


    <table cellpadding="5">

        <tr>
            <td><b>Name:</b></td>
            <td><input type="text" name="name" required /></td>
        </tr>

        <tr>
            <td><b>Email:</b></td>
            <td><input type="email" name="email" required /></td>
        </tr>
		<tr>
		    <td><b>Gender:</b></td>
		    <td><input type="radio" name="gender" value="Male" required />Male
			<input type="radio" name="gender" value="Female" required />Female
		    </td>
		</tr>

        <tr>
            <td><b>Course:</b></td>
            <td>
                <select name="course">
					<option value ="">-select-</option>
                    <c:forEach var="c" items="${courses}">
						
                        <option value="${c}">${c}</option>
                    </c:forEach>
                </select>
            </td>
        </tr>

        <tr>
            <td><b>Class Timings:</b></td>
            <td>
                <c:forEach var="t" items="${timings}">
                    <input type="checkbox" name="timings" value="${t}" /> ${t}
                </c:forEach>
            </td>
        </tr>

        <tr>
            <td></td>
            <td><input type="submit" value="Save" /></td>
        </tr>

    </table>
	
	<form>
		<a href="viewStudents">View Student</a>
	</form>

</form>

</body>
</html>
