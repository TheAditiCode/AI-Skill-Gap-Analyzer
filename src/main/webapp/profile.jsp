
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile | AI Skill Gap Analyzer</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: #f5f7fc;
            color: #172554;
            min-height: 100vh;
        }

        a {
            text-decoration: none;
        }

        /* MAIN LAYOUT */

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR - SAME AS DASHBOARD */

        .sidebar {
            width: 255px;
            min-width: 255px;
            background: linear-gradient(180deg, #182957, #252d68);
            color: white;
            padding: 30px 20px;
            display: flex;
            flex-direction: column;
            position: fixed;
            top: 0;
            bottom: 0;
            left: 0;
            z-index: 10;
        }

        .brand {
            font-size: 20px;
            font-weight: 800;
            line-height: 1.5;
            margin-bottom: 45px;
            padding-left: 8px;
            color: #a99aff;
        }

        .brand-text {
            color: #a99aff;
        }

        .nav-label {
            color: #9ba8d1;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            margin: 0 0 15px 12px;
        }

        .nav-links {
            display: flex;
            flex-direction: column;
            gap: 9px;
        }

        .nav-links a {
            display: flex;
            width: 100%;
            align-items: center;
            gap: 13px;
            padding: 13px 14px;
            border-radius: 10px;
            color: #c7cfea;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            transition: .25s;
        }

        .nav-links a:hover,
        .nav-links a.active {
            background: rgba(255,255,255,0.13);
            color: white;
            text-decoration: none;
        }

        .nav-icon {
            font-size: 18px;
            width: 23px;
            min-width: 23px;
            text-align: center;
        }

        .sidebar-bottom {
            margin-top: auto;
        }

        .sidebar-bottom a {
            display: block;
            background: rgba(255,255,255,0.1);
            color: #ffc6ce;
            padding: 13px;
            border-radius: 10px;
            text-align: center;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: .2s;
        }

        .sidebar-bottom a:hover {
            background: rgba(255,255,255,0.18);
        }

        /* MAIN CONTENT */

        .main {
            margin-left: 255px;
            width: calc(100% - 255px);
            min-width: 0;
            padding: 35px 5%;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .topbar h1 {
            margin: 0;
            font-size: 27px;
            color: #172554;
        }

        .topbar p {
            color: #64748b;
            font-size: 14px;
            margin: 8px 0 0;
        }

        .status {
            background: #dcfce7;
            color: #15803d;
            padding: 9px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        /* PROFILE CARD */

        .profile-card {
            background: white;
            border-radius: 18px;
            box-shadow: 0 5px 25px rgba(15,23,42,.05);
            overflow: hidden;
            max-width: 850px;
        }

        .profile-banner {
            height: 145px;
            background: linear-gradient(120deg, #3156c9, #7c3aed);
        }

        .profile-content {
            padding: 0 35px 35px;
        }

        .profile-heading {
            display: flex;
            align-items: flex-end;
            gap: 20px;
            margin-top: -48px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .avatar {
            width: 105px;
            height: 105px;
            border-radius: 50%;
            background: #e0e7ff;
            border: 5px solid white;
            color: #3156c9;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 38px;
            font-weight: 800;
            text-transform: uppercase;
            flex-shrink: 0;
        }

        .profile-name {
            padding-bottom: 10px;
        }

        .profile-name h2 {
            margin: 0 0 6px;
            font-size: 22px;
            color: #172554;
        }

        .profile-name p {
            margin: 0;
            color: #64748b;
            font-size: 13px;
        }

        /* PERSONAL INFORMATION */

        .section-title {
            font-size: 16px;
            font-weight: 700;
            margin: 25px 0 15px;
            color: #172554;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0,1fr));
            gap: 16px;
        }

        .detail-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 19px;
            border-radius: 12px;
            min-width: 0;
            transition: .2s;
        }

        .detail-box:hover {
            border-color: #c7d2fe;
            background: #f5f7ff;
        }

        .detail-label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #64748b;
            margin-bottom: 10px;
        }

        .detail-value {
            display: block;
            font-size: 15px;
            font-weight: 700;
            color: #172554;
            overflow-wrap: anywhere;
        }

        /* BUTTONS */

        .actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 28px;
        }

        .btn {
            display: inline-block;
            text-decoration: none;
            padding: 12px 19px;
            border-radius: 9px;
            font-size: 13px;
            font-weight: 700;
            transition: .2s;
        }

        .primary {
            background: #5146e5;
            color: white;
        }

        .primary:hover {
            background: #4035c7;
        }

        .secondary {
            background: #eef2ff;
            color: #5146e5;
        }

        .secondary:hover {
            background: #dbe4ff;
        }

        /* FOOTER */

        footer {
            text-align: center;
            color: #9aa4b7;
            font-size: 11px;
            padding: 30px 10px 10px;
            max-width: 850px;
        }

        /* RESPONSIVE */

        @media(max-width: 900px) {
            .main {
                padding: 30px 25px;
            }
        }

        @media(max-width: 750px) {
            .details-grid {
                grid-template-columns: 1fr;
            }

            .profile-content {
                padding: 0 20px 25px;
            }

            .topbar h1 {
                font-size: 23px;
            }
        }

        @media(max-width: 650px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                min-width: 0;
                position: relative;
                padding: 16px;
            }

            .brand {
                margin-bottom: 15px;
                padding: 0 5px;
            }

            .nav-label,
            .sidebar-bottom {
                display: none;
            }

            .nav-links {
                flex-direction: row;
                flex-wrap: wrap;
                gap: 5px;
            }

            .nav-links a {
                width: auto;
                padding: 10px;
                font-size: 11px;
                gap: 6px;
            }

            .main {
                margin-left: 0;
                width: 100%;
                padding: 24px 18px;
            }

            .profile-heading {
                gap: 12px;
            }

            .profile-name h2 {
                font-size: 19px;
            }

            .actions {
                flex-direction: column;
            }

            .btn {
                text-align: center;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="brand">
            🎓 <span class="brand-text">AI Skill Gap<br>Analyzer</span>
        </div>

        <div class="nav-label">MAIN MENU</div>

        <nav class="nav-links">

            <a href="dashboard.jsp">
                <span class="nav-icon">⌂</span>
                <span class="nav-text">Dashboard</span>
            </a>

            <a href="SkillServlet">
                <span class="nav-icon">▤</span>
                <span class="nav-text">Manage Skills</span>
            </a>

            <a href="skill-gap.jsp">
                <span class="nav-icon">◎</span>
                <span class="nav-text">Skill Gap Analysis</span>
            </a>

            <a href="profile.jsp" class="active">
                <span class="nav-icon">♙</span>
                <span class="nav-text">My Profile</span>
            </a>

        </nav>

        <div class="sidebar-bottom">
            <a href="LogoutServlet">↪ Logout</a>
        </div>

    </aside>

    <!-- MAIN CONTENT -->
    <main class="main">

        <div class="topbar">

            <div>
                <h1>My Profile</h1>
                <p>View your personal account information.</p>
            </div>

            <span class="status">● Account Active</span>

        </div>

        <!-- PROFILE CARD -->
        <div class="profile-card">

            <div class="profile-banner"></div>

            <div class="profile-content">

                <!-- PROFILE HEADER -->
                <div class="profile-heading">

                    <div class="avatar">
                        <c:choose>
                            <c:when test="${not empty sessionScope.studentName}">
                                <c:out value="${sessionScope.studentName.substring(0,1)}"/>
                            </c:when>
                            <c:otherwise>S</c:otherwise>
                        </c:choose>
                    </div>

                    <div class="profile-name">
                        <h2>
                            <c:out value="${sessionScope.studentName}"/>
                        </h2>
                        <p>Student Account</p>
                    </div>

                </div>

                <!-- STUDENT INFORMATION -->
                <div class="section-title">
                    Personal Information
                </div>

                <div class="details-grid">

                    <div class="detail-box">
                        <span class="detail-label">STUDENT ID</span>
                        <span class="detail-value">
                            <c:out value="${sessionScope.studentId}"/>
                        </span>
                    </div>

                    <div class="detail-box">
                        <span class="detail-label">FULL NAME</span>
                        <span class="detail-value">
                            <c:out value="${sessionScope.studentName}"/>
                        </span>
                    </div>

                    <div class="detail-box">
                        <span class="detail-label">EMAIL ADDRESS</span>
                        <span class="detail-value">
                            <c:out value="${sessionScope.studentEmail}"/>
                        </span>
                    </div>

                    <div class="detail-box">
                        <span class="detail-label">ACCOUNT STATUS</span>
                        <span class="detail-value" style="color:#16a34a;">
                            ● Active
                        </span>
                    </div>

                </div>

                <!-- ACTION BUTTONS -->
                <div class="actions">

                    <a href="dashboard.jsp" class="btn primary">
                        ← Back to Dashboard
                    </a>

                    <a href="SkillServlet" class="btn secondary">
                        Manage My Skills →
                    </a>

                </div>

            </div>

        </div>

        <footer>
            © 2026 AI Skill Gap Analyzer. All rights reserved.
        </footer>

    </main>

</div>

</body>
</html>
