package com.anganwadi.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.anganwadi.db.DBConnection;
import com.anganwadi.model.Child;

/**
 * Servlet to handle saving child details, computing WHO child growth screening indicators,
 * and displaying stored records.
 */
public class ChildServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Child> childList = fetchAllChildren(request);
        request.setAttribute("childList", childList);

        RequestDispatcher dispatcher = request.getRequestDispatcher("child-details.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String childName = request.getParameter("childName");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String weightStr = request.getParameter("weight");
        String heightStr = request.getParameter("height");

        if (isBlank(childName) || isBlank(ageStr) || isBlank(gender) || isBlank(weightStr) || isBlank(heightStr)) {
            request.setAttribute("errorMessage", "All fields are required. Please fill out the form completely.");
            request.setAttribute("childList", fetchAllChildren(request));
            request.getRequestDispatcher("child-details.jsp").forward(request, response);
            return;
        }

        double age;
        double weight;
        double height;

        try {
            age = Double.parseDouble(ageStr.trim());
            weight = Double.parseDouble(weightStr.trim());
            height = Double.parseDouble(heightStr.trim());
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Age, Weight, and Height must be valid numbers.");
            request.setAttribute("childList", fetchAllChildren(request));
            request.getRequestDispatcher("child-details.jsp").forward(request, response);
            return;
        }

        if (age <= 0 || age >= 6 || weight < 2 || weight > 35 || height < 45 || height > 130) {
            request.setAttribute("errorMessage", "Please enter realistic values for a child below 6 years.");
            request.setAttribute("childList", fetchAllChildren(request));
            request.getRequestDispatcher("child-details.jsp").forward(request, response);
            return;
        }

        Child child = new Child(childName.trim(), age, gender.trim(), weight, height);
        request.setAttribute("submittedChild", child);

        String insertSql = "INSERT INTO child_details (child_name, age, gender, weight, height) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection()) {
            ensureTableExists(conn);
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, child.getChildName());
                ps.setDouble(2, child.getAge());
                ps.setString(3, child.getGender());
                ps.setDouble(4, child.getWeight());
                ps.setDouble(5, child.getHeight());

                int rowsAffected = ps.executeUpdate();
                if (rowsAffected > 0) {
                    request.setAttribute("successMessage", "Child details saved and WHO growth screening completed!");
                }
            }

        } catch (ClassNotFoundException e) {
            request.setAttribute("dbWarning",
                    "JDBC Driver not found in WEB-INF/lib. Showing screening summary without database persistence.");
        } catch (SQLException e) {
            request.setAttribute("dbWarning",
                    "Database unavailable (" + e.getMessage() + "). Showing screening summary below.");
        }

        request.setAttribute("childList", fetchAllChildren(request));
        request.getRequestDispatcher("child-details.jsp").forward(request, response);
    }

    private static void ensureTableExists(Connection conn) throws SQLException {
        String createSql = DBConnection.isPostgres()
                ? "CREATE TABLE IF NOT EXISTS child_details ("
                    + "id SERIAL PRIMARY KEY, "
                    + "child_name VARCHAR(100) NOT NULL, "
                    + "age DOUBLE PRECISION NOT NULL, "
                    + "gender VARCHAR(20) NOT NULL, "
                    + "weight DOUBLE PRECISION NOT NULL, "
                    + "height DOUBLE PRECISION NOT NULL, "
                    + "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)"
                : "CREATE TABLE IF NOT EXISTS child_details ("
                    + "id INT AUTO_INCREMENT PRIMARY KEY, "
                    + "child_name VARCHAR(100) NOT NULL, "
                    + "age DOUBLE NOT NULL, "
                    + "gender VARCHAR(20) NOT NULL, "
                    + "weight DOUBLE NOT NULL, "
                    + "height DOUBLE NOT NULL, "
                    + "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)";
        try (PreparedStatement ps = conn.prepareStatement(createSql)) {
            ps.execute();
        }
    }

    public static List<Child> fetchAllChildren(HttpServletRequest request) {
        List<Child> list = new ArrayList<>();
        String selectSql = "SELECT id, child_name, age, gender, weight, height, created_at FROM child_details ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection()) {
            ensureTableExists(conn);
            try (PreparedStatement ps = conn.prepareStatement(selectSql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Child c = new Child();
                    c.setId(rs.getInt("id"));
                    c.setChildName(rs.getString("child_name"));
                    c.setAge(rs.getDouble("age"));
                    c.setGender(rs.getString("gender"));
                    c.setWeight(rs.getDouble("weight"));
                    c.setHeight(rs.getDouble("height"));
                    c.setCreatedAt(rs.getString("created_at"));
                    list.add(c);
                }
            }

        } catch (Exception e) {
            if (request.getAttribute("dbWarning") == null) {
                request.setAttribute("dbWarning",
                        "Database records could not be loaded. Verify DB_URL, DB_USER, and DB_PASSWORD.");
            }
        }
        return list;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
