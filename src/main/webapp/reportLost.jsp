<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Lost Item | Lost & Found</title>
    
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
            <h3 class="fw-bold mb-1 text-main">Report Lost Item</h3>
            <p class="text-muted-custom mb-0">Submit details of your lost belongings to help us match it with found items.</p>
        </div>

        <% String success = request.getParameter("success"); String error = request.getParameter("error"); %>
        
        <% if (success != null) { %>
        <div class="alert alert-success alert-dismissible fade show p-3 text-sm border-0 rounded-4 mb-4" style="background: var(--success-light); color: var(--success);" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> Lost item reported successfully.
            <button type="button" class="btn-close btn-sm" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>

        <% if (error != null) { %>
        <div class="alert alert-danger alert-dismissible fade show p-3 text-sm border-0 rounded-4 mb-4" style="background: var(--danger-light); color: var(--danger);" role="alert">
            <i class="fa-solid fa-circle-exclamation me-2"></i> Unable to submit report. Please try again.
            <button type="button" class="btn-close btn-sm" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>

        <div class="row g-4">
            <!-- Form Column -->
            <div class="col-lg-8">
                <div class="card-modern h-100">
                    
                    <div class="mb-4 border-bottom pb-3" style="border-color: var(--border-color) !important;">
                        <h5 class="fw-bold mb-1 text-main">Lost Item Details</h5>
                        <p class="text-muted-custom small mb-0">Fill all required information carefully.</p>
                    </div>

                    <form action="ReportLostServlet" method="post">
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-medium text-main small mb-1">Item Name</label>
                                <div class="position-relative">
                                    <i class="fa-solid fa-tag position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                    <input type="text" name="itemName" class="input-modern" placeholder="e.g. Black Wallet" required>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-medium text-main small mb-1">Category</label>
                                <div class="position-relative">
                                    <i class="fa-solid fa-layer-group position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                    <select name="category" class="input-modern" required>
                                        <option value="">Select Category</option>
                                        <option>Mobile Phone</option>
                                        <option>Laptop</option>
                                        <option>Wallet</option>
                                        <option>ID Card</option>
                                        <option>Bag</option>
                                        <option>Keys</option>
                                        <option>Other</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-medium text-main small mb-1">Lost Location</label>
                            <div class="position-relative">
                                <i class="fa-solid fa-location-dot position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                <input type="text" name="location" class="input-modern" placeholder="Where was the item lost?" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-medium text-main small mb-1">Date Lost</label>
                            <div class="position-relative">
                                <i class="fa-solid fa-calendar-days position-absolute text-muted-custom" style="left: 1rem; top: 50%; transform: translateY(-50%);"></i>
                                <input type="date" name="reportDate" class="input-modern" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-medium text-main small mb-1">Description</label>
                            <textarea name="description" rows="4" class="input-modern" placeholder="Describe appearance, color, identifying marks..." required></textarea>
                        </div>

                        <div class="d-flex gap-3 pt-2">
                            <button type="submit" class="btn-modern btn-danger-custom">
                                Submit Report <i class="fa-solid fa-arrow-right"></i>
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Info Column -->
            <div class="col-lg-4">
                <div class="card-modern bg-tint-warning h-100">
                    <div class="d-flex align-items-center gap-2 mb-4">
                        <i class="fa-solid fa-lightbulb text-warning fs-4"></i>
                        <h6 class="text-main fw-bold mb-0">Helpful Tips</h6>
                    </div>
                    
                    <ul class="list-unstyled mb-0 d-flex flex-column gap-3">
                        <li class="d-flex align-items-start gap-3">
                            <i class="fa-solid fa-circle-check text-success mt-1"></i>
                            <span class="text-muted-custom small">Mention the brand, model and colour clearly.</span>
                        </li>
                        <li class="d-flex align-items-start gap-3">
                            <i class="fa-solid fa-circle-check text-success mt-1"></i>
                            <span class="text-muted-custom small">Add any unique scratches, stickers or marks.</span>
                        </li>
                        <li class="d-flex align-items-start gap-3">
                            <i class="fa-solid fa-circle-check text-success mt-1"></i>
                            <span class="text-muted-custom small">Specify the exact location where it was last seen.</span>
                        </li>
                    </ul>
                </div>
            </div>
        </div>

    </div>
</div>

<%@ include file="includes/footer.jsp"%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>