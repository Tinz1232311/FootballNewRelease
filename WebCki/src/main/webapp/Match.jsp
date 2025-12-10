<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page import="java.util.List" %>
<%@ page import="Controller.Match" %>
<%@ page import="Controller.Team" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Manage Matches</title>
    <style>
        /* Các style của trang */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom right, #e0eafc, #cfdef3);
            color: #333;
        }

        /* Header Section với nền trắng */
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

        /* Section: Add/Edit Matches */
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

        /* Style cho các ô nhập */
        .crud-section form input[type="text"], 
        .crud-section form input[type="number"], 
        .crud-section form input[type="date"], 
        .crud-section form select {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
            margin-bottom: 10px;
            width: 80%;
            box-sizing: border-box;
        }

        .crud-section form label {
            font-size: 16px;
            margin-bottom: 5px;
            text-align: left;
            width: 80%;
        }

        /* Button Style */
        .crud-section form button {
            padding: 8px 20px; 
            background-color: #00c6ff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px; 
            font-weight: bold;
        }

        .crud-section form button:hover {
            background-color: #0052d1;
        }

        /* Danh sách Matches */
        .match-list {
            background-color: #FFF;
            padding: 20px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .match-list table {
            width: 100%;
            border-collapse: collapse;
            margin: 10px 0;
        }

        .match-list th,
        .match-list td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        .match-list th {
            background: linear-gradient(to right, #00c6ff, #5facff);
            color: white;
        }

        .match-list tr:hover {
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
        
		.add-button {
		    width: 150px;
		    height: 36px;
		}

        .action-button:hover {
            background: linear-gradient(to right, #0052d1, #00c6ff);
        }

        /* Error Message */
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
        
        .signout-button
        {
        	margin-left: 10px;
        }
        
    </style>
</head>
<body>
    <!-- Header Section -->
    <div class="header">
        <div class="logo-container">
            <div class="logo-image">
                <img src="Assets/logoweb.png" alt="Logo">
            </div>
            <div class="logo-text">Admin - Match Management</div>
        </div>
        <div class="nav-buttons">
       		<a href="AdminServer" class="nav-button">Back</a>
       		<a href="Login.jsp" class="nav-button signout-button">Sign Out</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <div class="crud-section">
            <h2>Manage Matches</h2>

            <!-- Form để thêm Match mới -->
            <form action="MatchServer" method="POST">
                <input type="hidden" name="seasonID" value="<%= request.getParameter("seasonID") %>" />
                
                <label for="matchDate">Match Date</label>
                <input type="date" id="matchDate" name="matchDate" required>
                
                <label for="homeTeamID">Home Team</label>
                <select name="homeTeamID" id="homeTeamID" required>
                    <% 
                        List<Team> teams = (List<Team>) request.getAttribute("teams");
                        for (Team team : teams) { 
                    %>
                        <option value="<%= team.getTeamID() %>">
                            <%= team.getTeamName() %>
                        </option>
                    <% } %>
                </select>
                
                <label for="awayTeamID">Away Team</label>
                <select name="awayTeamID" id="awayTeamID" required>
                    <% 
                        for (Team team : teams) { 
                    %>
                        <option value="<%= team.getTeamID() %>">
                            <%= team.getTeamName() %>
                        </option>
                    <% } %>
                </select>

                <label for="homeScore">Home Score</label>
                <input type="number" id="homeScore" name="homeScore" placeholder="Enter Home Team Score" required>
                
                <label for="awayScore">Away Score</label>
                <input type="number" id="awayScore" name="awayScore" placeholder="Enter Away Team Score" required>
                
                <button type="submit" name="action" value="add" class="action-button add-button">Add Match</button>
            </form>
        </div>

        <!-- Danh sách Matches -->
        <div class="match-list">
            <h2>All Matches</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Home Team</th>
                        <th>Away Team</th>
                        <th>Match Date</th>
                        <th>Home Score</th>
                        <th>Away Score</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
			    <% 
			        List<Match> matches = (List<Match>) request.getAttribute("matches");
			        SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");
			        for (Match match : matches) { 
			    %>
			        <tr>
			            <td><%= match.getMatchID() %></td>
			            <td><%= match.getHomeTeamID() %></td>
			            <td><%= match.getAwayTeamID() %></td>
			            <td>
			                <%= dateFormat.format(match.getMatchDate()) %>
			            </td>
			            <td><%= match.getHomeScore() %></td>
			            <td><%= match.getAwayScore() %></td>
			            <td>
			                <!-- Các nút hành động -->
			                <form action="MatchServer" method="GET" style="display:inline;">
			                    <input type="hidden" name="action" value="edit">
			                    <input type="hidden" name="seasonID" value="<%= match.getSeasonID() %>">
			                    <input type="hidden" name="matchID" value="<%= match.getMatchID() %>">
			                    <button type="submit" class="action-button">Edit</button>
			                </form>
			                <form action="MatchServer" method="POST" style="display:inline;">
			                    <input type="hidden" name="action" value="delete">
			                    <input type="hidden" name="seasonID" value="<%= match.getSeasonID() %>">
			                    <input type="hidden" name="matchID" value="<%= match.getMatchID() %>">
			                    <button type="submit" class="action-button">Delete</button>
			                </form>
			                <form action="MatchDetailServer" method="GET" style="display:inline;">
			                    <input type="hidden" name="seasonID" value="<%= match.getSeasonID() %>">
			                    <input type="hidden" name="matchID" value="<%= match.getMatchID() %>">
			                    <button type="submit" class="action-button">View</button>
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
        <h3>Match Error</h3>
        <div class="error-icon">
            <span>✖</span>
        </div>
        <p id="errorMessage"><%= request.getParameter("errorMessage") %></p>
    </div>

    <div id="successDialog" class="success-dialog">
        <span class="close-btn" onclick="closeSuccessDialog()">X</span>
        <h3>Match Information</h3>
        <div class="success-icon">
            <span>✔</span>
        </div>
        <p id="successMessage"><%= request.getParameter("successMessage") %></p>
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
