<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.anganwadi.model.Child" %>
<%!
    private String escapeHtml(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }

    private String statusClass(String status) {
        if (status == null) return "status-normal";
        if (status.contains("Severely")) return "status-alert";
        if (status.contains("Moderately") || status.contains("Thinness") || status.contains("Above Expected")) return "status-warn";
        return "status-normal";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Child Nutrition Assessment - Anganwadi Nutrition Tool</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="nav-container">
            <a href="index.html" class="brand">
                <span class="brand-badge">&#127793;</span>
                <span>Anganwadi Nutrition</span>
            </a>
            <button class="menu-toggle" onclick="toggleMenu()" aria-label="Toggle Menu">&#9776; Menu</button>
            <ul class="nav-links" id="navLinks">
                <li><a href="index.html">Home</a></li>
                <li><a href="DashboardServlet">Dashboard</a></li>
                <li><a href="child-details.html" class="active">Child Assessment</a></li>
                <li><a href="meal-planner.html">Meal Planner</a></li>
                <li><a href="HealthMealPlannerServlet">Health-Based Meal Planner</a></li>
                <li><a href="nutrition-awareness.html">Nutrition Guide</a></li>
                <li><a href="about.html">About Us</a></li>
            </ul>
        </div>
    </nav>

    <main class="container">
        <div class="section-header">
            <h2>&#128203; WHO Child Growth Screening &amp; Saved Records</h2>
            <p>Age- and sex-specific WHO child growth screening for children below 6 years.</p>
        </div>

        <div class="disclaimer-box">
            <strong>&#9888;&#65039; Screening &amp; Awareness Disclaimer:</strong>
            This tool uses WHO Child Growth Standards (Weight-for-Age and Height-for-Age for 0&ndash;5 years;
            WHO BMI-for-Age for 5&ndash;6 years) for <strong>nutrition awareness and preliminary screening only</strong>.
            Adult BMI categories are never used for young children. This is <strong>not a medical diagnosis</strong>;
            please consult an Anganwadi supervisor, ANM, or pediatrician for clinical evaluation.
        </div>

        <%
            String errorMessage = (String) request.getAttribute("errorMessage");
            String successMessage = (String) request.getAttribute("successMessage");
            String dbWarning = (String) request.getAttribute("dbWarning");
            Child submittedChild = (Child) request.getAttribute("submittedChild");
            List<Child> childList = (List<Child>) request.getAttribute("childList");
        %>

        <% if (errorMessage != null) { %>
            <div class="error-box" style="display: block;"><%= escapeHtml(errorMessage) %></div>
        <% } %>

        <% if (successMessage != null) { %>
            <div class="success-box"><strong>&#9989; <%= escapeHtml(successMessage) %></strong></div>
        <% } %>

        <% if (dbWarning != null) { %>
            <div class="info-banner"><strong>&#128204; Notice:</strong> <%= escapeHtml(dbWarning) %></div>
        <% } %>

        <% if (submittedChild != null) {
               String ageGroupParam = submittedChild.getMealAgeGroupCode();
               String genderParam = "Female".equalsIgnoreCase(submittedChild.getGender()) ? "Female" : "Male";
        %>
            <div class="card" style="margin-bottom: 28px; border: 2px solid #2e8b57;">
                <h3>&#128118; Growth Screening Result: <%= escapeHtml(submittedChild.getChildName()) %></h3>
                <div class="table-wrapper" style="margin-top: 12px; margin-bottom: 16px;">
                    <table>
                        <thead>
                            <tr>
                                <th>Age</th>
                                <th>Gender</th>
                                <th>Weight (WHO Median)</th>
                                <th>Height (WHO Median)</th>
                                <th>BMI Value</th>
                                <th>Weight-for-Age (WHO)</th>
                                <th>Height-for-Age (WHO)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td><%= submittedChild.getAge() %> yrs (<%= submittedChild.getAgeInMonths() %> mo)</td>
                                <td><%= escapeHtml(submittedChild.getGender()) %></td>
                                <td><strong><%= submittedChild.getWeight() %> kg</strong> (Ref: <%= submittedChild.getWhoMedianWeight() %> kg)</td>
                                <td><strong><%= submittedChild.getHeight() %> cm</strong> (Ref: <%= submittedChild.getWhoMedianHeight() %> cm)</td>
                                <td><%= submittedChild.getBmi() %> kg/m&sup2;</td>
                                <td><span class="status-badge <%= statusClass(submittedChild.getWeightForAgeStatus()) %>"><%= escapeHtml(submittedChild.getWeightForAgeStatus()) %></span></td>
                                <td><span class="status-badge <%= statusClass(submittedChild.getHeightForAgeStatus()) %>"><%= escapeHtml(submittedChild.getHeightForAgeStatus()) %></span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="info-banner" style="margin-bottom: 16px;">
                    <strong>&#128161; Screening Guidance:</strong> <%= escapeHtml(submittedChild.getOverallGuidance()) %>
                </div>

                <div class="btn-group" style="justify-content: flex-start;">
                    <a href="HealthMealPlannerServlet" class="btn btn-primary">Open Health-Based Meal Planner</a>
                    <a href="meal-planner.html?ageGroup=<%= ageGroupParam %>&amp;gender=<%= genderParam %>" class="btn btn-outline">Age Meal Planner</a>
                    <a href="child-details.html" class="btn btn-secondary">Assess Another Child</a>
                    <a href="DashboardServlet" class="btn btn-outline">Open Dashboard</a>
                </div>
            </div>
        <% } else { %>
            <div class="btn-group" style="margin-bottom: 24px;">
                <a href="child-details.html" class="btn btn-primary">+ New Child Assessment</a>
                <a href="DashboardServlet" class="btn btn-outline">Open Dashboard</a>
            </div>
        <% } %>

        <div class="section-header" style="margin-top: 10px;">
            <h2>&#128451; Stored Child Screening Records</h2>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Child's Name</th>
                        <th>Age (Yrs)</th>
                        <th>Gender</th>
                        <th>Weight (kg)</th>
                        <th>Height (cm)</th>
                        <th>Weight-for-Age (WHO)</th>
                        <th>Height-for-Age (WHO)</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (childList != null && !childList.isEmpty()) {
                           for (Child c : childList) { %>
                        <tr>
                            <td><%= c.getId() %></td>
                            <td><strong><%= escapeHtml(c.getChildName()) %></strong></td>
                            <td><%= c.getAge() %></td>
                            <td><%= escapeHtml(c.getGender()) %></td>
                            <td><%= c.getWeight() %></td>
                            <td><%= c.getHeight() %></td>
                            <td><span class="status-badge <%= statusClass(c.getWeightForAgeStatus()) %>"><%= escapeHtml(c.getWeightForAgeStatus()) %></span></td>
                            <td><span class="status-badge <%= statusClass(c.getHeightForAgeStatus()) %>"><%= escapeHtml(c.getHeightForAgeStatus()) %></span></td>
                        </tr>
                    <%     }
                       } else { %>
                        <tr>
                            <td colspan="8" style="text-align: center;">No records found in the database yet.</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <footer>
        <p><strong>Diet &amp; Nutrition Awareness Tool for Anganwadi Children</strong></p>
        <p>Community Engineering Project &bull; Screening &amp; Awareness Only (Below 6 Years)</p>
        <div class="footer-links">
            <a href="index.html">Home</a>
            <a href="DashboardServlet">Dashboard</a>
            <a href="child-details.html">Child Assessment</a>
            <a href="meal-planner.html">Meal Planner</a>
            <a href="nutrition-awareness.html">Nutrition Guide</a>
            <a href="about.html">About Us</a>
        </div>
    </footer>

    <script src="js/script.js"></script>
</body>
</html>
