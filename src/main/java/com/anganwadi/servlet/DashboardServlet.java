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
 * Servlet to compute real nutrition screening summary statistics from stored child records.
 */
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Child> childList = ChildServlet.fetchAllChildren(request);

        int totalChildren = childList.size();
        int normalCount = 0;
        int attentionCount = 0;
        int maleCount = 0;
        int femaleCount = 0;

        for (Child c : childList) {
            if (c.needsNutritionalAttention()) {
                attentionCount++;
            } else {
                normalCount++;
            }
            if ("Female".equalsIgnoreCase(c.getGender())) {
                femaleCount++;
            } else {
                maleCount++;
            }
        }

        request.setAttribute("totalChildren", totalChildren);
        request.setAttribute("normalCount", normalCount);
        request.setAttribute("attentionCount", attentionCount);
        request.setAttribute("maleCount", maleCount);
        request.setAttribute("femaleCount", femaleCount);
        request.setAttribute("childList", childList);

        RequestDispatcher dispatcher = request.getRequestDispatcher("dashboard.jsp");
        dispatcher.forward(request, response);
    }
}
