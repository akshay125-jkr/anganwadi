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
    <title>Dashboard - Anganwadi Nutrition Tool</title>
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
                <li><a href="DashboardServlet" class="active">Dashboard</a></li>
                <li><a href="child-details.html">Child Assessment</a></li>
                <li><a href="meal-planner.html">Meal Planner</a></li>
                <li><a href="HealthMealPlannerServlet">Health-Based Meal Planner</a></li>
                <li><a href="nutrition-awareness.html">Nutrition Guide</a></li>
                <li><a href="about.html">About Us</a></li>
            </ul>
        </div>
    </nav>

    <main class="container">
        <div class="section-header">
            <h2>&#128202; Anganwadi Nutrition Dashboard</h2>
            <p>Live summary calculated strictly from stored child assessment records.</p>
        </div>

        <%
            Integer totalObj = (Integer) request.getAttribute("totalChildren");
            Integer normalObj = (Integer) request.getAttribute("normalCount");
            Integer attentionObj = (Integer) request.getAttribute("attentionCount");
            Integer maleObj = (Integer) request.getAttribute("maleCount");
            Integer femaleObj = (Integer) request.getAttribute("femaleCount");
            List<Child> childList = (List<Child>) request.getAttribute("childList");
            String dbWarning = (String) request.getAttribute("dbWarning");

            int totalChildren = totalObj != null ? totalObj : 0;
            int normalCount = normalObj != null ? normalObj : 0;
            int attentionCount = attentionObj != null ? attentionObj : 0;
            int maleCount = maleObj != null ? maleObj : 0;
            int femaleCount = femaleObj != null ? femaleObj : 0;
        %>

        <% if (dbWarning != null) { %>
            <div class="info-banner"><strong>&#128204; Database Notice:</strong> <%= escapeHtml(dbWarning) %></div>
        <% } %>

        <!-- Real Data Summary Cards -->
        <div class="grid-4">
            <div class="card stat-card">
                <h3>Total Children Assessed</h3>
                <div class="stat-number"><%= totalChildren %></div>
                <p>Records currently stored</p>
            </div>

            <div class="card stat-card">
                <h3>Healthy WHO Range</h3>
                <div class="stat-number"><%= normalCount %></div>
                <p>Within expected Weight &amp; Height</p>
            </div>

            <div class="card stat-card orange-top">
                <h3>Needs Nutrition Attention</h3>
                <div class="stat-number"><%= attentionCount %></div>
                <p>Below -2 SD or outside range</p>
            </div>

            <div class="card stat-card orange-top">
                <h3>Boys / Girls Assessed</h3>
                <div class="stat-number"><%= maleCount %> / <%= femaleCount %></div>
                <p>Male / Female records</p>
            </div>
        </div>

        <!-- Quick Navigation & Meal Suggestions -->
        <div class="grid-2">
            <div class="card">
                <h3>&#127858; Quick Meal Suggestions (Below 6 Years)</h3>
                <p style="margin-bottom: 10px;">
                    <strong>Breakfast:</strong> Ragi porridge, Idli &amp; sambar, or Vegetable upma with milk.<br>
                    <strong>Lunch:</strong> Dal and rice with green leafy vegetables (palak/methi) and curd.<br>
                    <strong>Snacks:</strong> Seasonal fruits (banana, guava, papaya) or roasted chana-jaggery laddu.<br>
                    <strong>Dinner:</strong> Soft vegetable khichdi with 1 tsp ghee.
                </p>
                <div class="card-action">
                    <a href="meal-planner.html" class="btn btn-primary">Open Full Meal Planner</a>
                </div>
            </div>

            <div class="card">
                <h3>&#9889; Quick Navigation</h3>
                <p style="margin-bottom: 14px;">
                    Jump directly to child growth screening, nutrient awareness cards, or practical feeding tips.
                </p>
                <div class="btn-group" style="justify-content: flex-start;">
                    <a href="child-details.html" class="btn btn-primary">+ New Child Assessment</a>
                    <a href="ChildServlet" class="btn btn-outline">View All Records</a>
                    <a href="nutrition-awareness.html" class="btn btn-secondary">Nutrition &amp; Tips</a>
                </div>
            </div>
        </div>

        <!-- Recent Assessments Table -->
        <div class="section-header" style="margin-top: 8px;">
            <h2>&#128203; Recent Child Assessments</h2>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Age (Yrs)</th>
                        <th>Gender</th>
                        <th>Weight / Height</th>
                        <th>Weight-for-Age (WHO)</th>
                        <th>Height-for-Age (WHO)</th>
                        <th>Meal Plan</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (childList != null && !childList.isEmpty()) {
                           for (Child c : childList) {
                               String gParam = "Female".equalsIgnoreCase(c.getGender()) ? "Female" : "Male";
                    %>
                        <tr>
                            <td><strong><%= escapeHtml(c.getChildName()) %></strong></td>
                            <td><%= c.getAge() %></td>
                            <td><%= escapeHtml(c.getGender()) %></td>
                            <td><%= c.getWeight() %> kg / <%= c.getHeight() %> cm</td>
                            <td><span class="status-badge <%= statusClass(c.getWeightForAgeStatus()) %>"><%= escapeHtml(c.getWeightForAgeStatus()) %></span></td>
                            <td><span class="status-badge <%= statusClass(c.getHeightForAgeStatus()) %>"><%= escapeHtml(c.getHeightForAgeStatus()) %></span></td>
                            <td><a href="HealthMealPlannerServlet?childId=<%= c.getId() %>" class="btn btn-outline" style="padding: 5px 12px; font-size: 0.82rem;">Health Meal Plan</a></td>
                        </tr>
                    <%     }
                       } else { %>
                        <tr>
                            <td colspan="7" style="text-align: center;">No assessments recorded yet. Add a child to see live dashboard data.</td>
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
