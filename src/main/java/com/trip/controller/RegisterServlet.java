package com.trip.controller;

import java.io.IOException;

import com.trip.dao.MemberDAO;
import com.trip.dto.MemberDTO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("/register.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String memberId = request.getParameter("memberId");
        String password = request.getParameter("password");
        String name = request.getParameter("name");

        if (memberId == null || memberId.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || name == null || name.trim().isEmpty()) {
            request.setAttribute("errorMsg", "아이디, 비밀번호, 이름을 모두 입력해 주세요.");
            RequestDispatcher rd = request.getRequestDispatcher("/register.jsp");
            rd.forward(request, response);
            return;
        }

        MemberDAO dao = new MemberDAO();
        if (dao.existsByMemberId(memberId.trim())) {
            request.setAttribute("errorMsg", "이미 사용 중인 아이디입니다.");
            RequestDispatcher rd = request.getRequestDispatcher("/register.jsp");
            rd.forward(request, response);
            return;
        }

        MemberDTO dto = new MemberDTO();
        dto.setMemberId(memberId.trim());
        dto.setPassword(password.trim());
        dto.setName(name.trim());

        boolean created = dao.register(dto);
        if (created) {
            response.sendRedirect(request.getContextPath() + "/login?registered=1");
        } else {
            request.setAttribute("errorMsg", "회원가입 처리 중 오류가 발생했습니다.");
            RequestDispatcher rd = request.getRequestDispatcher("/register.jsp");
            rd.forward(request, response);
        }
    }
}