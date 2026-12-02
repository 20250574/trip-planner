package com.trip.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.trip.dto.ScheduleDTO;
import com.trip.util.DBConnection;

public class ScheduleDAO {

    public List<ScheduleDTO> findByMemberId(String memberId) {
        List<ScheduleDTO> list = new ArrayList<>();
        String sql = "SELECT schedule_id, member_id, content_id, trip_title, visit_date, memo, created_at "
                   + "FROM travel_schedule WHERE member_id = ? ORDER BY visit_date ASC, schedule_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, memberId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    ScheduleDTO dto = new ScheduleDTO();
                    dto.setScheduleId(rs.getInt("schedule_id"));
                    dto.setMemberId(rs.getString("member_id"));
                    dto.setContentId(rs.getString("content_id"));
                    dto.setTripTitle(rs.getString("trip_title"));
                    dto.setVisitDate(rs.getDate("visit_date"));
                    dto.setMemo(rs.getString("memo"));
                    dto.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean insert(ScheduleDTO dto) {
        String sql = "INSERT INTO travel_schedule (member_id, content_id, trip_title, visit_date, memo) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, dto.getMemberId());
            pstmt.setString(2, dto.getContentId());
            pstmt.setString(3, dto.getTripTitle());
            pstmt.setDate(4, dto.getVisitDate());
            pstmt.setString(5, dto.getMemo());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(int scheduleId, String memberId) {
        String sql = "DELETE FROM travel_schedule WHERE schedule_id = ? AND member_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, scheduleId);
            pstmt.setString(2, memberId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateSchedule(int scheduleId, String memberId, String tripTitle, Date visitDate, String memo) {
        String sql = "UPDATE travel_schedule SET trip_title = ?, visit_date = ?, memo = ? "
                   + "WHERE schedule_id = ? AND member_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, tripTitle);
            pstmt.setDate(2, visitDate);
            pstmt.setString(3, memo);
            pstmt.setInt(4, scheduleId);
            pstmt.setString(5, memberId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}