<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <style>
        * {
            padding: 0;
            margin: 0;
            box-sizing: border-box;
            font-family: 'Lucida Sans', 'Lucida Sans Regular', 'Lucida Grande', 'Lucida Sans Unicode', Geneva, Verdana, sans-serif;
        }

        .page {
            width: 100%;
            height: 100vh;
            background-color: rgba(0, 0, 0, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .background-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.4);
            z-index: 0;
        }

        .login-frame {
            width: 20%;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.7);
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            display: flex;
            flex-direction: column;
            gap: 15px;
            align-items: center;
            z-index: 1;
        }

        img {
            width: 60px;
            height: auto;
            margin-bottom: 2px;
        }

        .login-frame h2 {
            color: black;
            margin-bottom: 2px;
        }

        .input-group {
            width: 100%;
            display: flex;
            flex-direction: column;
        }

        .input-group label {
            margin-bottom: 2px;
            color: #333;
            font-size: 14px;
        }

        .input-group input {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            width: 100%;
        }

        .button-group {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            width: 100%;
            gap: 10px;
            margin-top: 10px;
        }

        .login-button,
        .register-button {
            width: calc(50% - 5px);
            padding: 10px;
            background: linear-gradient(to right, #4facfe, #00f2fe);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .login-button:hover,
        .register-button:hover {
            background: linear-gradient(to right, #00c6ff, #0072ff);
            transform: scale(1.05);
        }

        .google-button {
            width: 100%;
            padding: 10px;
            background-color: #333;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .google-button:hover {
            background-color: #555;
            transform: scale(1.05);
        }

        .google-logo {
            width: 20px;
            height: auto;
        }

        .background-clip {
            position: absolute;
            right: 0;
            bottom: 0;
            z-index: -1;
        }

        @media (min-aspect-ratio: 16/9) {
            .background-clip {
                width: 100%;
                height: auto;
            }
        }

        @media (max-aspect-ratio: 16/9) {
            .background-clip {
                width: auto;
                height: 100%;
            }
        }
        
        .error-dialog {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            padding: 30px;
            background-color: rgba(255, 255, 255, 0.95);
            color: black;
            border-radius: 10px;
            z-index: 1000;
            width: 350px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
        }

        .error-dialog h3 {
            font-size: 24px;
            font-weight: bold;
            background: linear-gradient(90deg, #FF0000, #B22222, #FF3366);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }

        .error-dialog .error-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(90deg, #FF0000, #B22222, #FF3366);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 10px auto;
        }

        .error-dialog .error-icon span {
            font-size: 36px;
            color: white;
            font-weight: bold;
        }

        .error-dialog .close-btn {
            position: absolute;
            top: 10px;
            right: 10px;
            font-size: 18px;
            color: white;
            cursor: pointer;
            width: 30px;
            height: 30px;
            text-align: center;
            background: linear-gradient(90deg, #FF0000, #B22222, #FF3366);
            border-radius: 20%;
            line-height: 30px;
            font-weight: bold;
            transition: transform 0.2s ease;
        }

        .error-dialog .close-btn:hover {
            transform: scale(1.1);
        }

        .forgot-password-link {
            color: #007bff;
            text-decoration: underline;
            font-weight: bold;
            margin-top: 15px;
            display: inline-block;
        }

        .forgot-password-link:hover {
            color: #0056b3;
        }

        .success-dialog {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            padding: 30px;
            background-color: rgba(255, 255, 255, 0.95);
            color: black;
            border-radius: 10px;
            z-index: 1000;
            width: 350px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
        }

        .success-dialog h3 {
            font-size: 24px;
            font-weight: bold;
            background: linear-gradient(to right, #4facfe, #00f2fe);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }

        .success-dialog .success-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(to right, #4facfe, #00f2fe);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 10px auto;
        }

        .success-dialog .success-icon span {
            font-size: 36px;
            color: white;
            font-weight: bold;
        }

        .success-dialog .close-btn {
            position: absolute;
            top: 10px;
            right: 10px;
            font-size: 18px;
            color: white;
            cursor: pointer;
            width: 30px;
            height: 30px;
            text-align: center;
            background: linear-gradient(to right, #4facfe, #00f2fe);
            border-radius: 20%;
            line-height: 30px;
            font-weight: bold;
            transition: transform 0.2s ease;
        }

        .success-dialog .close-btn:hover {
            transform: scale(1.1);
        }
       
    </style>
</head>
<body>
    <div class="page">
        <form action="LoginServer" method="post" class="login-frame">
            <h2>Login</h2>
            <img src="Assets/logoweb.png" alt="Logo">
            <div class="input-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="Enter your email">
            </div>
            <div class="input-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" placeholder="Enter your username">
            </div>
            <div class="input-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter your password">
            </div>
            <div class="button-group">
                <input type="submit" value="Login" name="action" class="login-button">
                <input type="submit" value="Register" name="action" class="register-button">
                <button type="submit" name="action" value="Google" class="google-button">
                    <img src="Assets/google-logo.png" alt="Google Logo" class="google-logo">Google
                </button>
            </div>
        </form>
        <video autoplay loop muted playsinline class="background-clip">
            <source src="Assets/background-clip.mp4" type="video/mp4">
        </video>
        <div class="background-overlay"></div>
    </div>

    <div id="errorDialog" class="error-dialog">
        <span class="close-btn" onclick="closeErrorDialog()">X</span>
        <h3>Login Error</h3>
        <div class="error-icon">
            <span>✖</span>
        </div>
        <p id="errorMessage">Invalid username or password</p>
        <a href="FGPass.jsp" class="forgot-password-link">Forgot Password?</a>
    </div>

    <div id="successDialog" class="success-dialog">
        <span class="close-btn" onclick="closeSuccessDialog()">X</span>
        <h3>Login Information</h3>
        <div class="success-icon">
            <span>✔</span>
        </div>
        <p id="successMessage">Login successfully!</p>
    </div>

    <script>
        const errorMessage = '<%= request.getParameter("errorMessage") != null ? request.getParameter("errorMessage") : "" %>';
        const successMessage = '<%= request.getParameter("successMessage") != null ? request.getParameter("successMessage") : "" %>';
        if (errorMessage) {
            document.getElementById('errorMessage').textContent = errorMessage;
            document.getElementById('errorDialog').style.display = 'block';
        }

        function closeErrorDialog() {
            document.getElementById('errorDialog').style.display = 'none';
        }

        if (successMessage) {
            document.getElementById('successMessage').textContent = successMessage;
            document.getElementById('successDialog').style.display = 'block';
        }

        function closeSuccessDialog() {
            document.getElementById('successDialog').style.display = 'none';
        }
    </script>
</body>
</html>
