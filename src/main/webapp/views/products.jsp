<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products</title>
</head>
<body>
	<a href="/">Add New Product</a>
	<h2>Product Information</h2>
	<table border="2">
		<thead>
			<tr>
				<th>Sr.No</th>
				<th>ID</th>
				<th>Name</th>
				<th>Price</th>
				<th>Qty</th>
			</tr>
		</thead>
		<tbody>
			
				<c:forEach items="${products}" var="p" varStatus="index">
					<tr>	
						<td>${index.count}</td>
						<td>${p.pid}</td>
						<td>${p.name}</td>
						<td>${p.price}</td>
						<td>${p.qty}</td>
				</c:forEach>
			
		</tbody>
	</table>
</body>
</html>