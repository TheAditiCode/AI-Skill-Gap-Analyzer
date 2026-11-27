
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Login - SkillGap AI</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(120deg, #263b9b, #7454d6);
            padding: 20px;
        }

        .login-card {
            width: 100%;
            max-width: 420px;
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.2);
        }

        .logo {
            text-align: center;
            font-size: 35px;
            margin-bottom: 12px;
        }

        h2 {
            text-align: center;
            color: #303f9f;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #7b849b;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin: 18px 0 8px;
            font-weight: 600;
            color: #34405b;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #dce1ef;
            border-radius: 9px;
            outline: none;
            font-size: 15px;
        }

        input:focus {
            border-color: #6654d7;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 14px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(120deg, #3949ab, #7454d6);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            opacity: 0.9;
        }

        .bottom {
            text-align: center;
            margin-top: 22px;
            color: #737d94;
        }

        a {
            color: #5144b7;
            text-decoration: none;
            font-weight: bold;
        }

        .home {
            display: block;
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

    <div class="login-card">

        <div class="logo">🎓</div>

        <h2>Welcome Back!</h2>

        <p class="subtitle">
            Login to continue your career journey.
        </p>

        <form action="LoginServlet" method="post">

            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter your password" required>

            <button type="submit">Login →</button>

        </form>

        <p class="bottom">
            Don't have an account?
            <a href="register.jsp">Register</a>
        </p>

        <a class="home" href="index.jsp">← Back to Home</a>

    </div>

</body>
</html>
