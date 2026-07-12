<%
String currentPage = request.getRequestURI();
boolean dashboardActive = currentPage.contains("dashboard.jsp");
boolean lostActive = currentPage.contains("reportLost.jsp");
boolean foundActive = currentPage.contains("reportFound.jsp");
boolean reportsActive = currentPage.contains("ViewReportsServlet") || currentPage.contains("viewReports.jsp");
boolean searchActive = currentPage.contains("search.jsp") || currentPage.contains("SearchServlet");
%>
<!-- Removed sticky-top class to stop Bootstrap from enforcing top:0. Applied position: sticky directly. -->
<aside class="d-none d-lg-flex flex-column" style="position: sticky; top: 100px; width: 260px; height: calc(100vh - 120px); z-index: 1020;">
    
    <div class="card-modern h-100 d-flex flex-column p-3">
        <nav class="nav flex-column gap-2 flex-grow-1 mt-2">
            
            <a href="dashboard.jsp" class="sidebar-link <%= dashboardActive ? "active" : "" %>">
                <i class="fa-solid fa-house text-primary-custom" style="width: 20px; text-align: center;"></i>
                Dashboard
            </a>
            
            <a href="reportLost.jsp" class="sidebar-link <%= lostActive ? "active" : "" %>">
                <i class="fa-solid fa-circle-exclamation text-danger-custom" style="width: 20px; text-align: center;"></i>
                Report Lost
            </a>
            
            <a href="reportFound.jsp" class="sidebar-link <%= foundActive ? "active" : "" %>">
                <i class="fa-solid fa-box-open text-success-custom" style="width: 20px; text-align: center;"></i>
                Report Found
            </a>
            
            <a href="ViewReportsServlet" class="sidebar-link <%= reportsActive ? "active" : "" %>">
                <i class="fa-solid fa-table-list text-primary-custom" style="width: 20px; text-align: center;"></i>
                View Reports
            </a>
            
            <a href="search.jsp" class="sidebar-link <%= searchActive ? "active" : "" %>">
                <i class="fa-solid fa-magnifying-glass text-warning-custom" style="width: 20px; text-align: center;"></i>
                Search Items
            </a>
            
        </nav>
    </div>

</aside>