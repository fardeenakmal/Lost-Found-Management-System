<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.lostfound.model.Item"%>
<%@page import="com.lostfound.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

ArrayList<Item> list = (ArrayList<Item>) request.getAttribute("items");
String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Reports | Lost & Found</title>
    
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
            <h3 class="fw-bold mb-1 text-main">All Reports</h3>
            <p class="text-muted-custom small">View, manage, and track all submitted lost and found item reports.</p>
        </div>

        <% if ("deleted".equals(msg)) { %>
        <div class="alert alert-success alert-dismissible fade show p-3 text-sm border-0 rounded-4 mb-4" style="background: var(--success-light); color: var(--success);" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> Report deleted successfully.
            <button type="button" class="btn-close btn-sm" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>

        <% if ("claimed".equals(msg)) { %>
        <div class="alert alert-success alert-dismissible fade show p-3 text-sm border-0 rounded-4 mb-4" style="background: var(--success-light); color: var(--success);" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> Item marked as Claimed successfully.
            <button type="button" class="btn-close btn-sm" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>

        <div class="card-modern p-0 overflow-hidden">
            <div class="table-responsive">
                <table class="table table-borderless align-middle text-nowrap mb-0" style="color: var(--text-main);">
                    <thead style="border-bottom: 1px solid var(--border-color);">
                        <tr>
                            <th class="text-muted-custom fw-medium py-3 px-4">ID</th>
                            <th class="text-muted-custom fw-medium py-3">Item</th>
                            <th class="text-muted-custom fw-medium py-3">Category</th>
                            <th class="text-muted-custom fw-medium py-3">Location</th>
                            <th class="text-muted-custom fw-medium py-3">Type</th>
                            <th class="text-muted-custom fw-medium py-3">Date</th>
                            <th class="text-muted-custom fw-medium py-3">Status</th>
                            <th class="text-muted-custom fw-medium py-3">Reported By</th>
                            <th class="text-muted-custom fw-medium py-3 text-center">Claim</th>
                            <th class="text-muted-custom fw-medium py-3 px-4 text-center">Delete</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if(list != null && !list.isEmpty()){
                            for(Item item : list){ %>
                        <tr style="border-bottom: 1px solid var(--border-color);">
                            <td class="text-muted-custom small px-4">#<%=item.getId()%></td>
                            <td class="fw-medium text-main"><%=item.getItemName()%></td>
                            <td class="text-muted-custom small"><%=item.getCategory()%></td>
                            <td class="text-muted-custom small"><%=item.getLocation()%></td>
                            <td>
                                <% if(item.getReportType().equals("Lost")){ %>
                                    <span class="badge-modern badge-danger-custom">Lost</span>
                                <% } else { %>
                                    <span class="badge-modern badge-success-custom">Found</span>
                                <% } %>
                            </td>
                            <td class="text-muted-custom small"><%=item.getReportDate()%></td>
                            <td>
                                <% if(item.getStatus().equals("Claimed")){ %>
                                    <span class="badge-modern badge-primary-custom">Claimed</span>
                                <% } else { %>
                                    <span class="badge-modern badge-warning-custom">Pending</span>
                                <% } %>
                            </td>
                            <td class="text-muted-custom small"><%=item.getReportedByName()%></td>
                            <td class="text-center">
                                <% if(item.getStatus().equals("Pending")){ %>
                                    <a href="ClaimServlet?id=<%=item.getId()%>" class="btn-modern btn-success-custom py-1 px-3 fs-6" style="border-radius: 6px;" onclick="return confirm('Mark this item as Claimed?');">
                                        <i class="fa-solid fa-check small"></i> Claim
                                    </a>
                                <% } else { %>
                                    <button class="btn btn-sm btn-secondary opacity-50 px-3 border-0" disabled>Claimed</button>
                                <% } %>
                            </td>
                            <td class="text-center px-4">
                                <a href="DeleteServlet?id=<%=item.getId()%>" class="btn-modern btn-danger-custom py-1 px-3 fs-6" style="border-radius: 6px;" onclick="return confirm('Delete this report?');">
                                    <i class="fa-solid fa-trash-can small"></i> Delete
                                </a>
                            </td>
                        </tr>
                        <% } } else { %>
                        <tr>
                            <td colspan="10" class="text-center py-5">
                                <i class="fa-solid fa-inbox text-muted-custom fs-1 mb-3 opacity-50"></i>
                                <h6 class="text-main fw-medium">No Reports Found</h6>
                                <p class="text-muted-custom small mb-0">There are currently no reports available.</p>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            
            <div class="p-3 border-top d-flex" style="border-color: var(--border-color) !important;">
                <a href="dashboard.jsp" class="btn-modern btn-primary-custom py-2">
                    <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>

    </div>
</div>

<%@ include file="includes/footer.jsp"%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>