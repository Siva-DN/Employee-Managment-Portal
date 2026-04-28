<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<title>Employee Dashboard</title>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #f4f6f9;
}

/* Navbar */
.navbar {
    background-color: #0d6efd;
}

.navbar-brand {
    color: #fff !important;
    font-weight: bold;
}

/* Cards */
.card {
    border-radius: 15px;
}

/* Table */
.table thead {
    background-color: #0d6efd;
    color: white;
}

.table tbody tr:hover {
    background-color: #eef5ff;
}

/* Buttons */
.btn {
    border-radius: 10px;
}
</style>

</head>

<body>

<!-- 🔵 NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container-fluid px-4">
        <span class="navbar-brand">Employee Management</span>

        <div>
            <a href="empform" class="btn btn-light fw-bold me-2">+ Add Employee</a>
            <a href="logout" class="btn btn-dark fw-bold">Logout</a>
        </div>
    </div>
</nav>


<!-- 🟢 MAIN CONTENT -->
<div class="container mt-5">

    <!-- 🔷 DASHBOARD CARDS -->
    <div class="row mb-4">

        <!-- Total Employees -->
        <div class="col-md-6">
            <div class="card text-white bg-primary shadow">
                <div class="card-body text-center">
                    <h5>Total Employees</h5>
                    <h2>${list.size()}</h2>
                </div>
            </div>
        </div>

        <!-- Total Salary -->
        <div class="col-md-6">
            <div class="card text-white bg-success shadow">
                <div class="card-body text-center">

                    <h5>Total Salary</h5>

                    <c:set var="totalSalary" value="0"/>
                    <c:forEach var="emp" items="${list}">
                        <c:set var="totalSalary" value="${totalSalary + emp.salary}"/>
                    </c:forEach>

                    <h2>${totalSalary}</h2>

                </div>
            </div>
        </div>

    </div>


    <!-- 🔷 TABLE SECTION -->
    <div class="card shadow p-4">

        <h4 class="mb-3 text-primary fw-bold">Employee Records</h4>

        <table class="table table-hover table-bordered align-middle text-center">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Age</th>
                    <th>Salary</th>
                    <th>Phone</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach var="emp" items="${list}">
                    <tr>
                        <td>${emp.empid}</td>
                        <td>${emp.firstname}</td>
                        <td>${emp.lastname}</td>
                        <td>${emp.age}</td>
                        <td>${emp.salary}</td>
                        <td>${emp.phone}</td>

                        <td>
                            <a href="editEmpForm/${emp.empid}" 
                               class="btn btn-warning btn-sm fw-bold">Edit</a>

                           <a href="#" 
   class="btn btn-danger btn-sm fw-bold"
   onclick="confirmDelete(${emp.empid})">
   Delete
</a>
                        </td>
                    </tr>
                </c:forEach>

            </tbody>

        </table>

    </div>

</div>

</body>

<script>
function confirmDelete(id) {
    Swal.fire({
        title: 'Are you sure?',
        text: "This action cannot be undone!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Yes, delete it!'
    }).then((result) => {
        if (result.isConfirmed) {
            window.location = 'deleteemp/' + id;
        }
    });
}
</script>
</html>