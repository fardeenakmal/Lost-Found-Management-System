<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Lost & Found</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">

    <div class="container px-4 py-5">
        <div class="row justify-content-center">
            <div class="col-12 col-md-8 col-lg-5">
                <div class="card-modern p-4 p-sm-5 text-center">
                    
                    <div class="d-inline-flex align-items-center justify-content-center rounded-circle mb-4" style="width: 60px; height: 60px; background: var(--success-light); color: var(--success); font-size: 24px;">
                        <i class="fa-solid fa-user-plus"></i>
                    </div>
                    
                    <h3 class="fw-bold text-main mb-1">Create Your Account ✨</h3>
                    <p class="text-muted-custom small mb-4">Fill in the details below to get started.</p>

                    <% if("exists".equals(msg)){ %>
                    <div class="alert alert-warning alert-dismissible fade show p-3 text-sm border-0 rounded-3 mb-4" style="background: var(--warning-light); color: var(--warning);" role="alert">
                        <i class="fa-solid fa-circle-exclamation me-2"></i> Email already exists.
                        <button type="button" class="btn-close btn-sm" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <% } %>

                    <% if("failed".equals(msg)){ %>
                    <div class="alert alert-danger alert-dismissible fade show p-3 text-sm border-0 rounded-3 mb-4" style="background: var(--danger-light); color: var(--danger);" role="alert">
                        <i class="fa-solid fa-circle-xmark me-2"></i> Registration failed. Try again.
                        <button type="button" class="btn-close btn-sm" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <% } %>

                    <form action="RegisterServlet" method="post" class="text-start">
                        
                        <div class="mb-3">
                            <label for="fullname" class="form-label fw-medium text-main small mb-1">Full Name</label>
                            <div class="position-relative">
                                <i class="fa-solid fa-user position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                <input type="text" id="fullname" name="fullname" class="input-modern" placeholder="Enter Full Name" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label fw-medium text-main small mb-1">Email Address</label>
                            <div class="position-relative">
                                <i class="fa-solid fa-envelope position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                <input type="email" id="email" name="email" class="input-modern" placeholder="Enter Email" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label fw-medium text-main small mb-1">Password</label>
                            <div class="position-relative">
                                <i class="fa-solid fa-lock position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                <input type="password" id="password" name="password" class="input-modern" placeholder="Create Password" required>
                                <button class="btn border-0 position-absolute text-muted-custom" type="button" onclick="togglePassword()" style="right: 0.5rem; top: 50%; transform: translateY(-50%);">
                                    <i id="toggleIcon" class="fa-solid fa-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="role" class="form-label fw-medium text-main small mb-1">Role</label>
                            <div class="position-relative">
                                <i class="fa-solid fa-shield-halved position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                <select id="role" name="role" class="input-modern" required>
                                    <option value="User">User</option>
                                    <option value="Admin">Admin</option>
                                </select>
                            </div>
                        </div>

                        <button type="submit" class="btn-modern btn-success-custom w-100 py-2 mb-4 fs-6">
                            <i class="fa-solid fa-user-plus"></i> Register
                        </button>
                    </form>

                    <div class="text-center">
                        <span class="text-muted-custom small">Already have an account?</span>
                        <a href="login.jsp" class="text-primary-custom fw-semibold small ms-1">Login Here</a>
                    </div>
                </div>

                <div class="text-center mt-4">
                    <small class="text-muted-custom">&copy; 2026 Lost & Found Management System</small>
                </div>
            </div>
        </div>
    </div>

<script>
function togglePassword() {
    const password = document.getElementById("password");
    const icon = document.getElementById("toggleIcon");
    if (password.type === "password") {
        password.type = "text";
        icon.classList.remove("fa-eye");
        icon.classList.add("fa-eye-slash");
    } else {
        password.type = "password";
        icon.classList.remove("fa-eye-slash");
        icon.classList.add("fa-eye");
    }
}
const savedTheme = localStorage.getItem('theme') || 'light';
document.documentElement.setAttribute('data-theme', savedTheme);
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>