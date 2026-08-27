<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
	<meta charset="ISO-8859-1">
	<title>Product Form</title>
</head>
<body>
	<p><font color='green'>${msg}</font></p>
	<h2>Product Form</h2>
	<form:form action="save" modelAttribute="product">
		<tr>
			<td>
				Name: <form:input path="name"/>
			</td>
		</tr><br><br>
		<tr>
			<td>
				Price: <form:input path="price"/>
			</td>
		</tr><br><br>
		<tr>
			<td>
				Quantity: <form:input path="qty"/>
			</td>
		</tr><br><br>
		<tr>
			<td>
				<input type="submit" value="Save"/>
			</td>
		</tr>
	</form:form><br><br>
	<a href="products">View Products</a>
</body>
</html>