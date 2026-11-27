
package com.mycompany.aiskillgapanalyzerweb.controller;
import javax.servlet.annotation.WebServlet;
import com.mycompany.aiskillgapanalyzerweb.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/SkillGapServlet")
public class SkillGapServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");

        try {
            int careerId = Integer.parseInt(
                    request.getParameter("careerId"));

            String careerName = "";
            List<String> matchedSkills = new ArrayList<>();
            List<String> missingSkills = new ArrayList<>();
            List<String> improveSkills = new ArrayList<>();

            try (Connection con = DBConnection.getConnection()) {

                if (con == null) {
                    throw new Exception("Database connection failed.");
                }

                String careerSQL =
                    "SELECT career_name FROM careers WHERE career_id = ?";

                try (PreparedStatement ps = con.prepareStatement(careerSQL)) {
                    ps.setInt(1, careerId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            careerName = rs.getString("career_name");
                        } else {
                            response.sendError(404, "Career not found");
                            return;
                        }
                    }
                }

                String sql =
                    "SELECT s.skill_name, cs.required_level, ss.skill_level " +
                    "FROM career_skills cs " +
                    "JOIN skills s ON cs.skill_id = s.skill_id " +
                    "LEFT JOIN student_skills ss " +
                    "ON ss.skill_id = cs.skill_id " +
                    "AND ss.student_id = ? " +
                    "WHERE cs.career_id = ?";

                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, studentId);
                    ps.setInt(2, careerId);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            String skillName =
                                    rs.getString("skill_name");

                            String required =
                                    rs.getString("required_level");

                            String current =
                                    rs.getString("skill_level");

                            if (current == null) {
                                missingSkills.add(skillName
                                        + " (Required: " + required + ")");
                            } else if (levelValue(current)
                                    < levelValue(required)) {
                                improveSkills.add(skillName
                                        + " (Current: " + current
                                        + ", Required: " + required + ")");
                            } else {
                                matchedSkills.add(skillName
                                        + " (" + current + ")");
                            }
                        }
                    }
                }
            }

            request.setAttribute("careerName", careerName);
            request.setAttribute("matchedSkills", matchedSkills);
            request.setAttribute("missingSkills", missingSkills);
            request.setAttribute("improveSkills", improveSkills);

            request.getRequestDispatcher("skill-gap-result.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(400, "Please select a valid career.");
        } catch (Exception e) {
            throw new ServletException(
                    "Skill gap analysis failed.", e);
        }
    }

    private int levelValue(String level) {
        if (level == null) return 0;

        switch (level.trim().toLowerCase()) {
            case "beginner":
                return 1;
            case "intermediate":
                return 2;
            case "advanced":
                return 3;
            default:
                return 0;
        }
    }
}
