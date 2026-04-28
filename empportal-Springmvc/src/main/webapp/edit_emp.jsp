<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="f" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Employee</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #c3ec52, #0ba29d);
}

.card {
    border-radius: 15px;
}
</style>

</head>

<body>

<div class="container mt-5 d-flex justify-content-center">

<div class="card p-4 shadow" style="width: 450px;">

<h3 class="text-center mb-4">Edit Employee</h3>

<!-- IMPORTANT FIX HERE -->
<f:form action="${pageContext.request.contextPath}/update" method="post" modelAttribute="employee">

<f:hidden path="empid"/>

<div class="mb-3">
<label>First Name</label>
<f:input path="firstname" class="form-control"/>
</div>

<div class="mb-3">
<label>Last Name</label>
<f:input path="lastname" class="form-control"/>
</div>

<div class="mb-3">
<label>Age</label>
<f:input path="age" class="form-control"/>
</div>

<div class="mb-3">
<label>Salary</label>
<f:input path="salary" class="form-control"/>
</div>

<div class="mb-3">
<label>Phone</label>
<f:input path="phone" class="form-control"/>
</div>

<div class="text-center">
<input type="submit" value="Update Employee" class="btn btn-success px-4"/>
</div>

</f:form>

</div>

</div>

</body>
</html>