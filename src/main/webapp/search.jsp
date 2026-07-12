<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.lostfound.model.Item"%>
<%@ page import="com.lostfound.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

ArrayList<Item> list = (ArrayList<Item>) request.getAttribute("items");
String keyword = request.getParameter("keyword");
if(keyword == null){ keyword = ""; }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Items | Lost & Found</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<%@ include file="includes/navbar.jsp"%>

<div class="container-fluid px-4 py-4 d-flex flex-column flex-lg-row gap-4 align-items-start flex-grow-1">
    
    <%@ include file="includes/sidebar.jsp"%>

    <div class="flex-grow-1 w-100" style="min-width: 0;">
        
        <div class="mb-4">
            <h3 class="fw-bold mb-1 text-main">Search Lost & Found Items</h3>
            <p class="text-muted-custom small">Search reported items using keywords, category, or location.</p>
        </div>

        <div class="card-modern mb-4">
            <form action="SearchServlet" method="get" class="d-flex flex-column flex-md-row gap-3 align-items-md-center">
                <div class="flex-grow-1 position-relative">
                    <i class="fa-solid fa-magnifying-glass position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                    <input type="text" name="keyword" class="input-modern" placeholder="Search by item name, description..." value="<%=keyword%>">
                </div>
                <div>
                    <button type="submit" class="btn-modern btn-warning-custom py-2 px-4 w-100">
                        <i class="fa-solid fa-search"></i> Search
                    </button>
                </div>
            </form>
        </div>

        <div class="card-modern p-0 overflow-hidden">
            <div class="table-responsive">
                <table class="table table-borderless align-middle text-nowrap mb-0" style="color: var(--text-main);">
                    <thead style="border-bottom: 1px solid var(--border-color);">
                        <tr>
                            <th class="text-muted-custom fw-medium py-3 px-4">ID</th>
                            <th class="text-muted-custom fw-medium py-3">Item</th>
                            <th class="text-muted-custom fw-medium py-3">Category</th>
                            <th class="text-muted-custom fw-medium py-3">Description</th>
                            <th class="text-muted-custom fw-medium py-3">Location</th>
                            <th class="text-muted-custom fw-medium py-3">Type</th>
                            <th class="text-muted-custom fw-medium py-3">Date</th>
                            <th class="text-muted-custom fw-medium py-3">Status</th>
                            <th class="text-muted-custom fw-medium py-3 px-4">Reported By</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if(list != null && !list.isEmpty()){
                            for(Item item : list){ %>
                        <tr style="border-bottom: 1px solid var(--border-color);">
                            <td class="text-muted-custom small px-4">#<%=item.getId()%></td>
                            <td class="fw-medium text-main"><%=item.getItemName()%></td>
                            <td class="text-muted-custom small"><%=item.getCategory()%></td>
                            <td class="text-muted-custom small text-truncate" style="max-width: 150px;" title="<%=item.getDescription()%>"><%=item.getDescription()%></td>
                            <td class="text-muted-custom small"><%=item.getLocation()%></td>
                            <td>
                                <% if(item.getReportType().equalsIgnoreCase("Lost")){ %>
                                    <span class="badge-modern badge-danger-custom">Lost</span>
                                <% }else{ %>
                                    <span class="badge-modern badge-success-custom">Found</span>
                                <% } %>
                            </td>
                            <td class="text-muted-custom small"><%=item.getReportDate()%></td>
                            <td>
                                <% String status = item.getStatus();
                                if(status.equalsIgnoreCase("Pending")){ %>
                                    <span class="badge-modern badge-warning-custom">Pending</span>
                                <% } else { %>
                                    <span class="badge-modern badge-primary-custom"><%=status%></span>
                                <% } %>
                            </td>
                            <td class="text-muted-custom small px-4"><%=item.getReportedBy()%></td>
                        </tr>
                        <% } } else { %>
                        <tr>
                            <td colspan="9" class="text-center py-5">
                                <i class="fa-solid fa-magnifying-glass text-muted-custom fs-1 mb-3 opacity-50"></i>
                                <h6 class="text-main fw-medium">No Items Found</h6>
                                <p class="text-muted-custom small mb-0">No matching records were found. Try a different keyword.</p>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>

<%@ include file="includes/footer.jsp"%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>