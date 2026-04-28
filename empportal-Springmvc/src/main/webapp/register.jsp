<%@ taglib prefix="f" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Segoe UI', sans-serif;
}

.card {
    border-radius: 20px;
    backdrop-filter: blur(10px);
    background: rgba(255,255,255,0.95);
}

.title {
    font-weight: bold;
    color: #0d6efd;
}
</style>
</head>

<body>

<div class="card shadow-lg p-4" style="width: 380px;">

    <h3 class="text-center mb-3 title">Create Account</h3>
    <p class="text-center text-muted mb-4">Register to continue</p>

    <f:form action="saveUser" method="post" modelAttribute="user">

        <div class="mb-3">
            <label class="fw-bold">Username</label>
            <f:input path="username" class="form-control"/>
        </div>

        <div class="mb-3">
            <label class="fw-bold">Password</label>
            <f:password path="password" class="form-control"/>
        </div>

        <div class="d-grid mt-3">
            <input type="submit" value="Register" class="btn btn-primary fw-bold"/>
        </div>

    </f:form>

    <p class="text-center mt-3">
        Already have an account?
        <a href="login" class="fw-bold text-primary">Login</a>
    </p>

</div>

</body>
</html>