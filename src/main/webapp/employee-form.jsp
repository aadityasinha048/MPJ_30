<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:choose><c:when test="${employee != null}">Edit Employee</c:when><c:otherwise>Register Employee</c:otherwise></c:choose> — EmpTrack</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-brand">
            <a href="list">
                <div class="nav-brand-icon">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                </div>
                EmpTrack
            </a>
        </div>
        <div class="nav-links">
            <a href="list" class="nav-link">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>
                Directory
            </a>
            <a href="new" class="nav-link active">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Add Employee
            </a>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <div class="form-container">

            <!-- Page Header -->
            <div style="margin-bottom: var(--s6);">
                <a href="list" style="display:inline-flex;align-items:center;gap:6px;font-size:0.78rem;font-weight:500;color:var(--slate-500);margin-bottom:var(--s4);transition:color 0.2s;" onmouseover="this.style.color='var(--amber)'" onmouseout="this.style.color='var(--slate-500)'">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 12H5M12 5l-7 7 7 7"/></svg>
                    Back to directory
                </a>
                <h1 class="form-page-title">
                    <c:choose>
                        <c:when test="${employee != null}">Edit <em style="font-style:italic;color:var(--amber)">${employee.firstName}</em></c:when>
                        <c:otherwise>New Employee</c:otherwise>
                    </c:choose>
                </h1>
                <p class="form-page-sub">
                    <c:choose>
                        <c:when test="${employee != null}">Update the employee's information below.</c:when>
                        <c:otherwise>Fill in the details to register a new team member.</c:otherwise>
                    </c:choose>
                </p>
            </div>

            <!-- Form Card -->
            <div class="form-card">
                <div class="form-card-accent"></div>
                <div class="form-body">

                    <form action="${employee != null ? 'update' : 'insert'}" method="post">
                        <c:if test="${employee != null}">
                            <input type="hidden" name="id" value="${employee.id}" />
                        </c:if>

                        <!-- Section 1: Personal Info -->
                        <div class="section-label">
                            <div class="section-label-num">1</div>
                            <span>Personal Information</span>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="firstName">First Name <span class="required">*</span></label>
                                <input type="text" id="firstName" name="firstName"
                                       value="${employee != null ? employee.firstName : ''}"
                                       placeholder="e.g. Rahul" required />
                            </div>

                            <div class="form-group">
                                <label for="lastName">Last Name <span class="required">*</span></label>
                                <input type="text" id="lastName" name="lastName"
                                       value="${employee != null ? employee.lastName : ''}"
                                       placeholder="e.g. Sharma" required />
                            </div>

                            <div class="form-group">
                                <label for="email">Email Address <span class="required">*</span></label>
                                <input type="email" id="email" name="email"
                                       value="${employee != null ? employee.email : ''}"
                                       placeholder="rahul@company.com" required />
                            </div>

                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <input type="tel" id="phone" name="phone"
                                       value="${employee != null ? employee.phone : ''}"
                                       placeholder="9876543210" />
                            </div>

                            <div class="form-group full-width">
                                <label for="address">Address</label>
                                <textarea id="address" name="address" rows="2"
                                          placeholder="Full address">${employee != null ? employee.address : ''}</textarea>
                            </div>
                        </div>

                        <div class="form-divider"></div>

                        <!-- Section 2: Employment Details -->
                        <div class="section-label">
                            <div class="section-label-num">2</div>
                            <span>Employment Details</span>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="department">Department <span class="required">*</span></label>
                                <select id="department" name="department" required>
                                    <option value="" disabled ${employee == null ? 'selected' : ''}>Select department</option>
                                    <option value="Engineering"  ${employee != null && employee.department == 'Engineering'  ? 'selected' : ''}>Engineering</option>
                                    <option value="HR"           ${employee != null && employee.department == 'HR'           ? 'selected' : ''}>Human Resources</option>
                                    <option value="Finance"      ${employee != null && employee.department == 'Finance'      ? 'selected' : ''}>Finance</option>
                                    <option value="Marketing"    ${employee != null && employee.department == 'Marketing'    ? 'selected' : ''}>Marketing</option>
                                    <option value="Sales"        ${employee != null && employee.department == 'Sales'        ? 'selected' : ''}>Sales</option>
                                    <option value="Operations"   ${employee != null && employee.department == 'Operations'   ? 'selected' : ''}>Operations</option>
                                    <option value="IT"           ${employee != null && employee.department == 'IT'           ? 'selected' : ''}>IT</option>
                                    <option value="Admin"        ${employee != null && employee.department == 'Admin'        ? 'selected' : ''}>Admin</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="designation">Designation <span class="required">*</span></label>
                                <input type="text" id="designation" name="designation"
                                       value="${employee != null ? employee.designation : ''}"
                                       placeholder="e.g. Software Engineer" required />
                            </div>

                            <div class="form-group">
                                <label for="salary">Salary (&#8377;) <span class="required">*</span></label>
                                <input type="number" id="salary" name="salary" step="0.01" min="0"
                                       value="${employee != null ? employee.salary : ''}"
                                       placeholder="75000.00" required />
                            </div>

                            <div class="form-group">
                                <label for="dateJoined">Date of Joining <span class="required">*</span></label>
                                <input type="date" id="dateJoined" name="dateJoined"
                                       value="${employee != null ? employee.dateJoined : ''}" required />
                            </div>
                        </div>

                        <div class="form-divider"></div>

                        <!-- Actions -->
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">
                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
                                <c:choose>
                                    <c:when test="${employee != null}">Save Changes</c:when>
                                    <c:otherwise>Register Employee</c:otherwise>
                                </c:choose>
                            </button>
                            <a href="list" class="btn btn-outline">Cancel</a>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>

</body>
</html>
