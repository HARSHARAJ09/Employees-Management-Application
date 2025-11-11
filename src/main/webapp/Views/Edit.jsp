<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/css/bootstrap.min.css">
<script
	src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/js/bootstrap.bundle.min.js"></script>
<title>Insert title here</title>
</head>
<body>
<div class="container">
		<div class="card">
		<div class="card-header bg-primary 
		text-white text-center">
				<h3>EMPLOYEE EDIT PAGE</h3>
			</div>
<div class="card-body">
    <form action="/employee/update" method="post">
        
      	<input type="hidden" name="empId" value="${emp.empId}">
      	
        Name: <input type="text" name="empName" value="${emp.empName}" class="form-control" ><br>
        
        Salary: <input type="text" name="empSal" value="${emp.empSal}" class="form-control"  ><br>
        
        Department: <input type="text" name="empDept"  value="${emp.empDept}" class="form-control"  ><br>
        
  		Phone: <input type="text" name="empPhone" value="${emp.empPhone}" class="form-control"  ><br>
  		
        Address: <input type="text" name="empAddr" value="${emp.empAddr}" class="form-control"  ><br>
        
        Email: <input type="text" name="empEmail" value="${emp.empEmail}" class="form-control"  ><br>
        
        <button type="submit" class="btn btn-success">Update</button>
        
    </form>
    </div>
    </div>
    </div>
</body>
</html>