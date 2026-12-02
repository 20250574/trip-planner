package com.trip.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.trip.dto.MemberDTO;
import com.trip.util.DBConnection;

public class MemberDAO {

    public MemberDTO login(String memberId, String password) {
        String sql = "SELECT member_id, password, name, email, created_at "
                   + "FROM member WHERE member_id = ? AND password = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, memberId);
            pstmt.setString(2, password);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    MemberDTO dto = new MemberDTO();
                    dto.setMemberId(rs.getString("member_id"));
                    dto.setPassword(rs.getString("password"));
                    dto.setName(rs.getString("name"));
                    dto.setEmail(rs.getString("email"));
                    dto.setCreatedAt(rs.getTimestamp("created_at"));
                    return dto;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean existsByMemberId(String memberId) {
        String sql = "SELECT COUNT(*) FROM member WHERE member_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, memberId);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean register(MemberDTO dto) {
        String sql = "INSERT INTO member (member_id, password, name) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, dto.getMemberId());
            pstmt.setString(2, dto.getPassword());
            pstmt.setString(3, dto.getName());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean updateProfile(String memberId, String newName, String newPassword) {
        boolean changePw = (newPassword != null && !newPassword.trim().isEmpty());
        String sql = changePw
                ? "UPDATE member SET name = ?, password = ? WHERE member_id = ?"
                : "UPDATE member SET name = ? WHERE member_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, newName);
            if (changePw) {
                pstmt.setString(2, newPassword.trim());
                pstmt.setString(3, memberId);
            } else {
                pstmt.setString(2, memberId);
            }

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}