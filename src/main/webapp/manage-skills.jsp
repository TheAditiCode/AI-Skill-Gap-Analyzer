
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

    <title>Manage Skills | AI Skill Gap Analyzer</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Inter', sans-serif;
        }

        :root {
            --primary: #5146e5;
            --primary-dark: #4035c7;
            --navy: #182957;
            --text: #202b45;
            --muted: #8792a9;
            --background: #f5f7fc;
            --border: #edf0f7;
            --green: #159b69;
        }

        body {
            background: var(--background);
            color: var(--text);
        }

        a {
            text-decoration: none;
        }

        .layout {
            min-height: 100vh;
        }

        /* SIDEBAR */

        .sidebar {
            width: 245px;
            position: fixed;
            top: 0;
            bottom: 0;
            left: 0;
            background: linear-gradient(180deg, #182957, #252d68);
            padding: 30px 18px;
            color: white;
            z-index: 10;
        }

        .brand {
            font-size: 19px;
            font-weight: 800;
            line-height: 1.5;
            margin-bottom: 48px;
        }

        .brand span {
            color: #a99aff;
        }

        .nav-label {
            color: #9ba8d1;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.5px;
            margin: 0 0 15px 10px;
        }

        .nav-links {
            display: flex;
            flex-direction: column;
            gap: 9px;
        }

        .nav-links a {
            color: #c7cfea;
            padding: 14px;
            border-radius: 10px;
            font-size: 13px;
            display: flex;
            gap: 12px;
            align-items: center;
            transition: .2s;
        }

        .nav-links a:hover,
        .nav-links a.active {
            color: white;
            background: rgba(255,255,255,.14);
        }

        .logout {
            position: absolute;
            bottom: 30px;
            left: 18px;
            right: 18px;
            color: #ffc6ce;
            background: rgba(255,255,255,.1);
            padding: 13px;
            text-align: center;
            border-radius: 9px;
            font-size: 13px;
        }

        /* MAIN */

        .main {
            margin-left: 245px;
        }

        .topbar {
            background: white;
            height: 74px;
            padding: 0 38px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid var(--border);
        }

        .topbar h3 {
            font-size: 14px;
        }

        .student {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 13px;
            color: var(--muted);
        }

        .avatar {
            height: 38px;
            width: 38px;
            border-radius: 12px;
            background: linear-gradient(135deg, #6257ee, #9a70ee);
            display: grid;
            place-items: center;
            color: white;
            font-weight: 700;
        }

        .content {
            max-width: 1250px;
            padding: 36px 38px;
            margin: auto;
        }

        /* PAGE HEADING */

        .heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 27px;
        }

        .heading h1 {
            font-size: 26px;
            font-weight: 800;
            color: #1b2850;
            margin-bottom: 8px;
        }

        .heading p {
            font-size: 13px;
            color: var(--muted);
        }

        .heading-tag {
            background: #eeedff;
            color: var(--primary);
            padding: 10px 15px;
            border-radius: 25px;
            font-size: 12px;
            font-weight: 600;
        }

        /* ALERTS */

        .message,
        .error {
            padding: 14px 17px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 13px;
        }

        .message {
            background: #e4f8ef;
            color: #13794d;
            border: 1px solid #c3eed9;
        }

        .error {
            background: #fff0f0;
            color: #c43c48;
            border: 1px solid #ffd4d4;
        }

        /* SUMMARY */

        .summary {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 17px;
            margin-bottom: 28px;
        }

        .summary-card {
            background: white;
            padding: 21px;
            border-radius: 14px;
            border: 1px solid var(--border);
            box-shadow: 0 4px 16px rgba(30,45,90,.03);
        }

        .summary-card p {
            color: var(--muted);
            font-size: 12px;
            margin-bottom: 13px;
        }

        .summary-card h2 {
            font-size: 27px;
            color: var(--text);
        }

        .summary-icon {
            font-size: 20px;
            margin-bottom: 12px;
        }

        /* PANELS */

        .panel {
            background: white;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 4px 18px rgba(30,45,90,.035);
        }

        .panel-heading {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 23px;
        }

        .panel-heading h2 {
            font-size: 17px;
        }

        .panel-heading p {
            font-size: 12px;
            color: var(--muted);
            margin-top: 5px;
        }

        .panel-icon {
            width: 43px;
            height: 43px;
            border-radius: 12px;
            background: #efedff;
            display: grid;
            place-items: center;
            font-size: 20px;
        }

        /* FORM */

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 16px;
            align-items: end;
        }

        label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 9px;
            color: #34405d;
        }

        input,
        select {
            width: 100%;
            height: 44px;
            padding: 0 13px;
            border: 1px solid #dfe4ef;
            border-radius: 9px;
            background: white;
            color: var(--text);
            font-size: 12px;
            outline: none;
        }

        input:focus,
        select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(81,70,229,.09);
        }

        button {
            border: none;
            cursor: pointer;
            transition: .2s;
            font-weight: 600;
        }

        .add-btn {
            height: 44px;
            padding: 0 19px;
            background: var(--primary);
            color: white;
            border-radius: 9px;
            font-size: 12px;
            white-space: nowrap;
        }

        .add-btn:hover {
            background: var(--primary-dark);
        }

        /* SEARCH */

        .tools {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-bottom: 19px;
        }

        .search-box {
            flex: 1;
            min-width: 180px;
        }

        .filter-box {
            width: 190px;
        }

        .skill-count {
            font-size: 12px;
            color: var(--muted);
            margin-bottom: 15px;
        }

        /* TABLE */

        .table-wrap {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
        }

        th {
            background: #f6f7fc;
            color: #78849c;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: .5px;
            padding: 15px 13px;
            text-align: left;
        }

        td {
            padding: 15px 13px;
            border-bottom: 1px solid #f0f1f6;
            font-size: 12px;
            color: #45516c;
            vertical-align: middle;
        }

        tr:hover td {
            background: #fafaff;
        }

        .skill-name {
            font-weight: 700;
            color: #263353;
        }

        .level {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
        }

        .beginner {
            background: #fff4df;
            color: #b77916;
        }

        .intermediate {
            background: #e8f1ff;
            color: #3268c5;
        }

        .advanced {
            background: #e3f8ed;
            color: #16845a;
        }

        .progress {
            width: 90px;
            height: 6px;
            background: #edf0f7;
            border-radius: 10px;
            overflow: hidden;
            margin-top: 7px;
        }

        .progress-fill {
            height: 100%;
            border-radius: 10px;
        }

        .beginner-fill {
            width: 33%;
            background: #e8ad47;
        }

        .intermediate-fill {
            width: 66%;
            background: #5589ed;
        }

        .advanced-fill {
            width: 100%;
            background: #24ae7a;
        }

        .update-form {
            display: flex;
            gap: 7px;
            align-items: center;
            min-width: 160px;
        }

        .update-form select {
            height: 36px;
            min-width: 105px;
        }

        .update-btn,
        .delete-btn {
            padding: 9px 11px;
            border-radius: 7px;
            font-size: 11px;
            color: white;
        }

        .update-btn {
            background: var(--primary);
        }

        .delete-btn {
            background: #e64c60;
        }

        .empty {
            text-align: center;
            padding: 35px;
            color: var(--muted);
        }

        .back {
            display: inline-block;
            margin-top: 5px;
            color: var(--primary);
            font-size: 13px;
            font-weight: 700;
        }

        .no-results {
            display: none;
            text-align: center;
            color: var(--muted);
            padding: 25px;
            font-size: 13px;
        }

        footer {
            text-align: center;
            padding: 30px;
            color: #9aa4b7;
            font-size: 11px;
        }

        /* RESPONSIVE */

        @media(max-width: 1000px) {
            .summary {
                grid-template-columns: repeat(3, 1fr);
            }

            .form-grid {
                grid-template-columns: 1fr 1fr;
            }

            .add-btn {
                grid-column: 1 / -1;
            }
        }

        @media(max-width: 700px) {
            .sidebar {
                width: 70px;
                padding: 25px 9px;
            }

            .brand {
                font-size: 18px;
                text-align: center;
            }

            .brand-text,
            .nav-label,
            .nav-text,
            .logout span {
                display: none;
            }

            .nav-links a {
                justify-content: center;
                padding: 14px 4px;
            }

            .logout {
                left: 8px;
                right: 8px;
            }

            .main {
                margin-left: 70px;
            }

            .topbar {
                padding: 0 17px;
            }

            .content {
                padding: 25px 16px;
            }

            .summary {
                grid-template-columns: 1fr;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .filter-box {
                width: 100%;
            }

            .panel {
                padding: 18px;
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

            <a href="dashboard.jsp">
                <span>⌂</span>
                <span class="nav-text">Dashboard</span>
            </a>

            <a href="SkillServlet" class="active">
                <span>▤</span>
                <span class="nav-text">Manage Skills</span>
            </a>

            <a href="skill-gap.jsp">
                <span>◎</span>
                <span class="nav-text">Skill Gap Analysis</span>
            </a>

            <a href="profile.jsp">
                <span>♙</span>
                <span class="nav-text">My Profile</span>
            </a>

        </nav>

        <a class="logout" href="LogoutServlet">
            <span>↪ Logout</span>
            <span>↪</span>
        </a>

    </aside>

    <!-- MAIN -->
    <main class="main">

        <header class="topbar">

            <h3>Skill Management Workspace</h3>

            <div class="student">
                <span>Welcome back!</span>
                <div class="avatar">
                    <c:out value="${sessionScope.studentName.substring(0,1)}"/>
                </div>
            </div>

        </header>

        <div class="content">

            <!-- HEADING -->
            <section class="heading">

                <div>
                    <h1>My Skills</h1>
                    <p>Build your technical profile and track your learning progress.</p>
                </div>

                <div class="heading-tag">
                    ✦ Skill Management
                </div>

            </section>

            <!-- ALERTS -->

            <c:if test="${param.success eq 'added'}">
                <div class="message">✓ Skill added successfully!</div>
            </c:if>

            <c:if test="${param.success eq 'updated'}">
                <div class="message">✓ Skill updated successfully!</div>
            </c:if>

            <c:if test="${param.success eq 'deleted'}">
                <div class="message">✓ Skill deleted successfully!</div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="error">
                    Operation failed. Please check your input and try again.
                </div>
            </c:if>

            <!-- SUMMARY -->
            <section class="summary">

                <div class="summary-card">
                    <div class="summary-icon">📚</div>
                    <p>Total Skills</p>
                    <h2 id="totalSkills">0</h2>
                </div>

                <div class="summary-card">
                    <div class="summary-icon">📈</div>
                    <p>Intermediate Skills</p>
                    <h2 id="intermediateSkills">0</h2>
                </div>

                <div class="summary-card">
                    <div class="summary-icon">🏆</div>
                    <p>Advanced Skills</p>
                    <h2 id="advancedSkills">0</h2>
                </div>

            </section>

            <!-- ADD SKILL -->
            <section class="panel">

                <div class="panel-heading">

                    <div class="panel-icon">＋</div>

                    <div>
                        <h2>Add New Skill</h2>
                        <p>Enter a technical skill and select your current proficiency.</p>
                    </div>

                </div>

                <form action="SkillServlet" method="post">

                    <input type="hidden" name="action" value="add">

                    <div class="form-grid">

                        <div>
                            <label>Skill Name</label>
                            <input type="text"
                                   name="skill_name"
                                   placeholder="Example: Java, Python, HTML"
                                   maxlength="100"
                                   required>
                        </div>

                        <div>
                            <label>Proficiency Level</label>
                            <select name="skill_level" required>
                                <option value="">Select your level</option>
                                <option value="Beginner">Beginner</option>
                                <option value="Intermediate">Intermediate</option>
                                <option value="Advanced">Advanced</option>
                            </select>
                        </div>

                        <button type="submit" class="add-btn">
                            + Add Skill
                        </button>

                    </div>

                </form>

            </section>

            <!-- SKILL LIST -->
            <section class="panel">

                <div class="panel-heading">

                    <div class="panel-icon">▤</div>

                    <div>
                        <h2>My Skill Collection</h2>
                        <p>Search, filter, update and manage your skills.</p>
                    </div>

                </div>

                <!-- SEARCH AND FILTER -->

                <div class="tools">

                    <input
                        type="search"
                        id="searchSkill"
                        class="search-box"
                        placeholder="🔍 Search skills...">

                    <select id="filterLevel" class="filter-box">
                        <option value="all">All Levels</option>
                        <option value="beginner">Beginner</option>
                        <option value="intermediate">Intermediate</option>
                        <option value="advanced">Advanced</option>
                    </select>

                </div>

                <div class="skill-count">
                    Showing <strong id="visibleSkills">0</strong> skills
                </div>

                <div class="table-wrap">

                    <table id="skillsTable">

                        <thead>
                            <tr>
                                <th>Skill Name</th>
                                <th>Proficiency</th>
                                <th>Progress</th>
                                <th>Update Level</th>
                                <th>Delete</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="skill" items="${skillList}">

                                <c:set var="levelClass" value="beginner"/>
                                <c:set var="progressClass" value="beginner-fill"/>

                                <c:if test="${skill.skillLevel eq 'Intermediate'}">
                                    <c:set var="levelClass" value="intermediate"/>
                                    <c:set var="progressClass" value="intermediate-fill"/>
                                </c:if>

                                <c:if test="${skill.skillLevel eq 'Advanced'}">
                                    <c:set var="levelClass" value="advanced"/>
                                    <c:set var="progressClass" value="advanced-fill"/>
                                </c:if>

                                <tr class="skill-row"
                                    data-name="${skill.skillName}"
                                    data-level="${skill.skillLevel}">

                                    <td class="skill-name">
                                        <c:out value="${skill.skillName}"/>
                                    </td>

                                    <td>
                                        <span class="level ${levelClass}">
                                            <c:out value="${skill.skillLevel}"/>
                                        </span>
                                    </td>

                                    <td>
                                        <c:out value="${skill.skillLevel}"/>
                                        <div class="progress">
                                            <div class="progress-fill ${progressClass}"></div>
                                        </div>
                                    </td>

                                    <td>

                                        <form action="SkillServlet"
                                              method="post"
                                              class="update-form">

                                            <input type="hidden"
                                                   name="action"
                                                   value="update">

                                            <input type="hidden"
                                                   name="studentSkillId"
                                                   value="${skill.studentSkillId}">

                                            <select name="skill_level" required>
                                                <option value="Beginner"
                                                    ${skill.skillLevel eq 'Beginner' ? 'selected' : ''}>
                                                    Beginner
                                                </option>

                                                <option value="Intermediate"
                                                    ${skill.skillLevel eq 'Intermediate' ? 'selected' : ''}>
                                                    Intermediate
                                                </option>

                                                <option value="Advanced"
                                                    ${skill.skillLevel eq 'Advanced' ? 'selected' : ''}>
                                                    Advanced
                                                </option>
                                            </select>

                                            <button type="submit" class="update-btn">
                                                Update
                                            </button>

                                        </form>

                                    </td>

                                    <td>

                                        <form action="SkillServlet"
                                              method="post"
                                              onsubmit="return confirm('Are you sure you want to delete this skill?');">

                                            <input type="hidden"
                                                   name="action"
                                                   value="delete">

                                            <input type="hidden"
                                                   name="studentSkillId"
                                                   value="${skill.studentSkillId}">

                                            <button type="submit" class="delete-btn">
                                                Delete
                                            </button>

                                        </form>

                                    </td>

                                </tr>

                            </c:forEach>

                            <c:if test="${empty skillList}">
                                <tr>
                                    <td colspan="5" class="empty">
                                        <div style="font-size:32px;margin-bottom:10px;">📚</div>
                                        <strong>No skills added yet</strong>
                                        <p style="margin-top:7px;">Add your first technical skill above.</p>
                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                    <div id="noResults" class="no-results">
                        No matching skills found. Try another search.
                    </div>

                </div>

            </section>

            <a href="dashboard.jsp" class="back">
                ← Back to Dashboard
            </a>

            <footer>
                © 2026 AI Skill Gap Analyzer. All rights reserved.
            </footer>

        </div>

    </main>

</div>

<script>
    const rows = Array.from(document.querySelectorAll(".skill-row"));

    const total = rows.length;

    const beginner = rows.filter(row =>
        row.dataset.level.toLowerCase() === "beginner"
    ).length;

    const intermediate = rows.filter(row =>
        row.dataset.level.toLowerCase() === "intermediate"
    ).length;

    const advanced = rows.filter(row =>
        row.dataset.level.toLowerCase() === "advanced"
    ).length;

    document.getElementById("totalSkills").textContent = total;
    document.getElementById("intermediateSkills").textContent = intermediate;
    document.getElementById("advancedSkills").textContent = advanced;

    const searchInput = document.getElementById("searchSkill");
    const filterInput = document.getElementById("filterLevel");

    function filterSkills() {

        const search = searchInput.value.toLowerCase().trim();
        const filter = filterInput.value.toLowerCase();

        let visible = 0;

        rows.forEach(row => {

            const name = row.dataset.name.toLowerCase();
            const level = row.dataset.level.toLowerCase();

            const matchesName = name.includes(search);
            const matchesLevel = filter === "all" || level === filter;

            const show = matchesName && matchesLevel;

            row.style.display = show ? "" : "none";

            if (show) {
                visible++;
            }
        });

        document.getElementById("visibleSkills").textContent = visible;

        document.getElementById("noResults").style.display =
            (visible === 0 && total > 0) ? "block" : "none";
    }

    searchInput.addEventListener("input", filterSkills);
    filterInput.addEventListener("change", filterSkills);

    filterSkills();
</script>

</body>
</html>
