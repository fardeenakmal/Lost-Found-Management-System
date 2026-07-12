<%@page import="java.util.ArrayList"%>
<%@page import="com.lostfound.model.Item"%>
<%@page import="com.lostfound.model.User"%>
<%@page import="com.lostfound.dao.ItemDAO"%>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

ItemDAO dao = new ItemDAO();

int lost = dao.getLostCount();
int found = dao.getFoundCount();
int claimed = dao.getClaimedCount();
int pending = dao.getPendingCount();

ArrayList<Item> recentReports = dao.getAllItems();
String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard | Lost & Found Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<%@ include file="includes/navbar.jsp"%>

<!-- Added flex-grow-1 to push the footer down -->
<div class="container-fluid px-4 py-4 d-flex flex-column flex-lg-row gap-4 align-items-start flex-grow-1">

    <%@ include file="includes/sidebar.jsp" %>

    <div class="content flex-grow-1" style="min-width: 0;">

        <!-- Alerts -->
        <% if("lostsuccess".equals(msg)){ %>
        <div class="alert alert-success alert-dismissible fade show border-0 rounded-4 mb-4" style="background: var(--success-light); color: var(--success);" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> Lost Item Report Submitted Successfully.
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>

        <% if("foundsuccess".equals(msg)){ %>
        <div class="alert alert-success alert-dismissible fade show border-0 rounded-4 mb-4" style="background: var(--success-light); color: var(--success);" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> Found Item Report Submitted Successfully.
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>

        <!-- Dashboard Header -->
        <div class="mb-4">
            <h3 class="fw-bold mb-1 text-main">Dashboard</h3>
            <p class="text-muted-custom mb-0">Overview of all reports</p>
        </div>

        <!-- ==========================================
        STATISTICS (Colored Background Cards)
        =========================================== -->
        <div class="row g-4 mb-4">
            <!-- Lost -->
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card-modern bg-tint-danger text-center h-100">
                    <div class="mb-3">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-circle" style="width: 48px; height: 48px; background: var(--danger); color: white; font-size: 1.25rem;">
                            <i class="fa-solid fa-circle-exclamation"></i>
                        </div>
                    </div>
                    <h6 class="text-main fw-semibold mb-1">Lost Items</h6>
                    <h2 class="text-main fw-bold mb-0"><%=lost%></h2>
                </div>
            </div>
            <!-- Found -->
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card-modern bg-tint-success text-center h-100">
                    <div class="mb-3">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-circle" style="width: 48px; height: 48px; background: var(--success); color: white; font-size: 1.25rem;">
                            <i class="fa-solid fa-box-open"></i>
                        </div>
                    </div>
                    <h6 class="text-main fw-semibold mb-1">Found Items</h6>
                    <h2 class="text-main fw-bold mb-0"><%=found%></h2>
                </div>
            </div>
            <!-- Claimed -->
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card-modern bg-tint-primary text-center h-100">
                    <div class="mb-3">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-circle" style="width: 48px; height: 48px; background: var(--primary); color: white; font-size: 1.25rem;">
                            <i class="fa-solid fa-circle-check"></i>
                        </div>
                    </div>
                    <h6 class="text-main fw-semibold mb-1">Claimed Items</h6>
                    <h2 class="text-main fw-bold mb-0"><%=claimed%></h2>
                </div>
            </div>
            <!-- Pending -->
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card-modern bg-tint-warning text-center h-100">
                    <div class="mb-3">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-circle" style="width: 48px; height: 48px; background: var(--warning); color: white; font-size: 1.25rem;">
                            <i class="fa-solid fa-hourglass-half"></i>
                        </div>
                    </div>
                    <h6 class="text-main fw-semibold mb-1">Pending Items</h6>
                    <h2 class="text-main fw-bold mb-0"><%=pending%></h2>
                </div>
            </div>
        </div>

        <!-- ==========================================
        QUICK ACTIONS (White Cards with Solid Buttons)
        =========================================== -->
        <div class="row g-4 mb-5">
            <!-- Lost -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="action-card h-100 text-center">
                    <div class="text-danger-custom mb-2" style="font-size: 1.5rem;">
                        <i class="fa-solid fa-circle-exclamation"></i>
                    </div>
                    <h6 class="text-main fw-bold mb-1">Report Lost</h6>
                    <p class="text-muted-custom small mb-4">Report a lost item</p>
                    <a href="reportLost.jsp" class="btn-modern btn-danger-custom w-100">
                        Open <i class="fa-solid fa-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
            <!-- Found -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="action-card h-100 text-center">
                    <div class="text-success-custom mb-2" style="font-size: 1.5rem;">
                        <i class="fa-solid fa-box-open"></i>
                    </div>
                    <h6 class="text-main fw-bold mb-1">Report Found</h6>
                    <p class="text-muted-custom small mb-4">Report a found item</p>
                    <a href="reportFound.jsp" class="btn-modern btn-success-custom w-100">
                        Open <i class="fa-solid fa-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
            <!-- Reports -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="action-card h-100 text-center">
                    <div class="text-primary-custom mb-2" style="font-size: 1.5rem;">
                        <i class="fa-solid fa-table-list"></i>
                    </div>
                    <h6 class="text-main fw-bold mb-1">View Reports</h6>
                    <p class="text-muted-custom small mb-4">View all reports</p>
                    <a href="ViewReportsServlet" class="btn-modern btn-primary-custom w-100">
                        Open <i class="fa-solid fa-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
            <!-- Search -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="action-card h-100 text-center">
                    <div class="text-warning-custom mb-2" style="font-size: 1.5rem;">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>
                    <h6 class="text-main fw-bold mb-1">Search Items</h6>
                    <p class="text-muted-custom small mb-4">Search lost & found items</p>
                    <a href="search.jsp" class="btn-modern btn-warning-custom w-100">
                        Open <i class="fa-solid fa-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
        </div>

    </div>
</div>

<%@ include file="includes/footer.jsp"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>