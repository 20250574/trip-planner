package com.trip.controller;

import java.io.IOException;

import com.trip.dao.MemberDAO;
import com.trip.dto.MemberDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        MemberDTO loginUser = (session != null) ? (MemberDTO) session.getAttribute("loginUser") : null;

        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String newName = request.getParameter("name");
        String newPassword = request.getParameter("password");
        String profileImage = request.getParameter("profileImage");
        String removeImage = request.getParameter("removeImage");

        if (newName == null || newName.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/schedule?profile=empty");
            return;
        }

        MemberDAO dao = new MemberDAO();
        boolean updated = dao.updateProfile(loginUser.getMemberId(), newName.trim(), newPassword);

        if (updated) {
            loginUser.setName(newName.trim());
            if (newPassword != null && !newPassword.trim().isEmpty()) {
                loginUser.setPassword(newPassword.trim());
            }
            session.setAttribute("loginUser", loginUser);

            if ("1".equals(removeImage)) {
                session.removeAttribute("profileImage");
            } else if (profileImage != null && profileImage.startsWith("data:image/")) {
                session.setAttribute("profileImage", profileImage);
            }

            response.sendRedirect(request.getContextPath() + "/schedule?profile=ok");
        } else {
            response.sendRedirect(request.getContextPath() + "/schedule?profile=fail");
        }
    }
}