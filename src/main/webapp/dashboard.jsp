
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
            transition: .25s;
        }

        .nav-links a:hover,
        .nav-links a.active {
            background: rgba(255,255,255,.13);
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
            background: rgba(255,255,255,.1);
            color: #ffc6ce;
            padding: 13px;
            border-radius: 10px;
            text-align: center;
            font-size: 13px;
            font-weight: 600;
        }

        .sidebar-bottom a:hover {
            background: rgba(255,255,255,.18);
        }

        /* MAIN */

        .main {
            margin-left: 255px;
            width: calc(100% - 255px);
            min-width: 0;
        }

        .topbar {
            min-height: 75px;
            background: white;
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 15px 40px;
            gap: 15px;
        }

        .topbar-title {
            font-size: 14px;
            font-weight: 600;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 13px;
            color: var(--muted);
            font-size: 13px;
        }

        .avatar {
            width: 42px;
            height: 42px;
            border-radius: 13px;
            background: linear-gradient(135deg, #6257ee, #9a70ee);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 17px;
            font-weight: 700;
            text-transform: uppercase;
        }

        .content {
            max-width: 1350px;
            margin: auto;
            padding: 35px 40px;
        }

        /* WELCOME */

        .welcome {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 27px;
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
            line-height: 1.7;
        }

        .welcome-tag {
            background: #eeedff;
            color: var(--primary);
            padding: 10px 16px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
        }

        /* PROFILE BANNER */

        .profile-banner {
            background: linear-gradient(110deg, #5146e5, #7770f3);
            border-radius: 18px;
            padding: 27px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 30px;
            box-shadow: 0 10px 28px rgba(81,70,229,.16);
        }

        .profile-banner h2 {
            font-size: 18px;
            margin-bottom: 12px;
        }

        .profile-banner p {
            font-size: 13px;
            color: #e1e0ff;
            margin-top: 7px;
            overflow-wrap: anywhere;
        }

        .profile-banner a {
            background: white;
            color: var(--primary);
            padding: 12px 18px;
            border-radius: 9px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
            transition: .2s;
        }

        .profile-banner a:hover {
            background: #eeedff;
            transform: translateY(-2px);
        }

        /* SECTION */

        .section {
            margin-bottom: 32px;
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
            gap: 12px;
        }

        .section-heading h2 {
            font-size: 18px;
            font-weight: 700;
        }

        .section-heading p {
            color: var(--muted);
            font-size: 12px;
            margin-top: 5px;
            line-height: 1.6;
        }

        /* OVERVIEW CARDS */

        .overview-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .overview-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 15px;
            padding: 21px;
            display: flex;
            align-items: center;
            gap: 15px;
            min-width: 0;
        }

        .overview-icon {
            width: 48px;
            height: 48px;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            flex-shrink: 0;
        }

        .purple { background: #efedff; }
        .blue { background: #e9f2ff; }
        .pink { background: #fff0f3; }

        .overview-card h3 {
            font-size: 13px;
            margin-bottom: 5px;
        }

        .overview-card p {
            font-size: 11px;
            color: var(--muted);
            line-height: 1.5;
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
            padding: 24px;
            min-height: 225px;
            display: flex;
            flex-direction: column;
            transition: .25s;
            box-shadow: 0 4px 18px rgba(30,45,90,.035);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(30,45,90,.09);
        }

        .card-icon {
            width: 49px;
            height: 49px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 13px;
            font-size: 22px;
            margin-bottom: 19px;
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
            transition: .2s;
        }

        .card a:hover {
            background: var(--primary-dark);
        }

        /* CAREER EXPLORATION */

        .career-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .career-card {
            background: white;
            padding: 22px;
            border: 1px solid var(--border);
            border-radius: 15px;
            transition: .25s;
        }

        .career-card:hover {
            transform: translateY(-4px);
            border-color: #c7c2ff;
            box-shadow: 0 9px 25px rgba(30,45,90,.07);
        }

        .career-emoji {
            font-size: 27px;
            margin-bottom: 14px;
        }

        .career-card h3 {
            font-size: 15px;
            margin-bottom: 8px;
        }

        .career-card p {
            color: var(--muted);
            font-size: 12px;
            line-height: 1.7;
            min-height: 61px;
        }

        .career-card a {
            display: inline-block;
            margin-top: 14px;
            color: var(--primary);
            font-size: 12px;
            font-weight: 700;
        }

        .career-card a:hover {
            color: var(--primary-dark);
        }

        /* GETTING STARTED */

        .steps-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
        }

        .step {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            padding: 16px 0;
            border-bottom: 1px solid var(--border);
        }

        .step:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .step-number {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background: #eeedff;
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 800;
            flex-shrink: 0;
        }

        .step h3 {
            font-size: 13px;
            margin-bottom: 6px;
        }

        .step p {
            color: var(--muted);
            font-size: 12px;
            line-height: 1.7;
        }

        /* BOTTOM HELP CARD */

        .help-card {
            background: linear-gradient(110deg, #172554, #35458d);
            border-radius: 16px;
            color: white;
            padding: 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            flex-wrap: wrap;
        }

        .help-card h2 {
            font-size: 17px;
            margin-bottom: 8px;
        }

        .help-card p {
            color: #cbd5e1;
            font-size: 12px;
            line-height: 1.7;
        }

        .help-card a {
            background: white;
            color: #3156c9;
            padding: 12px 17px;
            border-radius: 9px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        footer {
            text-align: center;
            color: #9aa4b7;
            font-size: 11px;
            padding: 30px 10px 10px;
        }

        /* RESPONSIVE */

        @media(max-width: 1150px) {
            .overview-grid,
            .career-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .cards {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media(max-width: 850px) {
            .sidebar {
                width: 210px;
            }

            .main {
                margin-left: 210px;
                width: calc(100% - 210px);
            }

            .content {
                padding: 28px 22px;
            }

            .topbar {
                padding: 15px 22px;
            }
        }

        @media(max-width: 650px) {
            .sidebar {
                width: 100%;
                position: relative;
                padding: 16px;
            }

            .brand {
                margin-bottom: 15px;
                padding: 0 5px;
                font-size: 17px;
            }

            .brand-text {
                display: inline;
            }

            .nav-label {
                display: none;
            }

            .nav-links {
                flex-direction: row;
                flex-wrap: wrap;
                gap: 5px;
            }

            .nav-links a {
                padding: 10px;
                gap: 6px;
                font-size: 11px;
            }

            .nav-icon {
                width: auto;
                font-size: 15px;
            }

            .nav-text {
                display: inline;
            }

            .sidebar-bottom {
                display: none;
            }

            .main {
                margin-left: 0;
                width: 100%;
            }

            .topbar {
                min-height: 65px;
                padding: 12px 18px;
            }

            .content {
                padding: 25px 17px;
            }

            .welcome h1 {
                font-size: 22px;
            }

            .profile-banner {
                padding: 22px;
                align-items: flex-start;
                flex-direction: column;
            }

            .overview-grid,
            .career-grid,
            .cards {
                grid-template-columns: 1fr;
            }

            .career-card p {
                min-height: auto;
            }

            .help-card {
                align-items: flex-start;
                flex-direction: column;
            }
        }

        @media(max-width: 380px) {
            .nav-links a {
                font-size: 10px;
                padding: 8px;
            }

            .topbar-right > span {
                display: none;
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
            <a href="LogoutServlet">↪ Logout</a>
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
                    <c:choose>
                        <c:when test="${not empty sessionScope.studentName}">
                            <c:out value="${sessionScope.studentName.substring(0,1)}"/>
                        </c:when>
                        <c:otherwise>S</c:otherwise>
                    </c:choose>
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
                        Build your technical skills, discover your strengths,
                        and take the next step toward your dream career.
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

            <!-- OVERVIEW -->
            <section class="section">

                <div class="section-heading">
                    <div>
                        <h2>Your Workspace Overview</h2>
                        <p>Everything you need to improve your career readiness.</p>
                    </div>
                </div>

                <div class="overview-grid">

                    <div class="overview-card">
                        <div class="overview-icon purple">📚</div>
                        <div>
                            <h3>Skill Management</h3>
                            <p>Organize and update your technical skills.</p>
                        </div>
                    </div>

                    <div class="overview-card">
                        <div class="overview-icon blue">🎯</div>
                        <div>
                            <h3>Career Analysis</h3>
                            <p>Compare your skills with career requirements.</p>
                        </div>
                    </div>

                    <div class="overview-card">
                        <div class="overview-icon pink">🚀</div>
                        <div>
                            <h3>Career Growth</h3>
                            <p>Identify what to learn next for your goals.</p>
                        </div>
                    </div>

                </div>

            </section>

            <!-- FEATURES -->
            <section class="section">

                <div class="section-heading">
                    <div>
                        <h2>Explore Your Workspace</h2>
                        <p>Choose what you want to work on today.</p>
                    </div>
                </div>

                <div class="cards">

                    <div class="card">
                        <div class="card-icon purple">📚</div>
                        <h3>Manage Your Skills</h3>
                        <p>
                            Add technical skills, view your existing skills,
                            and update or delete your proficiency levels.
                        </p>
                        <a href="SkillServlet">Manage Skills →</a>
                    </div>

                    <div class="card">
                        <div class="card-icon blue">🎯</div>
                        <h3>Skill Gap Analysis</h3>
                        <p>
                            Compare your current skills with the requirements
                            of your desired career.
                        </p>
                        <a href="skill-gap.jsp">Analyze My Skills →</a>
                    </div>

                    <div class="card">
                        <div class="card-icon pink">👤</div>
                        <h3>My Profile</h3>
                        <p>
                            View your registered student information
                            and account details.
                        </p>
                        <a href="profile.jsp">View Profile →</a>
                    </div>

                </div>

            </section>

            <!-- CAREER EXPLORATION -->
            <section class="section">

                <div class="section-heading">
                    <div>
                        <h2>Explore Career Opportunities</h2>
                        <p>Choose a career path to discover its required skills.</p>
                    </div>
                </div>

                <div class="career-grid">

                    <div class="career-card">
                        <div class="career-emoji">☕</div>
                        <h3>Java Developer</h3>
                        <p>
                            Explore Java programming, OOP concepts,
                            JDBC, Servlets and backend development.
                        </p>
                        <a href="skill-gap.jsp">Explore Career →</a>
                    </div>

                    <div class="career-card">
                        <div class="career-emoji">🌐</div>
                        <h3>Web Developer</h3>
                        <p>
                            Explore HTML, CSS, JavaScript and
                            modern web application development.
                        </p>
                        <a href="skill-gap.jsp">Explore Career →</a>
                    </div>

                    <div class="career-card">
                        <div class="career-emoji">📊</div>
                        <h3>Data Analyst</h3>
                        <p>
                            Explore SQL, statistics, data analysis
                            and data visualization.
                        </p>
                        <a href="skill-gap.jsp">Explore Career →</a>
                    </div>

                </div>

            </section>

            <!-- GETTING STARTED -->
            <section class="section">

                <div class="section-heading">
                    <div>
                        <h2>How to Get Started</h2>
                        <p>Follow these steps to make the most of your analyzer.</p>
                    </div>
                </div>

                <div class="steps-card">

                    <div class="step">
                        <div class="step-number">01</div>
                        <div>
                            <h3>Add Your Technical Skills</h3>
                            <p>
                                Open Manage Skills and add the technical
                                skills you already know. Select your proficiency level.
                            </p>
                        </div>
                    </div>

                    <div class="step">
                        <div class="step-number">02</div>
                        <div>
                            <h3>Select Your Dream Career</h3>
                            <p>
                                Open Skill Gap Analysis and select the
                                career you want to prepare for.
                            </p>
                        </div>
                    </div>

                    <div class="step">
                        <div class="step-number">03</div>
                        <div>
                            <h3>Review Your Analysis</h3>
                            <p>
                                Check your matching, improvement and
                                missing skills in the analysis results.
                            </p>
                        </div>
                    </div>

                    <div class="step">
                        <div class="step-number">04</div>
                        <div>
                            <h3>Improve Your Skills</h3>
                            <p>
                                Use your identified skill gaps to plan
                                your learning and update your skills as you progress.
                            </p>
                        </div>
                    </div>

                </div>

            </section>

            <!-- QUICK HELP -->
            <section class="section">

                <div class="help-card">
                    <div>
                        <h2>Ready to discover your skill gaps? 🚀</h2>
                        <p>
                            Start your career analysis and find out
                            which skills you should focus on next.
                        </p>
                    </div>

                    <a href="skill-gap.jsp">Start Analysis →</a>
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
