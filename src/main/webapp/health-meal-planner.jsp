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

    private String categoryBadgeClass(String category) {
        if (category == null) return "status-warn";
        if (category.contains("Healthy")) return "status-normal";
        if (category.contains("Wasted")) return "status-alert";
        return "status-warn";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Health-Based Meal Planner - Anganwadi Nutrition Tool</title>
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
                <li><a href="child-details.html">Child Assessment</a></li>
                <li><a href="meal-planner.html">Meal Planner</a></li>
                <li><a href="HealthMealPlannerServlet" class="active">Health-Based Meal Planner</a></li>
                <li><a href="nutrition-awareness.html">Nutrition Guide</a></li>
                <li><a href="about.html">About Us</a></li>
            </ul>
        </div>
    </nav>

    <main class="container">
        <div class="section-header">
            <h2>&#129658; Health-Based Meal Planner</h2>
            <p>Select a registered child to view their WHO nutritional status and a tailored Indian meal plan.</p>
        </div>

        <%
            List<Child> childList = (List<Child>) request.getAttribute("childList");
            Child selectedChild = (Child) request.getAttribute("selectedChild");
            String dbWarning = (String) request.getAttribute("dbWarning");
        %>

        <% if (dbWarning != null) { %>
            <div class="info-banner"><strong>&#128204; Notice:</strong> <%= escapeHtml(dbWarning) %></div>
        <% } %>

        <!-- Select Stored Child from Existing Database -->
        <div class="form-card" style="max-width: 820px;">
            <% if (childList != null && !childList.isEmpty()) { %>
                <form action="HealthMealPlannerServlet" method="get">
                    <div class="form-row" style="align-items: end;">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label for="childId">Select Registered Child:</label>
                            <select id="childId" name="childId" onchange="this.form.submit()">
                                <% for (Child c : childList) {
                                       boolean isSelected = (selectedChild != null && selectedChild.getId() == c.getId());
                                %>
                                    <option value="<%= c.getId() %>" <%= isSelected ? "selected" : "" %>>
                                        <%= escapeHtml(c.getChildName()) %> (Age: <%= c.getAge() %> yrs, <%= escapeHtml(c.getGender()) %>)
                                    </option>
                                <% } %>
                            </select>
                        </div>
                        <div>
                            <button type="submit" class="btn btn-primary" style="width: 100%;">Check Health &amp; Meal Plan</button>
                        </div>
                    </div>
                </form>
            <% } else { %>
                <p style="margin-bottom: 14px;">
                    <strong>No child details found yet.</strong> Please enter the child's name, age, gender, height, and weight first so we can classify their nutritional status.
                </p>
                <a href="child-details.html" class="btn btn-primary">+ Enter Child Details</a>
            <% } %>
        </div>

        <% if (selectedChild != null) { %>
            <% if (!selectedChild.hasCompleteMeasurements()) { %>
                <div class="error-box" style="display: block;">
                    Incomplete child details (age, gender, height, or weight is missing). Please enter complete measurements in Child Assessment before nutritional classification.
                    <br><br>
                    <a href="child-details.html" class="btn btn-primary">Enter Complete Child Details</a>
                </div>
            <% } else {
                   String category = selectedChild.getNutritionalCategory();
                   boolean specialSupport = selectedChild.isSpecialSupportNeeded();
                   boolean severeRisk = selectedChild.isSeverelyUndernourished();
                   boolean isInfant = selectedChild.getAge() < 1.0;
            %>

                <!-- SECTION A: Child Health Status -->
                <div class="card" style="margin-bottom: 28px;">
                    <h3>Section A: Child Health Status</h3>
                    <div class="table-wrapper" style="margin-top: 12px; margin-bottom: 16px;">
                        <table>
                            <thead>
                                <tr>
                                    <th>Child's Name</th>
                                    <th>Age</th>
                                    <th>Gender</th>
                                    <th>Height</th>
                                    <th>Weight</th>
                                    <th>WHO Nutritional Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><strong><%= escapeHtml(selectedChild.getChildName()) %></strong></td>
                                    <td><%= selectedChild.getAge() %> yrs (<%= selectedChild.getAgeInMonths() %> mo)</td>
                                    <td><%= escapeHtml(selectedChild.getGender()) %></td>
                                    <td><%= selectedChild.getHeight() %> cm</td>
                                    <td><%= selectedChild.getWeight() %> kg</td>
                                    <td><span class="status-badge <%= categoryBadgeClass(category) %>"><%= escapeHtml(category) %></span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <div class="info-banner" style="margin-bottom: 12px;">
                        <strong>Simple Explanation:</strong> <%= escapeHtml(selectedChild.getNutritionalExplanation()) %>
                    </div>

                    <% if (severeRisk) { %>
                        <div class="medical-alert-box">
                            &#9888;&#65039; <strong>Medical Care Recommendation:</strong> This child is identified as severely undernourished (below WHO -3 SD). Please arrange an immediate assessment by an <strong>Anganwadi worker or qualified healthcare professional</strong> at the nearest Primary Health Centre (PHC). This meal planner is for nutrition awareness only and is not a substitute for medical care.
                        </div>
                    <% } %>

                    <p style="font-size: 0.88rem; color: #52606d;">
                        <em>Note: WHO Weight-for-Age and BMI-for-Age child growth standards are used for screening and awareness only, not medical diagnosis.</em>
                    </p>
                </div>

                <!-- SECTION B: Recommended Meal Plan -->
                <% if (specialSupport) { %>
                    <div class="card meal-plan-support">
                        <h3 style="color: #e65100;">Section B: Special Nutrition Support Meal Plan (Nutrient-Dense)</h3>
                        <p style="margin-bottom: 14px;">
                            Designed for children classified as <strong><%= escapeHtml(category) %></strong>. Focuses on small, frequent,
                            protein-rich, energy-rich, iron-rich, calcium-rich foods, healthy fats, and vitamins.
                        </p>

                        <div class="table-wrapper" style="margin-bottom: 14px;">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Meal Timing</th>
                                        <th>Nutrient-Dense Indian Foods</th>
                                        <th>Nutritional Focus</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td><strong>Breakfast (8:00 AM)</strong></td>
                                        <td><%= isInfant ? "Smooth Ragi porridge with milk &amp; mashed banana" : "Ragi porridge with milk + mashed banana" %></td>
                                        <td>Calcium, Iron &amp; Quick Energy</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Mid-Morning (10:30 AM)</strong></td>
                                        <td><%= isInfant ? "Mashed boiled egg yolk (if tolerated) or soft papaya puree" : "1 Boiled Egg (or moong sprouts) + Seasonal fruits (papaya/guava)" %></td>
                                        <td>High-Quality Protein &amp; Vitamins</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Lunch (1:00 PM)</strong></td>
                                        <td><%= isInfant ? "Soft Dal khichdi with 1 tsp ghee &amp; mashed spinach" : "Dal khichdi with ghee + Curd + Cooked green leafy vegetables" %></td>
                                        <td>Proteins, Healthy Fats &amp; Iron</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Afternoon Snack (3:30 PM)</strong></td>
                                        <td><%= isInfant ? "Boiled &amp; mashed sweet potato with a little milk" : "Boiled Sweet potato + Age-appropriate smooth Groundnut paste (allergy-safe)" %></td>
                                        <td>Energy-Dense Calories &amp; Healthy Fats</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Evening Snack (5:30 PM)</strong></td>
                                        <td><%= isInfant ? "Mashed banana or soft curd" : "Seasonal fruits + Curd or roasted chana-jaggery mix" %></td>
                                        <td>Calcium, Iron, Vitamins &amp; Minerals</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Dinner (7:30 PM)</strong></td>
                                        <td><%= isInfant ? "Smooth Vegetable khichdi with 1/2 tsp ghee" : "Soft Vegetable khichdi (rice, moong dal, carrot, peas) with 1 tsp ghee" %></td>
                                        <td>Balanced Protein, Energy &amp; Easy Digestion</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>

                        <p style="font-size: 0.9rem;">
                            <strong>Safety &amp; Feeding Note:</strong> Serve small, frequent meals. For children under 3 years, use smooth groundnut paste instead of whole nuts to avoid choking, and skip groundnut/egg if the child has a known allergy (replace with extra dal, paneer, or ragi).
                        </p>
                    </div>
                <% } else { %>
                    <div class="card meal-plan-healthy">
                        <h3>Section B: Healthy Child Balanced Meal Plan</h3>
                        <p style="margin-bottom: 14px;">
                            Designed for <strong><%= escapeHtml(selectedChild.getChildName()) %></strong> (<%= escapeHtml(category) %>).
                            Provides a balanced everyday Indian diet across all food groups.
                            <%= "Overweight".equals(category) ? "Keep portions moderate, limit fried/sugary snacks, and encourage active play." : "" %>
                        </p>

                        <div class="table-wrapper" style="margin-bottom: 14px;">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Meal Timing</th>
                                        <th>Balanced Indian Foods</th>
                                        <th>Key Nutrients</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td><strong>Breakfast (8:30 AM)</strong></td>
                                        <td><%= isInfant ? "Smooth Ragi porridge with milk" : "Idli and sambar (or Ragi porridge) + 1 glass Milk" %></td>
                                        <td>Carbohydrates, Protein &amp; Calcium</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Morning Snack (11:00 AM)</strong></td>
                                        <td><%= isInfant ? "Mashed seasonal fruits (apple/papaya/banana)" : "Fresh seasonal fruits (banana, guava, papaya, or orange)" %></td>
                                        <td>Vitamins, Minerals &amp; Natural Fiber</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Lunch (1:00 PM)</strong></td>
                                        <td><%= isInfant ? "Soft Rice and dal mash with cooked vegetables" : "Rice and dal + Seasonal vegetables + Curd + 1 Egg (where suitable)" %></td>
                                        <td>Proteins, Carbohydrates, Iron &amp; Calcium</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Evening Snack (4:30 PM)</strong></td>
                                        <td><%= isInfant ? "Soft curd or mashed fruit" : "Milk or curd with roasted makhana / soft poha" %></td>
                                        <td>Calcium &amp; Sustained Energy</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Dinner (7:30 PM)</strong></td>
                                        <td><%= isInfant ? "Soft vegetable &amp; dal khichdi" : "Vegetable khichdi or Rice and dal with cooked vegetables" %></td>
                                        <td>Balanced Evening Energy &amp; Vitamins</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>

                        <p style="font-size: 0.9rem;">
                            <strong>Healthy Habit Note:</strong> Ensure clean boiled or filtered drinking water throughout the day and wash hands with soap before meals.
                        </p>
                    </div>
                <% } %>

            <% } %>
        <% } %>
    </main>

    <footer>
        <p><strong>Diet &amp; Nutrition Awareness Tool for Anganwadi Children</strong></p>
        <p>Community Engineering Project &bull; Screening &amp; Awareness Only (Below 6 Years)</p>
        <div class="footer-links">
            <a href="index.html">Home</a>
            <a href="DashboardServlet">Dashboard</a>
            <a href="child-details.html">Child Assessment</a>
            <a href="meal-planner.html">Meal Planner</a>
            <a href="HealthMealPlannerServlet">Health-Based Meal Planner</a>
            <a href="nutrition-awareness.html">Nutrition Guide</a>
            <a href="about.html">About Us</a>
        </div>
    </footer>

    <script src="js/script.js"></script>
</body>
</html>
