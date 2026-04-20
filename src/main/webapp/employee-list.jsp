<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Directory — EmpTrack</title>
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
            <a href="list" class="nav-link active">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>
                Directory
            </a>
            <a href="new" class="nav-link">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Add Employee
            </a>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <div class="list-container">

            <!-- Page Header -->
            <div class="list-page-header">
                <div>
                    <h1 class="list-page-title">Employee <span>Directory</span></h1>
                    <p class="list-subtitle">All registered team members across departments.</p>
                </div>
                <a href="new" class="btn btn-primary">
                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                    Add Employee
                </a>
            </div>

            <!-- Stat pills -->
            <c:if test="${not empty listEmployee}">
                <div class="stat-pills">
                    <div class="stat-pill">
                        <span class="pip amber"></span>
                        Total &nbsp;<span class="pill-val">${listEmployee.size()}</span>
                    </div>
                    <div class="stat-pill">
                        <span class="pip green"></span>
                        Active Records
                    </div>
                </div>
            </c:if>

            <!-- Table Card -->
            <div class="table-card">

                <div class="table-toolbar">
                    <span class="toolbar-label">All Employees</span>
                </div>

                <div class="table-wrapper">
                    <table class="employee-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Employee</th>
                                <th>Department</th>
                                <th>Designation</th>
                                <th>Salary</th>
                                <th>Joined</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="emp" items="${listEmployee}" varStatus="loop">
                                <%-- pick avatar colour based on first char --%>
                                <c:set var="av" value="${fn:toLowerCase(fn:substring(emp.firstName,0,1))}"/>
                                <tr>
                                    <td class="row-number">${loop.index + 1}</td>

                                    <td>
                                        <div class="employee-name-cell">
                                            <%-- avatar colour cycling --%>
                                            <c:choose>
                                                <c:when test="${loop.index % 5 == 0}"><div class="name-avatar avatar-a">${fn:substring(emp.firstName,0,1)}${fn:substring(emp.lastName,0,1)}</div></c:when>
                                                <c:when test="${loop.index % 5 == 1}"><div class="name-avatar avatar-b">${fn:substring(emp.firstName,0,1)}${fn:substring(emp.lastName,0,1)}</div></c:when>
                                                <c:when test="${loop.index % 5 == 2}"><div class="name-avatar avatar-c">${fn:substring(emp.firstName,0,1)}${fn:substring(emp.lastName,0,1)}</div></c:when>
                                                <c:when test="${loop.index % 5 == 3}"><div class="name-avatar avatar-d">${fn:substring(emp.firstName,0,1)}${fn:substring(emp.lastName,0,1)}</div></c:when>
                                                <c:otherwise><div class="name-avatar avatar-e">${fn:substring(emp.firstName,0,1)}${fn:substring(emp.lastName,0,1)}</div></c:otherwise>
                                            </c:choose>
                                            <div>
                                                <div class="emp-name">${emp.firstName} ${emp.lastName}</div>
                                                <div class="emp-email">${emp.email}</div>
                                            </div>
                                        </div>
                                    </td>

                                    <td>
                                        <span class="dept-badge dept-${emp.department}">${emp.department}</span>
                                    </td>

                                    <td class="emp-designation">${emp.designation}</td>

                                    <td class="salary-val">&#8377;${emp.salary}</td>

                                    <td class="date-val">${emp.dateJoined}</td>

                                    <td>
                                        <div class="actions-cell">
                                            <a href="edit?id=${emp.id}" class="btn-icon btn-edit" title="Edit">
                                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
                                            </a>
                                            <a href="delete?id=${emp.id}" class="btn-icon btn-delete" title="Delete"
                                               onclick="return confirm('Delete ${emp.firstName} ${emp.lastName}? This cannot be undone.')">
                                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>

                            <!-- Empty state -->
                            <c:if test="${empty listEmployee}">
                                <tr>
                                    <td colspan="7" class="empty-state">
                                        <div class="empty-icon">
                                            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="17" y1="11" x2="23" y2="11"/></svg>
                                        </div>
                                        <h3>No employees yet</h3>
                                        <p>Start by registering your first team member.</p>
                                        <a href="new" class="btn btn-primary btn-sm">Register Employee</a>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>

                <c:if test="${not empty listEmployee}">
                    <div class="table-footer">
                        <p>Showing <strong>${listEmployee.size()}</strong> employee<c:if test="${listEmployee.size() != 1}">s</c:if></p>
                    </div>
                </c:if>

            </div><%-- .table-card --%>

        </div>
    </div>

</body>
</html>
