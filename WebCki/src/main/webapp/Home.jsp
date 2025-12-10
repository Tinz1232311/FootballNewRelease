<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<!DOCTYPE html>
<%@ page import="java.util.List" %>
<%@ page import="Controller.Season" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Manage Seasons</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom right, #e0eafc, #cfdef3);
            color: #333;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #ffffff;
            border-bottom: 1px solid #ccc;
            padding: 20px 20px;
        }

        .logo-container {
            display: flex;
            align-items: center;
        }

        .logo-image img {
            width: 40px;
            height: 40px;
            margin-right: 10px;
        }

        .logo-text {
            font-size: 20px;
            font-weight: bold;
            background: linear-gradient(to right, #00c6ff, #0052d1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .nav-buttons a {
            background: linear-gradient(to right, #00c6ff, #0052d1); /* Gradient */
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none; /* Loại bỏ đường kẻ chân dưới */
        }

        .nav-buttons a:hover {
            background: linear-gradient(to right, #0052d1, #00c6ff); /* Gradient hover */
        }

        .container {
            padding: 20px;
        }

        .crud-section {
            background-color: #FFF;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            text-align: center;
        }

        .crud-section form {
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .crud-section form input[type="text"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
            margin-bottom: 10px;
            width: 80%;
        }

        .crud-section form button {
            padding: 10px 20px; 
            background: linear-gradient(to right, #00c6ff, #0052d1);
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px; 
            font-weight: bold;
        }

        .crud-section form button:hover {
            background: linear-gradient(to right, #0052d1, #00c6ff);
        }

        .season-list {
            background-color: #FFF;
            padding: 20px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .season-list table {
            width: 100%;
            border-collapse: collapse;
            margin: 10px 0;
        }

        .season-list th,
        .season-list td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        .season-list th {
            background: linear-gradient(to right, #00c6ff, #5facff);
            color: white;
        }

        .season-list tr:hover {
            background-color: #f2f2f2;
        }

        .action-button {
		    display: inline-flex; 
		    align-items: center; 
		    justify-content: center; 
		    height: 25px; 
		    background: linear-gradient(to right, #00c6ff, #0052d1);
		    color: white;
		    border: none;
		    border-radius: 4px;
		    cursor: pointer;
		    font-size: 14px;
		    font-weight: bold;
		    margin: 0 8px; 
		    width: 100px; 
		    box-sizing: border-box; 
		}

		.action-button:hover {
		    background: linear-gradient(to right, #0052d1, #00c6ff);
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
        
        .chatbot-button {
		    position: fixed;
		    bottom: 20px; 
		    right: 20px; 
		    width: 60px;  
		    height: 60px; 
		    z-index: 1000; 
		}
		
		.chatbot-button form {
		    width: 100%;
		    height: 100%;
		}
		
		.chatbot-button button {
		    all: unset; 
		    width: 100%;
		    height: 100%;
		    border-radius: 50%; 
		    background: linear-gradient(to right, #00c6ff, #0052d1); 
		    display: flex; 
		    align-items: center; 
		    justify-content: center; 
		    cursor: pointer; 
		    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); 
		    transition: transform 0.2s ease, box-shadow 0.2s ease; 
		    overflow: hidden; 
		}
		
		.chatbot-button button:hover {
		    transform: scale(1.1); /* Hiệu ứng phóng to */
		    box-shadow: 0 6px 16px rgba(0, 0, 0, 0.3); /* Tăng bóng khi hover */
		}
		
		.chatbot-button img {
		    width: 40px; /* Kích thước chiều rộng của ảnh */
		    height: 40px; /* Kích thước chiều cao của ảnh */
		    border-radius: 50%; /* Đảm bảo ảnh tròn nếu cần */
		}
		
		.chatbot-popup {
	        display: none; /* Hidden by default */
	        position: fixed;
	        top: 50%;
	        left: 50%;
	        transform: translate(-50%, -50%);
	        background-color: rgba(255, 255, 255, 0.95);
	        width: 80%;
	        max-width: 600px;
	        border-radius: 8px;
	        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
	        z-index: 1001;
	    }

	    .chatbot-popup-content {
	        padding: 20px;
	        position: relative;
	    }
	
	    .chatbot-popup .close-btn {
		    position: absolute;
		    top: 3px; /* Đẩy lên một chút */
		    right: 3px; /* Đẩy ra ngoài một chút */
		    font-size: 12px;
		    color: white;
		    cursor: pointer;
		    width: 17px; 
		    height: 17px;
		    text-align: center;
		    background: linear-gradient(to right, #00c6ff, #0052d1);
		    border-radius: 5px; 
		    line-height: 17px; 
		    font-weight: bold;
		    transition: transform 0.2s ease;
		}
		
		.chatbot-popup .close-btn:hover {
		    background: linear-gradient(to right, #0052d1, #00c6ff);
		}
        
    </style>
</head>
<body>
    <div class="header">
        <div class="logo-container">
            <div class="logo-image">
                <img src="Assets/logoweb.png" alt="Logo">
            </div>
            <div class="logo-text">Admin - Season Management</div>
        </div>
        <div class="nav-buttons">
        	<a href="Login.jsp" class="nav-button">Sign Out</a>
        </div>
    </div>

    <div class="container">
        <div class="crud-section">
            <h2>Manage Seasons</h2>
            <form action="AdminServer" method="POST">
                <input type="text" name="detail" placeholder="Enter Season Detail" required>
                <button type="submit" name="action" value="add">Add Season</button>
            </form>
        </div>

        <div class="season-list">
            <h2>All Seasons</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Detail</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<Season> seasons = (List<Season>) request.getAttribute("seasons");
                        for (Season season : seasons) {
                    %>
                        <tr>
                            <td><%= season.getSeasonID() %></td>
                            <td><%= season.getDetail() %></td>
                            <td>
                                <form action="AdminServer" method="GET" style="display:inline;">
                                    <input type="hidden" name="action" value="edit">
                                    <input type="hidden" name="id" value="<%= season.getSeasonID() %>">
                                    <button type="submit" class="action-button">Edit</button>
                                </form>

                                <form action="AdminServer" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= season.getSeasonID() %>">
                                    <button type="submit" class="action-button">Delete</button>
                                </form>

                                <form action="MatchServer" method="GET" style="display:inline;">
                                    <input type="hidden" name="action" value="viewMatch">
                                    <input type="hidden" name="seasonID" value="<%= season.getSeasonID() %>">
                                    <button type="submit" class="action-button">Matches</button>
                                </form>

                                <form action="TeamServer" method="GET" style="display:inline;">
                                    <input type="hidden" name="action" value="viewTeam">
                                    <input type="hidden" name="seasonID" value="<%= season.getSeasonID() %>">
                                    <button type="submit" class="action-button">Teams</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
    
    <div id="errorDialog" class="error-dialog">
        <span class="close-btn" onclick="closeErrorDialog()">X</span>
        <h3>Season Error</h3>
        <div class="error-icon">
            <span>✖</span>
        </div>
        <p id="errorMessage"><%= request.getParameter("errorMessage") %></p>
    </div>

    <div id="successDialog" class="success-dialog">
        <span class="close-btn" onclick="closeSuccessDialog()">X</span>
        <h3>Season Information</h3>
        <div class="success-icon">
            <span>✔</span>
        </div>
        <p id="successMessage"><%= request.getParameter("successMessage") %></p>
    </div>
    
    <div class="chatbot-button">
	    <button type="button" onclick="openChatbot()">
	        <img src="Assets/chat-icon.png" alt="Chatbot Icon">
	    </button>
	</div>
	
	<div id="chatbotPopup" class="chatbot-popup">
	    <div class="chatbot-popup-content">
	        <span class="close-btn" onclick="closeChatbot()">X</span>
	        <iframe src="Chatbot.jsp" width="100%" height="400px" frameborder="0"></iframe>
	    </div>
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
        
        function openChatbot() {
            document.getElementById('chatbotPopup').style.display = 'block';
        }

        function closeChatbot() {
            document.getElementById('chatbotPopup').style.display = 'none';
        }
        
    </script>
      
</body>
</html>
