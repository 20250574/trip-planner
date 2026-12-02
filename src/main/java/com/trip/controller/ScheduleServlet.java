package com.trip.controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import com.trip.dao.ScheduleDAO;
import com.trip.dto.MemberDTO;
import com.trip.dto.ScheduleDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/schedule")
public class ScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        MemberDTO loginUser = (session != null) ? (MemberDTO) session.getAttribute("loginUser") : null;

        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        ScheduleDAO dao = new ScheduleDAO();
        List<ScheduleDTO> scheduleList = dao.findByMemberId(loginUser.getMemberId());
        request.setAttribute("scheduleList", scheduleList);

        request.getRequestDispatcher("/schedule.jsp").forward(request, response);
    }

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

        String action = request.getParameter("action");
        ScheduleDAO dao = new ScheduleDAO();

        if ("delete".equals(action)) {
            String scheduleIdStr = request.getParameter("scheduleId");
            if (scheduleIdStr != null && !scheduleIdStr.trim().isEmpty()) {
                try {
                    int scheduleId = Integer.parseInt(scheduleIdStr.trim());
                    dao.delete(scheduleId, loginUser.getMemberId());
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
            response.sendRedirect(request.getContextPath() + "/schedule");
            return;
        }

        if ("update".equals(action)) {
            String scheduleIdStr = request.getParameter("scheduleId");
            String tripTitle = request.getParameter("tripTitle");
            String visitDateStr = request.getParameter("visitDate");
            String memo = request.getParameter("memo");

            if (scheduleIdStr != null && !scheduleIdStr.trim().isEmpty()
                    && tripTitle != null && !tripTitle.trim().isEmpty()
                    && visitDateStr != null && !visitDateStr.trim().isEmpty()) {
                try {
                    int scheduleId = Integer.parseInt(scheduleIdStr.trim());
                    Date visitDate = Date.valueOf(visitDateStr.trim());
                    String safeMemo = (memo != null) ? memo.trim() : "";
                    dao.updateSchedule(scheduleId, loginUser.getMemberId(), tripTitle.trim(), visitDate, safeMemo);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            response.sendRedirect(request.getContextPath() + "/schedule");
            return;
        }

        // 새 여행 일정 등록
        String tripTitle = request.getParameter("tripTitle");
        String visitDateStr = request.getParameter("visitDate");
        String memo = request.getParameter("memo");

        if (tripTitle != null && !tripTitle.trim().isEmpty()
                && visitDateStr != null && !visitDateStr.trim().isEmpty()) {
            try {
                Date visitDate = Date.valueOf(visitDateStr.trim());
                String safeMemo = (memo != null) ? memo.trim() : "";

                ScheduleDTO dto = new ScheduleDTO();
                dto.setMemberId(loginUser.getMemberId());
                dto.setTripTitle(tripTitle.trim());
                dto.setVisitDate(visitDate);
                dto.setMemo(safeMemo);

                dao.insert(dto);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect(request.getContextPath() + "/schedule");
    }
}