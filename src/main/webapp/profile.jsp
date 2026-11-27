
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${empty sessionScope.studentId}">
    <c:redirect url="login.jsp"/>
</c:if>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile - AI Skill Gap Analyzer</title>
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
            background: linear-gradient(120deg, #172554, #3156c9);
            color: white;
            padding: 22px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        header a {
            color: white;
            text-decoration: none;
            background: #e85d75;
            padding: 10px 18px;
            border-radius: 8px;
        }

        .container {
            max-width: 700px;
            margin: 45px auto;
            padding: 25px;
        }

        .profile-card {
            background: white;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
        }

        h2 {
            margin-top: 0;
            color: #3156c9;
        }

        .detail {
            padding: 16px 0;
            border-bottom: 1px solid #e2e8f0;
            overflow-wrap: anywhere;
        }

        .detail strong {
            display: block;
            margin-bottom: 7px;
            color: #64748b;
        }

        .back {
            display: inline-block;
            margin-top: 25px;
            padding: 11px 18px;
            background: #3156c9;
            color: white;
            text-decoration: none;
            border-radius: 7px;
        }
    </style>
</head>

<body>

<header>
    <h2>🎓 AI Skill Gap Analyzer</h2>
    <a href="LogoutServlet">Logout</a>
</header>

<div class="container">
    <div class="profile-card">

        <h2>👤 My Profile</h2>

        <div class="detail">
            <strong>Student ID</strong>
            <c:out value="${sessionScope.studentId}"/>
        </div>

        <div class="detail">
            <strong>Student Name</strong>
            <c:out value="${sessionScope.studentName}"/>
        </div>

        <div class="detail">
            <strong>Email Address</strong>
            <c:out value="${sessionScope.studentEmail}"/>
        </div>

        <a href="dashboard.jsp" class="back">
            Back to Dashboard
        </a>

    </div>
</div>

</body>
</html>
