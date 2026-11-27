
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html>
    <head>
        <title>Student Dashboard - AI Skill Gap Analyzer</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
            }

            body {
                background: #f1f5f9;
                color: #172554;
            }

            header {
                background: linear-gradient(120deg, #172554, #3156c9);
                color: white;
                padding: 22px 7%;
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 15px;
            }

            header h2 {
                font-size: 21px;
            }

            header a {
                color: white;
                text-decoration: none;
                background: #e85d75;
                padding: 10px 18px;
                border-radius: 8px;
            }

            .container {
                max-width: 1100px;
                margin: 40px auto;
                padding: 0 20px;
            }

            .welcome {
                margin-bottom: 30px;
            }

            .welcome h1 {
                font-size: 29px;
                margin-bottom: 10px;
            }

            .welcome p {
                color: #64748b;
            }

            .profile {
                background: white;
                padding: 25px;
                border-radius: 14px;
                box-shadow: 0 5px 20px rgba(0,0,0,0.05);
                margin-bottom: 25px;
            }

            .profile h3 {
                margin-bottom: 15px;
            }

            .profile p {
                margin: 10px 0;
                color: #475569;
            }

            .cards {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 20px;
            }

            .card {
                background: white;
                padding: 25px;
                border-radius: 14px;
                box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            }

            .card h3 {
                margin-bottom: 12px;
            }

            .card p {
                color: #64748b;
                line-height: 1.6;
                margin-bottom: 18px;
            }

            .card a {
                display: inline-block;
                background: #3156c9;
                color: white;
                padding: 10px 15px;
                text-decoration: none;
                border-radius: 7px;
            }

            @media(max-width: 500px) {
                .welcome h1 {
                    font-size: 23px;
                }
                header {
                    padding: 18px 5%;
                }
            }
        </style>
    </head>

    <body>

        <header>
            <h2>🎓 AI Skill Gap Analyzer</h2>
            <a href="LogoutServlet">Logout</a>
        </header>

        <div class="container">

            <div class="welcome">
                <h1>Welcome, <c:out value="${sessionScope.studentName}"/>!</h1>
                <p>Track your skills and work towards your career goals.</p>
            </div>

            <div class="profile">
                <h3>My Profile</h3>

                <p>
                    <strong>Student ID:</strong>
                    <c:out value="${sessionScope.studentId}"/>
                </p>

                <p>
                    <strong>Name:</strong>
                    ${sessionScope.studentName}
                </p>

                <p>
                    <strong>Email:</strong>
                    <c:out value="${sessionScope.studentEmail}"/>
                </p>
            </div>

            <div class="cards">

                <div class="card">
                    <h3>📚 Manage Skills</h3>
                    <p>Add, view, update and delete your skills.</p>
                    <a href="SkillServlet">Manage Skills</a>
                </div>

                <div class="card">
                    <h3>🎯 Skill Gap Analysis</h3>
                    <p>Compare your current skills with career requirements.</p>
                    <a href="skill-gap.jsp">Analyze Skills</a>
                </div>

                <div class="card">
                    <h3>👤 My Profile</h3>
                    <p>View your registered student information.</p>
                    <a href="profile.jsp">View Profile</a>
                </div>

            </div>

        </div>

    </body>
</html>
