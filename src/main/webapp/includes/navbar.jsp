<%@page import="com.lostfound.model.User"%>
<%
User currentUser = (User) session.getAttribute("user");
%>

<nav class="navbar navbar-expand-lg border-bottom sticky-top px-4 py-3" style="background-color: var(--bg-card); border-color: var(--border-color) !important; z-index: 1030;">
    <div class="container-fluid p-0 d-flex justify-content-between align-items-center">
        
        <!-- Left: Logo -->
        <a href="dashboard.jsp" class="navbar-brand d-flex align-items-center gap-3 text-main m-0">
            <div class="text-white rounded d-flex align-items-center justify-content-center" style="width: 36px; height: 36px; background-color: var(--primary);">
                <i class="fa-solid fa-box-open fs-6"></i>
            </div>
            <span class="fw-bold fs-5">Lost & Found Management System</span>
        </a>

        <!-- Right: Theme Toggle & User Info -->
        <div class="d-flex align-items-center gap-4 ms-auto">
            
            <!-- Dark Mode Toggle -->
            <button id="themeToggle" class="btn btn-sm d-flex align-items-center justify-content-center rounded-circle" style="width: 40px; height: 40px; background: var(--bg-body); border: 1px solid var(--border-color); color: var(--text-main);">
                <i class="fa-solid fa-moon" id="themeIcon"></i>
            </button>

            <!-- User Info -->
            <div class="d-none d-sm-flex align-items-center gap-2">
                <i class="fa-solid fa-user-circle text-primary-custom fs-5"></i>
                <span class="text-muted-custom small">Welcome,</span>
                <span class="fw-semibold text-main small"><%= currentUser != null ? currentUser.getFullname() : "User" %></span>
            </div>

            <!-- Logout -->
            <a href="LogoutServlet" class="btn-modern btn-outline-danger-custom">
                <i class="fa-solid fa-right-from-bracket"></i> Logout
            </a>
        </div>
    </div>
</nav>

<!-- Theme Initialization Script -->
<script>
    const themeToggle = document.getElementById('themeToggle');
    const themeIcon = document.getElementById('themeIcon');
    
    // Check local storage for theme preference on load
    const savedTheme = localStorage.getItem('theme') || 'light';
    document.documentElement.setAttribute('data-theme', savedTheme);
    updateIcon(savedTheme);

    themeToggle.addEventListener('click', () => {
        const currentTheme = document.documentElement.getAttribute('data-theme');
        const newTheme = currentTheme === 'light' ? 'dark' : 'light';
        
        document.documentElement.setAttribute('data-theme', newTheme);
        localStorage.setItem('theme', newTheme);
        updateIcon(newTheme);
    });

    function updateIcon(theme) {
        if(theme === 'dark') {
            themeIcon.classList.remove('fa-moon');
            themeIcon.classList.add('fa-sun');
        } else {
            themeIcon.classList.remove('fa-sun');
            themeIcon.classList.add('fa-moon');
        }
    }
</script>