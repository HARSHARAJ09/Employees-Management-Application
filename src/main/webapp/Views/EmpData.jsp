<%@page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>






<!DOCTYPE html>
<html>
<head>
<title>Employee Information</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/css/bootstrap.min.css">
<script
	src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
	<div class="container">
		<div class="card">
			<div class="card-header bg-primary text-white text-center">
				<h3>EMPLOYEE DETAILS PAGE</h3>
			</div>

			<div class="card-body">
			<a href="${pageContext.request.contextPath}/employee/register" class="btn btn-warning">Register</a>
				<table class="table table-hover">
					<tr class="bg-info text-white">
						<th>ID</th>
						<th>Name</th>
						<th>Salary</th>
						<th>Deptartment</th>
						<th>Address</th>
						<th>Phone</th>
						<th>Emial</th>
						
						<th>OPERATIONS</th>
					</tr>
					<tr>
						<c:forEach var="ob" items="${list}">
                          <tr>
							<td>${ob.empId}</td>
							<td>${ob.empName}</td>
							<td>${ob.empSal}</td>
							<td>${ob.empDept}</td>
							<td>${ob.empAddr}</td>
							<td>${ob.empPhone}</td>
							<td>${ob.empEmail}</td>
							<td>
							<%-- <a href="/employee/delete?empId=${ob.empId}" class="btn btn-danger">DELETE</a> |
							<a href="/employee/edit?empId=${ob.empId}" class="btn btn-warning">EDIT</a> --%>
							 <a href="/employee/delete/${ob.empId}"  class="btn btn-danger">DELETE</a> |
							<a href="/employee/edit/${ob.empId}" class="btn btn-warning">EDIT</a> 
						</td>
                        </tr>
						</c:forEach>
					</tr>


				</table>
				</div>
		</div>
	</div>
</body>
</html>