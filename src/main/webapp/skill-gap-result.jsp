
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html>
<head>
    <title>Skill Gap Results</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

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
            max-width: 950px;
            margin: 35px auto;
            padding: 20px;
        }

        .main-card {
            background: white;
            padding: 28px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(0,0,0,.05);
        }

        .section {
            padding: 20px;
            margin-top: 20px;
            border-radius: 10px;
        }

        .matched {
            background: #dcfce7;
            border-left: 5px solid #16a34a;
        }

        .missing {
            background: #fee2e2;
            border-left: 5px solid #dc2626;
        }

        .improve {
            background: #fef3c7;
            border-left: 5px solid #d97706;
        }

        ul {
            padding-left: 22px;
            line-height: 2;
        }

        .back {
            display: inline-block;
            margin-top: 25px;
            background: #3156c9;
            color: white;
            padding: 12px 18px;
            border-radius: 7px;
            text-decoration: none;
        }

        .empty {
            color: #64748b;
            font-style: italic;
        }

        @media(max-width: 500px) {
            .main-card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>🎓 AI Skill Gap Analyzer</h2>
</header>

<div class="container">

    <div class="main-card">

        <h2>🎯 Skill Gap Analysis Result</h2>

        <h3>
            Selected Career:
            <c:out value="${careerName}"/>
        </h3>

        <div class="section matched">
            <h3>✅ Skills You Have</h3>

            <c:choose>
                <c:when test="${not empty matchedSkills}">
                    <ul>
                        <c:forEach var="skill" items="${matchedSkills}">
                            <li><c:out value="${skill}"/></li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="empty">No matching skills found yet.</p>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="section improve">
            <h3>⚠️ Skills to Improve</h3>

            <c:choose>
                <c:when test="${not empty improveSkills}">
                    <ul>
                        <c:forEach var="skill" items="${improveSkills}">
                            <li><c:out value="${skill}"/></li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="empty">No skills need improvement.</p>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="section missing">
            <h3>❌ Missing Skills</h3>

            <c:choose>
                <c:when test="${not empty missingSkills}">
                    <ul>
                        <c:forEach var="skill" items="${missingSkills}">
                            <li><c:out value="${skill}"/></li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="empty">No missing skills found.</p>
                </c:otherwise>
            </c:choose>
        </div>

        <a href="skill-gap.jsp" class="back">
            Analyze Another Career
        </a>

        <a href="dashboard.jsp" class="back">
            Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
