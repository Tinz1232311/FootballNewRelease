<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chatbot</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            height: 100vh;
            background: linear-gradient(to bottom right, #e0eafc, #cfdef3);
        }

        /* Left Section */
        .sidebar {
            width: 25%;
            background: white;
            display: flex;
            flex-direction: column;
            align-items: left;
            border-right: 1px solid #ddd;
            padding: 20px 10px;
            overflow-y: auto;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
        }

        /* Logo Section */
        .sidebar .logo {
            display: flex;
            align-items: center;
            justify-content: start;
            margin-bottom: 15px;
        }
        
        .sidebar .logo img {
            width: 30px; 
            height: 30px;
            background: linear-gradient(to right, #00c6ff, #0052d1);
            border-radius: 50%;
            margin-right: 8px; 
        }
        
        .sidebar .logo .logo-text {
            font-size: 12px;
            color: #333333;
            font-family: Tahoma, serif;
        }

        .sidebar .questions {
            width: 100%;
        }

        .sidebar .questions h3 {
            margin: 0;
            padding: 10px 0;
            font-size: 18px;
            color: #555;
            border-bottom: 1px solid #ddd;
        }

        .sidebar .questions ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .sidebar .questions ul li {
            padding: 10px;
            cursor: pointer;
            border-bottom: 1px solid #f1f1f1;
            transition: background-color 0.3s ease;
        }

        .sidebar .questions ul li:hover {
            background-color: #f9f9f9;
        }

        /* Right Section */
        .main-content {
            width: 75%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            background: #f9f9f9;
        }

        .chat-display {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
        }

        .chat-message {
            margin-bottom: 10px;
            padding: 10px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .chat-message.bot {
            text-align: left;
            background-color: #e8f4fa;
        }

        .chat-message.user {
            text-align: right;
            background-color: #d1e7dd;
        }

        /* Chat Input Section */
        .chat-input {
            padding: 10px;
            background: white;
            box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1);
            display: flex;
            align-items: center;
        }

        .chat-input .input-container {
            flex: 1;
            display: flex;
            align-items: center;
            background: #fff;
            border: 1px solid #ccc;
            border-radius: 20px;
            padding: 5px 10px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .chat-input input {
            flex: 1;
            border: none;
            padding: 5px 10px;
            font-size: 14px;
            outline: none;
        }

        .chat-input button {
            margin-left: 10px;
            padding: 5px 15px;
            background: linear-gradient(to right, #00c6ff, #0052d1);;
            color: white;
            border: none;
            border-radius: 15px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .chat-input button:hover {
            background: linear-gradient(to right, #0052d1, #00c6ff);
        }
        
    </style>
</head>
<body>
    <!-- Left Section -->
    <div class="sidebar">
        <div class="logo">
            <img src="Assets/chat-icon.png" alt="Chatbot Logo">
            <span class="logo-text">FootballGPT</span>
        </div>
        
        <div class="questions">
            <h3>Previous Questions</h3>
            <ul>
                <!-- Previous questions list (optional) -->
            </ul>
        </div>
    </div>

    <!-- Right Section -->
    <div class="main-content">
        <!-- Chat Display Section -->
        <div class="chat-display" id="chat-display">
            <!-- Initial Bot Message -->
            <div class="chat-message bot">What problem can I help you today?</div>
            <%
                String answer = (String) request.getAttribute("answer");
                if (answer != null) {
            %>
                <div class="chat-message bot"><%= answer %></div>
            <%
                }
            %>
        </div>

        <!-- Chat Input Section -->
        <form action="ChatServer" method="POST">
            <div class="chat-input">
                <div class="input-container">
                    <input type="text" placeholder="Type your message here..." name="message" id="chat-input">
                    <button type="submit" name="action">Send</button>
                </div>
            </div>
        </form>
    </div>
</body>
</html>
