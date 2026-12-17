package com.anganwadi.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.anganwadi.model.Child;

/**
 * Servlet for the Health-Based Meal Planner feature.
 * Reads stored children from the existing database and selects a child's
 * WHO nutritional status and tailored Indian meal plan.
 */
public class HealthMealPlannerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Child> childList = ChildServlet.fetchAllChildren(request);
        String childIdParam = request.getParameter("childId");

        Child selectedChild = null;
        if (childList != null && !childList.isEmpty()) {
            if (childIdParam != null && !childIdParam.trim().isEmpty()) {
                try {
                    int targetId = Integer.parseInt(childIdParam.trim());
                    for (Child c : childList) {
                        if (c.getId() == targetId) {
                            selectedChild = c;
                            break;
                        }
                    }
                } catch (NumberFormatException ignored) {
                    // Fall back to latest child record
                }
            }
            if (selectedChild == null) {
                selectedChild = childList.get(0);
            }
        }

        request.setAttribute("childList", childList);
        request.setAttribute("selectedChild", selectedChild);

        RequestDispatcher dispatcher = request.getRequestDispatcher("health-meal-planner.jsp");
        dispatcher.forward(request, response);
    }
}
