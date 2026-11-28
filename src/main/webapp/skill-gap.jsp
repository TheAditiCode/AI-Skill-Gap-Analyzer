
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Skill Gap Analysis | AI Skill Gap Analyzer</title>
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
            margin-top: 9px;
            line-height: 1.7;
        }

        /* INTRODUCTION */

        .intro-card {
            background: linear-gradient(120deg, #3156c9, #7046c5);
            color: white;
            padding: 28px;
            border-radius: 16px;
            margin-bottom: 28px;
            box-shadow: 0 8px 22px rgba(49,86,201,.15);
        }

        .intro-card h2 {
            margin: 0 0 10px;
            font-size: 21px;
        }

        .intro-card p {
            margin: 0;
            line-height: 1.7;
            font-size: 13px;
            opacity: .9;
            max-width: 650px;
        }

        /* CAREER SELECTION */

        .section-title {
            font-size: 17px;
            margin: 0 0 17px;
            color: #172554;
        }

        .career-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .career-option {
            position: relative;
            min-width: 0;
        }

        .career-option input {
            position: absolute;
            opacity: 0;
            pointer-events: none;
        }

        .career-card {
            display: block;
            height: 100%;
            background: white;
            padding: 23px;
            border: 2px solid #e2e8f0;
            border-radius: 15px;
            cursor: pointer;
            transition: .2s;
        }

        .career-card:hover {
            border-color: #93a9f5;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(49,86,201,.07);
        }

        .career-option input:checked + .career-card {
            border-color: #5146e5;
            background: #f5f7ff;
            box-shadow: 0 0 0 3px rgba(81,70,229,.09);
        }

        .career-option input:focus-visible + .career-card {
            outline: 3px solid #93a9f5;
            outline-offset: 3px;
        }

        .career-icon {
            width: 53px;
            height: 53px;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            margin-bottom: 19px;
        }

        .java-icon {
            background: #fff1e6;
        }

        .web-icon {
            background: #e0e7ff;
        }

        .data-icon {
            background: #dcfce7;
        }

        .career-card h3 {
            margin: 0 0 9px;
            font-size: 16px;
            color: #172554;
        }

        .career-card p {
            margin: 0;
            color: #64748b;
            font-size: 12px;
            line-height: 1.7;
        }

        .select-label {
            display: block;
            margin-top: 17px;
            font-size: 12px;
            font-weight: 700;
            color: #5146e5;
        }

        /* FORM ACTIONS */

        .form-actions {
            background: white;
            border: 1px solid #e8edf5;
            border-radius: 13px;
            padding: 20px;
            margin-top: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .hint {
            color: #64748b;
            font-size: 12px;
            line-height: 1.6;
        }

        .buttons {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn {
            border: none;
            text-decoration: none;
            padding: 13px 19px;
            border-radius: 9px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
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
        }

        /* TABLET */

        @media(max-width: 950px) {
            .career-grid {
                grid-template-columns: 1fr;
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

            .intro-card {
                padding: 22px;
            }

            .form-actions {
                align-items: stretch;
                flex-direction: column;
            }

            .buttons {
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

            <h1>Skill Gap Analysis</h1>

            <p>
                Select your desired career path and discover which skills
                you already have and which ones you need to develop.
            </p>

        </div>

        <!-- INTRODUCTION -->

        <div class="intro-card">

            <h2>🎯 Plan Your Career Journey</h2>

            <p>
                Compare your current skills with the skills required for your
                chosen career. Your analysis will help you identify strengths,
                improvement areas, and missing skills.
            </p>

        </div>

        <!-- CAREER SELECTION -->

        <h2 class="section-title">Choose Your Career Path</h2>

        <form action="SkillGapServlet" method="get" id="careerForm">

            <div class="career-grid">

                <!-- JAVA DEVELOPER -->

                <div class="career-option">

                    <input type="radio"
                           name="careerId"
                           id="java"
                           value="1"
                           required>

                    <label for="java" class="career-card">

                        <div class="career-icon java-icon">☕</div>

                        <h3>Java Developer</h3>

                        <p>
                            Focus on Java programming, object-oriented
                            concepts, JDBC, Servlets and backend development.
                        </p>

                        <span class="select-label">
                            SELECT THIS CAREER →
                        </span>

                    </label>

                </div>

                <!-- WEB DEVELOPER -->

                <div class="career-option">

                    <input type="radio"
                           name="careerId"
                           id="web"
                           value="2">

                    <label for="web" class="career-card">

                        <div class="career-icon web-icon">🌐</div>

                        <h3>Web Developer</h3>

                        <p>
                            Build websites and web applications using
                            HTML, CSS, JavaScript and backend technologies.
                        </p>

                        <span class="select-label">
                            SELECT THIS CAREER →
                        </span>

                    </label>

                </div>

                <!-- DATA ANALYST -->

                <div class="career-option">

                    <input type="radio"
                           name="careerId"
                           id="data"
                           value="3">

                    <label for="data" class="career-card">

                        <div class="career-icon data-icon">📊</div>

                        <h3>Data Analyst</h3>

                        <p>
                            Explore data analysis, SQL, spreadsheets,
                            statistics and data visualization skills.
                        </p>

                        <span class="select-label">
                            SELECT THIS CAREER →
                        </span>

                    </label>

                </div>

            </div>

            <!-- FORM BUTTONS -->

            <div class="form-actions">

                <div class="hint">
                    Select one career to continue with your skill analysis.
                </div>

                <div class="buttons">

                    <a href="dashboard.jsp" class="btn secondary">
                        ← Dashboard
                    </a>

                    <button type="submit" class="btn primary">
                        Analyze My Skills →
                    </button>

                </div>

            </div>

        </form>

        <footer>
            © 2026 AI Skill Gap Analyzer. All rights reserved.
        </footer>

    </main>

</div>

</body>
</html>
