
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Dashboard | AI Skill Gap Analyzer</title>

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

        :root {
            --primary: #5146e5;
            --primary-dark: #4035c7;
            --navy: #172554;
            --text: #202b45;
            --muted: #8792a9;
            --background: #f5f7fc;
            --border: #edf0f7;
        }

        body {
            background: var(--background);
            color: var(--text);
            min-height: 100vh;
        }

        a {
            text-decoration: none;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR */

        .sidebar {
            width: 255px;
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
        }

        .brand span {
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
            align-items: center;
            gap: 13px;
            padding: 13px 14px;
            border-radius: 10px;
            color: #c7cfea;
            font-size: 13px;
            font-weight: 500;
            transition: 0.25s;
        }

        .nav-links a:hover,
        .nav-links a.active {
            background: rgba(255,255,255,0.13);
            color: white;
        }

        .nav-icon {
            font-size: 18px;
            width: 23px;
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
            font-size: 13px;
            font-weight: 600;
        }

        /* MAIN CONTENT */

        .main {
            margin-left: 255px;
            width: calc(100% - 255px);
        }

        .topbar {
            height: 75px;
            background: white;
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
        }

        .topbar-title {
            font-size: 14px;
            font-weight: 600;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 15px;
            color: var(--muted);
            font-size: 13px;
        }

        .avatar {
            width: 39px;
            height: 39px;
            border-radius: 12px;
            background: linear-gradient(135deg, #6257ee, #9a70ee);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            font-weight: 700;
        }

        .content {
            max-width: 1250px;
            margin: auto;
            padding: 38px 40px;
        }

        /* WELCOME */

        .welcome {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .welcome h1 {
            font-size: 27px;
            font-weight: 800;
            color: #1b2850;
            margin-bottom: 9px;
        }

        .welcome p {
            color: var(--muted);
            font-size: 14px;
            line-height: 1.6;
        }

        .welcome-tag {
            background: #eeedff;
            color: var(--primary);
            padding: 10px 16px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
        }

        /* PROFILE SUMMARY */

        .profile-banner {
            background: linear-gradient(110deg, #5146e5, #7770f3);
            border-radius: 18px;
            padding: 27px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 32px;
            box-shadow: 0 10px 28px rgba(81,70,229,0.16);
        }

        .profile-banner h2 {
            font-size: 18px;
            margin-bottom: 10px;
        }

        .profile-banner p {
            font-size: 13px;
            color: #e1e0ff;
            margin-top: 7px;
        }

        .profile-banner a {
            background: white;
            color: var(--primary);
            padding: 12px 18px;
            border-radius: 9px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* SECTION HEADING */

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 19px;
        }

        .section-heading h2 {
            font-size: 18px;
            font-weight: 700;
        }

        .section-heading p {
            color: var(--muted);
            font-size: 12px;
            margin-top: 5px;
        }

        /* FEATURE CARDS */

        .cards {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 20px;
        }

        .card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 25px;
            min-height: 225px;
            display: flex;
            flex-direction: column;
            transition: 0.25s;
            box-shadow: 0 4px 18px rgba(30,45,90,0.035);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(30,45,90,0.09);
        }

        .card-icon {
            width: 49px;
            height: 49px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 13px;
            font-size: 22px;
            margin-bottom: 20px;
        }

        .purple {
            background: #efedff;
        }

        .blue {
            background: #e9f2ff;
        }

        .pink {
            background: #fff0f3;
        }

        .card h3 {
            font-size: 15px;
            margin-bottom: 10px;
            color: #202b45;
        }

        .card p {
            color: var(--muted);
            font-size: 12px;
            line-height: 1.8;
            margin-bottom: 20px;
            flex: 1;
        }

        .card a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            align-self: flex-start;
            background: var(--primary);
            color: white;
            padding: 11px 16px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            transition: 0.2s;
        }

        .card a:hover {
            background: var(--primary-dark);
        }

        /* FOOTER */

        footer {
            text-align: center;
            color: #9aa4b7;
            font-size: 11px;
            padding: 35px 10px 15px;
        }

        /* RESPONSIVE */

        @media(max-width: 1000px) {
            .cards {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media(max-width: 700px) {
            .sidebar {
                width: 72px;
                padding: 25px 10px;
            }

            .brand {
                font-size: 19px;
                text-align: center;
                padding: 0;
            }

            .brand-text,
            .nav-label,
            .nav-text,
            .sidebar-bottom span {
                display: none;
            }

            .nav-links a {
                justify-content: center;
                padding: 14px 5px;
            }

            .nav-icon {
                font-size: 20px;
            }

            .sidebar-bottom a {
                font-size: 18px;
            }

            .main {
                margin-left: 72px;
                width: calc(100% - 72px);
            }

            .topbar {
                padding: 0 18px;
            }

            .content {
                padding: 28px 18px;
            }

            .welcome h1 {
                font-size: 22px;
            }

            .profile-banner {
                padding: 22px;
                flex-direction: column;
                align-items: flex-start;
            }
        }

        @media(max-width: 480px) {
            .cards {
                grid-template-columns: 1fr;
            }

            .topbar {
                height: 65px;
            }

            .topbar-title {
                font-size: 12px;
            }

            .topbar-right > span {
                display: none;
            }

            .card {
                min-height: 205px;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="brand">
            🎓 <span class="brand-text">AI Skill Gap Analyzer</span>
        </div>

        <div class="nav-label">MAIN MENU</div>

        <nav class="nav-links">

            <a href="dashboard.jsp" class="active">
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

            <a href="profile.jsp">
                <span class="nav-icon">♙</span>
                <span class="nav-text">My Profile</span>
            </a>

        </nav>

        <div class="sidebar-bottom">
            <a href="LogoutServlet">
                <span>↪ Logout</span>
                <span class="nav-icon">↪</span>
            </a>
        </div>

    </aside>

    <!-- MAIN -->
    <main class="main">

        <header class="topbar">

            <div class="topbar-title">
                Student Workspace
            </div>

            <div class="topbar-right">

                <span>Welcome back!</span>

                <div class="avatar">
                    <c:out value="${sessionScope.studentName.substring(0,1)}"/>
                </div>

            </div>

        </header>

        <div class="content">

            <!-- WELCOME -->
            <section class="welcome">

                <div>
                    <h1>
                        Welcome,
                        <c:out value="${sessionScope.studentName}"/> 👋
                    </h1>

                    <p>
                        Manage your technical skills and move closer
                        to your dream career.
                    </p>
                </div>

                <div class="welcome-tag">
                    ✦ Student Dashboard
                </div>

            </section>

            <!-- PROFILE BANNER -->
            <section class="profile-banner">

                <div>

                    <h2>👤 Your Student Profile</h2>

                    <p>
                        Student ID:
                        <c:out value="${sessionScope.studentId}"/>
                    </p>

                    <p>
                        Name:
                        <c:out value="${sessionScope.studentName}"/>
                    </p>

                    <p>
                        Email:
                        <c:out value="${sessionScope.studentEmail}"/>
                    </p>

                </div>

                <a href="profile.jsp">View My Profile →</a>

            </section>

            <!-- FEATURES -->
            <section>

                <div class="section-heading">

                    <div>
                        <h2>Explore Your Workspace</h2>
                        <p>Choose what you want to work on today.</p>
                    </div>

                </div>

                <div class="cards">

                    <!-- MANAGE SKILLS -->
                    <div class="card">

                        <div class="card-icon purple">
                            📚
                        </div>

                        <h3>Manage Your Skills</h3>

                        <p>
                            Add new technical skills, view your
                            existing skills, and update or delete
                            your proficiency levels.
                        </p>

                        <a href="SkillServlet">
                            Manage Skills →
                        </a>

                    </div>

                    <!-- SKILL GAP -->
                    <div class="card">

                        <div class="card-icon blue">
                            🎯
                        </div>

                        <h3>Skill Gap Analysis</h3>

                        <p>
                            Compare your current skills with the
                            requirements of your desired career.
                        </p>

                        <a href="skill-gap.jsp">
                            Analyze My Skills →
                        </a>

                    </div>

                    <!-- PROFILE -->
                    <div class="card">

                        <div class="card-icon pink">
                            👤
                        </div>

                        <h3>My Profile</h3>

                        <p>
                            View your registered student information
                            and account details.
                        </p>

                        <a href="profile.jsp">
                            View Profile →
                        </a>

                    </div>

                </div>

            </section>

            <footer>
                © 2026 AI Skill Gap Analyzer. All rights reserved.
            </footer>

        </div>

    </main>

</div>

</body>
</html>
