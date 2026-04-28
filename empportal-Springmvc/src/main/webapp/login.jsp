<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    height: 100vh;
    background: linear-gradient(135deg, #ff9a9e, #fad0c4);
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

    <h3 class="text-center mb-3 title">Welcome Back</h3>
    <p class="text-center text-muted mb-4">Login to your account</p>

    <form action="doLogin" method="post">

        <div class="mb-3">
            <label class="fw-bold">Username</label>
            <input type="text" name="username" class="form-control"/>
        </div>

        <div class="mb-3">
            <label class="fw-bold">Password</label>
            <input type="password" name="password" class="form-control"/>
        </div>

        <div class="d-grid mt-3">
            <input type="submit" value="Login" class="btn btn-success fw-bold"/>
        </div>

    </form>

    <!-- Error Message -->
    <c:if test="${not empty error}">
        <p class="text-danger text-center mt-2">${error}</p>
    </c:if>

    <p class="text-center mt-3">
        New user?
        <a href="register" class="fw-bold text-primary">Create Account</a>
    </p>

</div>

</body>
</html>