package LoginServer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import Method.DataConnect;

/**
 * Servlet implementation class RegisServer
 */
public class RegisServer extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisServer() {
        super();
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String regusername = request.getParameter("username");
        String reguserpass = request.getParameter("password");
        String regemail = request.getParameter("email");

        try {
            if (isEmailExists(regemail)) {
                response.sendRedirect("Register.jsp?errorMessage=" + "This email already exists");
            } else if (registerUser(regusername, reguserpass, regemail)) {
                response.sendRedirect("Login.jsp?successMessage=" + "Account registered successfully!");
            } else {
                response.sendRedirect("Register.jsp?errorMessage=" + "Registration failed");
            }
        } catch (SQLException | ClassNotFoundException e) {
            response.sendRedirect("Register.jsp?errorMessage=" + "An error occurred: " + e.getMessage());
        }
    }

    private boolean isEmailExists(String email) throws SQLException, ClassNotFoundException {
        Connection conn = null;
        PreparedStatement checkStmt = null;

        try {
            conn = DataConnect.getConnection();
            String checkEmailSQL = "SELECT COUNT(*) FROM users WHERE email = ?";
            checkStmt = conn.prepareStatement(checkEmailSQL);
            checkStmt.setString(1, email);

            try (ResultSet rs = checkStmt.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    return true;
                }
            }
            return false;
        } finally {
            if (checkStmt != null) checkStmt.close();
            if (conn != null) DataConnect.closeConnection(conn);
        }
    }

    private boolean registerUser(String username, String password, String email) throws SQLException, ClassNotFoundException {
        Connection conn = null;
        PreparedStatement userStmt = null;

        try {
            conn = DataConnect.getConnection();
            conn.setAutoCommit(false); // Begin transaction

            String insertUserSQL = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";
            userStmt = conn.prepareStatement(insertUserSQL, PreparedStatement.RETURN_GENERATED_KEYS);
            userStmt.setString(1, username);
            userStmt.setString(2, password);
            userStmt.setString(3, email);

            int affectedRows = userStmt.executeUpdate();
            if (affectedRows == 0) {
                throw new SQLException("Creating user failed, no rows affected.");
            }

            conn.commit(); // Commit transaction
            return true;

        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback(); // Rollback transaction on error
            }
            throw e;
        } finally {
            if (userStmt != null) userStmt.close();
            if (conn != null) DataConnect.closeConnection(conn);
        }
    }
}