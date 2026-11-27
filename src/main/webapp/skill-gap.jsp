
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html>
<head>
    <title>Skill Gap Analysis</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        * { box-sizing: border-box; font-family: Arial, sans-serif; }

        body {
            margin: 0;
            background: #f1f5f9;
            color: #172554;
        }

        header {
            background: linear-gradient(120deg,#172554,#3156c9);
            color: white;
            padding: 22px 7%;
        }

        .container {
            max-width: 850px;
            margin: 40px auto;
            padding: 20px;
        }

        .card {
            background: white;
            padding: 28px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(0,0,0,.05);
        }

        select, button {
            width: 100%;
            padding: 13px;
            margin-top: 12px;
            border-radius: 7px;
            font-size: 15px;
        }

        select { border: 1px solid #cbd5e1; }

        button {
            background: #3156c9;
            color: white;
            border: none;
            cursor: pointer;
        }

        .back {
            display: inline-block;
            margin-top: 22px;
            color: #3156c9;
            text-decoration: none;
        }
    </style>
</head>

<body>

<header>
    <h2>🎓 AI Skill Gap Analyzer</h2>
</header>

<div class="container">
    <div class="card">

        <h2>🎯 Skill Gap Analysis</h2>

        <p>
            Select your desired career to compare your
            current skills with the required skills.
        </p>

        <form action="SkillGapServlet" method="get">

            <label for="careerId"><strong>Select Career</strong></label>

            <select name="careerId" id="careerId" required>
                <option value="">-- Select Career --</option>

                <option value="1">Java Developer</option>
                <option value="2">Web Developer</option>
                <option value="3">Data Analyst</option>

            </select>

            <button type="submit">Analyze My Skills</button>

        </form>

        <a href="dashboard.jsp" class="back">
            ← Back to Dashboard
        </a>

    </div>
</div>

</body>
</html>
