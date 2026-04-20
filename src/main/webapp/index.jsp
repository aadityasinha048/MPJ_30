<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EmpTrack — Employee Registration System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="landing-container">
        <div class="landing-card">

            <div class="landing-eyebrow">
                <span class="dot"></span>
                HR Management Platform
            </div>

            <h1 class="landing-title">
                Manage your<br><em>workforce</em> with clarity
            </h1>

            <p class="landing-subtitle">
                A streamlined employee registration system. Register, track, update
                and manage your team data — all in one place.
            </p>

            <div class="landing-actions">
                <a href="new" class="btn btn-primary btn-lg">
                    <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="8.5" cy="7" r="4"/><line x1="20" y1="8" x2="20" y2="14"/><line x1="23" y1="11" x2="17" y2="11"/></svg>
                    Register Employee
                </a>
                <a href="list" class="btn btn-secondary btn-lg">
                    <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>
                    View Directory
                </a>
            </div>

            <div class="features-grid">
                <div class="feature-card">
                    <span class="feature-icon">📋</span>
                    <h3>Register</h3>
                    <p>Add new employees with full profile details</p>
                </div>
                <div class="feature-card">
                    <span class="feature-icon">🔍</span>
                    <h3>Directory</h3>
                    <p>Browse every employee at a glance</p>
                </div>
                <div class="feature-card">
                    <span class="feature-icon">✏️</span>
                    <h3>Update</h3>
                    <p>Edit and keep records accurate</p>
                </div>
                <div class="feature-card">
                    <span class="feature-icon">🗑️</span>
                    <h3>Remove</h3>
                    <p>Clean up stale or duplicate entries</p>
                </div>
            </div>
        </div>

        <footer class="landing-footer">
            EmpTrack &nbsp;·&nbsp; JSP + Servlet + JDBC &nbsp;·&nbsp; &copy; 2026
        </footer>
    </div>
</body>
</html>
