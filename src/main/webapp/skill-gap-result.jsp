
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Skill Gap Results | AI Skill Gap Analyzer</title>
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

        /* SIDEBAR - SAME AS DASHBOARD AND PROFILE */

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
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 28px;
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
            line-height: 1.6;
        }

        .result-label {
            background: #e0e7ff;
            color: #5146e5;
            padding: 9px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        /* SELECTED CAREER */

        .career-card {
            background: linear-gradient(120deg, #3156c9, #7046c5);
            color: white;
            padding: 27px;
            border-radius: 16px;
            margin-bottom: 25px;
            box-shadow: 0 8px 22px rgba(49,86,201,.15);
        }

        .career-card .small {
            font-size: 12px;
            opacity: .85;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .career-card h2 {
            margin: 10px 0 0;
            font-size: 24px;
            overflow-wrap: anywhere;
        }

        /* SUMMARY CARDS */

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 17px;
            margin-bottom: 28px;
        }

        .summary-card {
            background: white;
            padding: 21px;
            border-radius: 13px;
            border: 1px solid #e8edf5;
            box-shadow: 0 4px 15px rgba(15,23,42,.03);
            transition: .2s;
        }

        .summary-card:hover {
            transform: translateY(-3px);
        }

        .summary-card .number {
            font-size: 29px;
            font-weight: 800;
            margin-bottom: 7px;
        }

        .summary-card p {
            margin: 0;
            color: #64748b;
            font-size: 13px;
            font-weight: 600;
        }

        .green {
            color: #16a34a;
        }

        .orange {
            color: #d97706;
        }

        .red {
            color: #dc2626;
        }

        /* SKILL SECTIONS */

        .section-card {
            background: white;
            border: 1px solid #e8edf5;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(15,23,42,.03);
        }

        .section-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 18px;
        }

        .section-heading h2 {
            margin: 0;
            font-size: 17px;
        }

        .count {
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .matched-count {
            background: #dcfce7;
            color: #15803d;
        }

        .improve-count {
            background: #fef3c7;
            color: #b45309;
        }

        .missing-count {
            background: #fee2e2;
            color: #b91c1c;
        }

        .skill-list {
            display: flex;
            flex-wrap: wrap;
            gap: 11px;
        }

        .skill-item {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 11px 15px;
            border-radius: 9px;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
            overflow-wrap: anywhere;
            transition: .2s;
        }

        .skill-item:hover {
            background: #f1f5f9;
        }

        .matched-section {
            border-left: 5px solid #16a34a;
        }

        .improve-section {
            border-left: 5px solid #d97706;
        }

        .missing-section {
            border-left: 5px solid #dc2626;
        }

        .empty {
            color: #94a3b8;
            font-size: 13px;
            font-style: italic;
            margin: 0;
            padding: 8px 0;
            line-height: 1.7;
        }

        /* ACTION BUTTONS */

        .actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 28px;
        }

        .btn {
            display: inline-block;
            text-decoration: none;
            padding: 13px 19px;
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
            transform: translateY(-2px);
        }

        .secondary {
            background: #e8edff;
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
        }

        /* TABLET */

        @media(max-width: 850px) {
            .summary-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .main {
                padding: 30px 25px;
            }
        }

        /* MOBILE */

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
                padding: 24px 16px;
            }

            .topbar h1 {
                font-size: 23px;
            }

            .career-card {
                padding: 22px;
            }

            .career-card h2 {
                font-size: 20px;
            }

            .summary-grid {
                grid-template-columns: 1fr;
            }

            .section-card {
                padding: 19px;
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
                <span>Dashboard</span>
            </a>

            <a href="SkillServlet">
                <span class="nav-icon">▤</span>
                <span>Manage Skills</span>
            </a>

            <a href="skill-gap.jsp" class="active">
                <span class="nav-icon">◎</span>
                <span>Skill Gap Analysis</span>
            </a>

            <a href="profile.jsp">
                <span class="nav-icon">♙</span>
                <span>My Profile</span>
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
                <h1>Skill Gap Analysis</h1>
                <p>Understand your skills and identify areas to improve.</p>
            </div>

            <span class="result-label">✦ Analysis Results</span>

        </div>

        <!-- SELECTED CAREER -->

        <div class="career-card">

            <div class="small">Your Selected Career Path</div>

            <h2>
                <c:out value="${careerName}"/>
            </h2>

        </div>

        <!-- SUMMARY -->

        <div class="summary-grid">

            <div class="summary-card">

                <div class="number green">
                    <c:out value="${matchedSkills.size()}"/>
                </div>

                <p>Skills You Have</p>

            </div>

            <div class="summary-card">

                <div class="number orange">
                    <c:out value="${improveSkills.size()}"/>
                </div>

                <p>Skills to Improve</p>

            </div>

            <div class="summary-card">

                <div class="number red">
                    <c:out value="${missingSkills.size()}"/>
                </div>

                <p>Missing Skills</p>

            </div>

        </div>

        <!-- MATCHED SKILLS -->

        <div class="section-card matched-section">

            <div class="section-heading">

                <h2>✓ Skills You Have</h2>

                <span class="count matched-count">
                    <c:out value="${matchedSkills.size()}"/> Skills
                </span>

            </div>

            <c:choose>

                <c:when test="${not empty matchedSkills}">

                    <div class="skill-list">

                        <c:forEach var="skill" items="${matchedSkills}">

                            <div class="skill-item">
                                ✓ <c:out value="${skill}"/>
                            </div>

                        </c:forEach>

                    </div>

                </c:when>

                <c:otherwise>

                    <p class="empty">
                        No matching skills found yet. Start adding skills to your profile.
                    </p>

                </c:otherwise>

            </c:choose>

        </div>

        <!-- SKILLS TO IMPROVE -->

        <div class="section-card improve-section">

            <div class="section-heading">

                <h2>↗ Skills to Improve</h2>

                <span class="count improve-count">
                    <c:out value="${improveSkills.size()}"/> Skills
                </span>

            </div>

            <c:choose>

                <c:when test="${not empty improveSkills}">

                    <div class="skill-list">

                        <c:forEach var="skill" items="${improveSkills}">

                            <div class="skill-item">
                                ↗ <c:out value="${skill}"/>
                            </div>

                        </c:forEach>

                    </div>

                </c:when>

                <c:otherwise>

                    <p class="empty">
                        No skills need improvement.
                    </p>

                </c:otherwise>

            </c:choose>

        </div>

        <!-- MISSING SKILLS -->

        <div class="section-card missing-section">

            <div class="section-heading">

                <h2>✕ Missing Skills</h2>

                <span class="count missing-count">
                    <c:out value="${missingSkills.size()}"/> Skills
                </span>

            </div>

            <c:choose>

                <c:when test="${not empty missingSkills}">

                    <div class="skill-list">

                        <c:forEach var="skill" items="${missingSkills}">

                            <div class="skill-item">
                                + <c:out value="${skill}"/>
                            </div>

                        </c:forEach>

                    </div>

                </c:when>

                <c:otherwise>

                    <p class="empty">
                        No missing skills found. Great progress!
                    </p>

                </c:otherwise>

            </c:choose>

        </div>

        <!-- ACTION BUTTONS -->

        <div class="actions">

            <a href="skill-gap.jsp" class="btn primary">
                ↻ Analyze Another Career
            </a>

            <a href="dashboard.jsp" class="btn secondary">
                ← Back to Dashboard
            </a>

        </div>

        <footer>
            © 2026 AI Skill Gap Analyzer. All rights reserved.
        </footer>

    </main>

</div>

</body>
</html>
