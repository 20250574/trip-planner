<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.List, java.util.ArrayList, java.util.Collections, java.time.LocalDate, java.time.temporal.ChronoUnit, com.trip.dto.MemberDTO, com.trip.dto.ScheduleDTO" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>내 여행 - trip-planner</title>
    <style>
        body {
            margin: 0;
            padding: 24px 16px;
            background: #f5f7fb;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans KR", sans-serif;
            color: #1f2937;
        }
        .wrap {
            max-width: 680px;
            margin: 0 auto;
        }
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }
        .brand {
            font-size: 22px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }
        .profile-wrap {
            position: relative;
        }
        .user-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #1f2937;
            background: #ffffff;
            padding: 6px 13px 6px 8px;
            border-radius: 999px;
            border: 1px solid #e5e7eb;
            cursor: pointer;
            box-shadow: 0 1px 4px rgba(15, 23, 42, 0.04);
        }
        .user-badge:hover {
            background: #f9fafb;
        }
        .avatar-circle {
            width: 26px;
            height: 26px;
            border-radius: 50%;
            background: #5b8def;
            color: #ffffff;
            font-size: 12px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            flex-shrink: 0;
        }
        .avatar-circle img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .profile-dropdown {
            display: none;
            position: absolute;
            right: 0;
            top: calc(100% + 8px);
            width: 244px;
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            box-shadow: 0 12px 28px rgba(15, 23, 42, 0.12);
            z-index: 100;
            overflow: hidden;
        }
        .profile-dropdown.open {
            display: block;
        }
        .dd-header {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 16px;
        }
        .dd-avatar {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            background: #5b8def;
            color: #ffffff;
            font-size: 16px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            flex-shrink: 0;
        }
        .dd-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .dd-name {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
        }
        .dd-id {
            font-size: 12px;
            color: #6b7280;
            margin-top: 2px;
        }
        .dd-divider {
            height: 1px;
            background: #f3f4f6;
            margin: 0;
        }
        .dd-item {
            width: 100%;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 16px;
            border: none;
            background: #ffffff;
            color: #374151;
            font-size: 14px;
            font-weight: 500;
            text-align: left;
            text-decoration: none;
            cursor: pointer;
            box-sizing: border-box;
        }
        .dd-item:hover {
            background: #f3f6fc;
        }
        .dd-item.logout {
            color: #dc2626;
        }
        .dd-item.logout:hover {
            background: #fef2f2;
        }
        .modal-backdrop {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.45);
            align-items: center;
            justify-content: center;
            padding: 16px;
            z-index: 200;
        }
        .modal-backdrop.open {
            display: flex;
        }
        .modal-card {
            width: 100%;
            max-width: 440px;
            background: #ffffff;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 16px 36px rgba(15, 23, 42, 0.18);
            box-sizing: border-box;
            max-height: 90vh;
            overflow-y: auto;
        }
        .modal-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }
        .modal-title {
            font-size: 18px;
            font-weight: 700;
            margin: 0;
        }
        .modal-close {
            border: none;
            background: none;
            font-size: 20px;
            color: #6b7280;
            cursor: pointer;
        }
        .avatar-edit-row {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 16px;
            padding: 12px;
            background: #f9fafb;
            border-radius: 14px;
            border: 1px solid #e5e7eb;
        }
        .modal-preview {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: #5b8def;
            color: #ffffff;
            font-size: 22px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            flex-shrink: 0;
        }
        .modal-preview img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .photo-btn-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .mini-btn {
            padding: 7px 12px;
            border-radius: 10px;
            border: 1px solid #d1d5db;
            background: #ffffff;
            color: #374151;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .mini-btn.primary-outline {
            border-color: #93c5fd;
            color: #2563eb;
            background: #eff6ff;
        }
        .modal-actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
            margin-top: 16px;
        }
        .secondary-btn {
            padding: 11px;
            border: 1px solid #d1d5db;
            border-radius: 12px;
            background: #ffffff;
            color: #374151;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .notice {
            font-size: 13px;
            padding: 11px 14px;
            border-radius: 12px;
            margin-bottom: 14px;
        }
        .notice-ok {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
        }
        .notice-err {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
        .card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 18px;
            padding: 18px 20px;
            margin-bottom: 14px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
        }
        .section-title {
            font-size: 17px;
            font-weight: 700;
            margin: 0 0 14px 0;
        }
        .field {
            margin-bottom: 12px;
        }
        .label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 5px;
        }
        .input {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 12px;
            font-size: 14px;
            box-sizing: border-box;
            background: #fff;
        }
        .textarea {
            width: 100%;
            min-height: 86px;
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 12px;
            font-size: 14px;
            font-family: inherit;
            box-sizing: border-box;
            background: #fff;
            resize: vertical;
        }
        .row-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
        .chip-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .chip-btn {
            border: 1px solid #d1d5db;
            background: #fff;
            color: #374151;
            border-radius: 999px;
            padding: 6px 14px;
            font-size: 13px;
            cursor: pointer;
        }
        .chip-btn.active {
            border-color: #5b8def;
            background: #eef4ff;
            color: #2b6cb0;
            font-weight: 700;
        }
        .primary-btn {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 12px;
            background: #5b8def;
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
        }
        .primary-btn:hover {
            background: #487be0;
        }
        .trip-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
        }
        .trip-main-trigger {
            flex: 1;
            cursor: pointer;
            min-width: 0;
        }
        .trip-title-row {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 4px;
            flex-wrap: wrap;
        }
        .trip-name {
            font-size: 16px;
            font-weight: 700;
        }
        .trip-main-trigger:hover .trip-name {
            color: #2563eb;
        }
        .dday-badge {
            font-size: 12px;
            font-weight: 700;
            color: #3b73e8;
            background: #eaf1ff;
            padding: 2px 8px;
            border-radius: 999px;
        }
        .detail-pill {
            font-size: 11px;
            font-weight: 600;
            color: #6b7280;
            background: #f3f4f6;
            padding: 2px 8px;
            border-radius: 999px;
        }
        .trip-meta {
            font-size: 13px;
            color: #6b7280;
        }
        .trip-memo {
            font-size: 13px;
            color: #374151;
            margin-top: 6px;
        }
        .card-actions {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-shrink: 0;
        }
        .edit-btn {
            border: 1px solid #dbeafe;
            background: #eff6ff;
            color: #2563eb;
            border-radius: 10px;
            padding: 6px 12px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .edit-btn:hover {
            background: #dbeafe;
        }
        .del-btn {
            border: 1px solid #fecaca;
            background: #fff5f5;
            color: #dc2626;
            border-radius: 10px;
            padding: 6px 12px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .del-btn:hover {
            background: #fee2e2;
        }
        .day-detail-panel {
            display: none;
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid #eef0f4;
        }
        .day-detail-panel.open {
            display: block;
        }
        .day-tabs-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 14px;
        }
        .day-tab-btn {
            border: 1px solid #d1d5db;
            background: #f9fafb;
            color: #374151;
            border-radius: 11px;
            padding: 7px 14px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }
        .day-tab-btn.active {
            background: #5b8def;
            border-color: #5b8def;
            color: #ffffff;
        }
        .day-box {
            background: #f8faff;
            border: 1px solid #e2e8f5;
            border-radius: 14px;
            padding: 14px;
        }
        .weather-banner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            background: #ffffff;
            border: 1px solid #dbeafe;
            border-radius: 12px;
            padding: 10px 12px;
            margin-bottom: 12px;
            font-size: 13px;
        }
        .weather-place {
            font-weight: 700;
            color: #1e3a8a;
        }
        .weather-info {
            color: #374151;
            font-weight: 600;
        }
        .weather-muted {
            color: #6b7280;
            font-weight: 400;
        }
        .day-date-heading {
            font-size: 13px;
            font-weight: 700;
            color: #2563eb;
            margin-bottom: 8px;
        }
        .day-save-row {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
        }
        .day-saved-msg {
            font-size: 12px;
            color: #047857;
            font-weight: 600;
        }
        .day-save-btn {
            border: none;
            background: #5b8def;
            color: #ffffff;
            border-radius: 10px;
            padding: 8px 14px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
        }
        .day-save-btn:hover {
            background: #487be0;
        }
        .empty-box {
            text-align: center;
            color: #6b7280;
            padding: 24px 12px;
            font-size: 14px;
        }
    </style>
</head>
<body>
<%
    MemberDTO loginUser = (MemberDTO) session.getAttribute("loginUser");
    String userName = (loginUser != null && loginUser.getName() != null) ? loginUser.getName() : "회원";
    String userId = (loginUser != null && loginUser.getMemberId() != null) ? loginUser.getMemberId() : "guest";
    String avatarChar = userName.isEmpty() ? "회" : userName.substring(0, 1);
    String profileImage = (String) session.getAttribute("profileImage");
    boolean hasProfileImage = (profileImage != null && profileImage.startsWith("data:image/"));

    List<ScheduleDTO> scheduleList = Collections.emptyList();
    Object rawList = request.getAttribute("scheduleList");
    if (rawList instanceof List<?>) {
        List<ScheduleDTO> tempList = new ArrayList<>();
        for (Object obj : (List<?>) rawList) {
            if (obj instanceof ScheduleDTO) {
                tempList.add((ScheduleDTO) obj);
            }
        }
        scheduleList = tempList;
    }
    LocalDate today = LocalDate.now();
    String profileStatus = request.getParameter("profile");
%>
<div class="wrap">
    <div class="top-bar">
        <div class="brand">trip planner</div>

        <div class="profile-wrap" id="profileWrap">
            <button type="button" class="user-badge" id="profileToggleBtn">
                <span class="avatar-circle" id="topAvatar">
                    <% if (hasProfileImage) { %>
                        <img src="<%= profileImage %>" alt="프로필 사진">
                    <% } else { %>
                        <%= avatarChar %>
                    <% } %>
                </span>
                <span><%= userName %>님</span>
            </button>

            <div class="profile-dropdown" id="profileDropdown">
                <div class="dd-header">
                    <div class="dd-avatar" id="ddAvatar">
                        <% if (hasProfileImage) { %>
                            <img src="<%= profileImage %>" alt="프로필 사진">
                        <% } else { %>
                            <%= avatarChar %>
                        <% } %>
                    </div>
                    <div>
                        <div class="dd-name"><%= userName %></div>
                        <div class="dd-id">@<%= userId %></div>
                    </div>
                </div>
                <div class="dd-divider"></div>
                <button type="button" class="dd-item" id="openProfileModalBtn">
                    <span>✏️</span>
                    <span>프로필 수정</span>
                </button>
                <div class="dd-divider"></div>
                <a class="dd-item logout" href="<%= request.getContextPath() %>/logout">
                    <span>🚪</span>
                    <span>로그아웃</span>
                </a>
            </div>
        </div>
    </div>

    <% if ("ok".equals(profileStatus)) { %>
        <div class="notice notice-ok">프로필 정보가 수정되었어요!</div>
    <% } else if ("empty".equals(profileStatus)) { %>
        <div class="notice notice-err">이름을 입력해 주세요.</div>
    <% } else if ("fail".equals(profileStatus)) { %>
        <div class="notice notice-err">프로필 수정 중 오류가 발생했어요.</div>
    <% } %>

    <div class="card">
        <h2 class="section-title">새 여행 만들기</h2>
        <form id="tripForm" action="<%= request.getContextPath() %>/schedule" method="post">
            <div class="field">
                <label class="label" for="destInput">어디로 떠나시나요?</label>
                <input id="destInput" class="input" type="text" placeholder="예: 포천, 강릉, 제주">
            </div>

            <div class="row-2">
                <div class="field">
                    <label class="label" for="visitDateInput">출발일</label>
                    <input id="visitDateInput" class="input" type="date" name="visitDate" required>
                </div>
                <div class="field">
                    <label class="label" for="endDateInput">종료일</label>
                    <input id="endDateInput" class="input" type="date" required>
                </div>
            </div>

            <div class="field">
                <label class="label">누구와 함께하나요?</label>
                <div class="chip-group" id="companionGroup">
                    <button type="button" class="chip-btn active" data-val="혼자">혼자</button>
                    <button type="button" class="chip-btn" data-val="연인">연인</button>
                    <button type="button" class="chip-btn" data-val="친구">친구</button>
                    <button type="button" class="chip-btn" data-val="가족">가족</button>
                    <button type="button" class="chip-btn" data-val="기타">기타</button>
                </div>
            </div>

            <div class="field">
                <label class="label" for="tripTitleInput">여행 이름</label>
                <input id="tripTitleInput" class="input" type="text" name="tripTitle" placeholder="예: 겨울 글램핑 여행" required>
            </div>

            <div class="field">
                <label class="label" for="memoDetailInput">메모</label>
                <input id="memoDetailInput" class="input" type="text" placeholder="숙소, 이동 수단, 준비물 등 메모를 적어 보세요">
                <input id="memoHidden" type="hidden" name="memo">
            </div>

            <button type="submit" class="primary-btn">여행 만들기</button>
        </form>
    </div>

    <h2 class="section-title">내 여행</h2>

    <%
        if (scheduleList.isEmpty()) {
    %>
        <div class="card empty-box">아직 등록된 여행이 없어요. 위에서 새 여행을 만들어 보세요!</div>
    <%
        } else {
            for (ScheduleDTO item : scheduleList) {
                String ddayText = "";
                if (item.getVisitDate() != null) {
                    long diff = ChronoUnit.DAYS.between(today, item.getVisitDate().toLocalDate());
                    if (diff > 0) {
                        ddayText = "D-" + diff;
                    } else if (diff == 0) {
                        ddayText = "D-Day";
                    } else {
                        ddayText = "D+" + Math.abs(diff);
                    }
                }

                String startStr = (item.getVisitDate() != null) ? item.getVisitDate().toString() : "";
                String endStr = startStr;
                String periodText = "일정 미정";
                long totalDays = 1;
                String rawMemo = (item.getMemo() != null) ? item.getMemo() : "";

                if (item.getVisitDate() != null) {
                    int idx = rawMemo.indexOf("기간: ");
                    if (idx != -1) {
                        String after = rawMemo.substring(idx + 4);
                        int sepIdx = after.indexOf(" · ");
                        String rangePart = (sepIdx != -1) ? after.substring(0, sepIdx) : after;
                        int tildeIdx = rangePart.indexOf(" ~ ");
                        if (tildeIdx != -1) {
                            endStr = rangePart.substring(tildeIdx + 3).trim();
                        }
                    }
                    if (endStr != null && !endStr.isEmpty()) {
                        try {
                            LocalDate startD = item.getVisitDate().toLocalDate();
                            LocalDate endD = LocalDate.parse(endStr);
                            long nights = ChronoUnit.DAYS.between(startD, endD);
                            if (nights >= 0) {
                                totalDays = nights + 1;
                                periodText = startD + " ~ " + endD + " (" + nights + "박 " + totalDays + "일)";
                            } else {
                                periodText = startD + " ~ " + endStr;
                            }
                        } catch (Exception ex) {
                            periodText = item.getVisitDate() + " ~ " + endStr;
                        }
                    } else {
                        periodText = "출발일: " + item.getVisitDate();
                    }
                }

                String safeTitle = (item.getTripTitle() != null) ? item.getTripTitle().replace("\"", "&quot;") : "";
                String safeMemoAttr = rawMemo.replace("\"", "&quot;");
    %>
        <div class="card" data-schedule-id="<%= item.getScheduleId() %>">
            <div class="trip-item">
                <div class="trip-main-trigger js-toggle-detail"
                     data-id="<%= item.getScheduleId() %>"
                     data-start="<%= startStr %>"
                     data-days="<%= totalDays %>"
                     data-title="<%= safeTitle %>"
                     data-memo="<%= safeMemoAttr %>">
                    <div class="trip-title-row">
                        <span class="trip-name"><%= item.getTripTitle() %></span>
                        <% if (!ddayText.isEmpty()) { %>
                            <span class="dday-badge"><%= ddayText %></span>
                        <% } %>
                        <span class="detail-pill"><%= totalDays %>일차 탭 보기</span>
                    </div>
                    <div class="trip-meta"><%= periodText %></div>
                    <% if (!rawMemo.trim().isEmpty()) { %>
                        <div class="trip-memo"><%= rawMemo %></div>
                    <% } %>
                </div>

                <div class="card-actions">
                    <button type="button" class="edit-btn js-edit-trip"
                            data-id="<%= item.getScheduleId() %>"
                            data-title="<%= safeTitle %>"
                            data-start="<%= startStr %>"
                            data-end="<%= endStr %>"
                            data-memo="<%= safeMemoAttr %>">수정</button>

                    <form action="<%= request.getContextPath() %>/schedule" method="post" style="margin: 0;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="scheduleId" value="<%= item.getScheduleId() %>">
                        <button type="submit" class="del-btn">삭제</button>
                    </form>
                </div>
            </div>

            <div class="day-detail-panel" id="detailPanel-<%= item.getScheduleId() %>">
                <div class="day-tabs-bar" id="dayTabs-<%= item.getScheduleId() %>"></div>
                <div class="day-box">
                    <div class="weather-banner" id="weatherBanner-<%= item.getScheduleId() %>">
                        <span class="weather-place">현지 날씨</span>
                        <span class="weather-info weather-muted">탭을 열면 날씨를 불러옵니다.</span>
                    </div>
                    <div class="day-date-heading" id="dayHeading-<%= item.getScheduleId() %>"></div>
                    <textarea class="textarea" id="dayNoteInput-<%= item.getScheduleId() %>" placeholder="이 날의 방문 장소, 맛집, 동선 메모를 적어 보세요"></textarea>
                    <div class="day-save-row">
                        <span class="day-saved-msg" id="daySavedMsg-<%= item.getScheduleId() %>"></span>
                        <button type="button" class="day-save-btn js-save-day" data-id="<%= item.getScheduleId() %>">일차 메모 저장</button>
                    </div>
                </div>
            </div>
        </div>
    <%
            }
        }
    %>
</div>

<div class="modal-backdrop" id="editTripModal">
    <div class="modal-card">
        <div class="modal-head">
            <h3 class="modal-title">여행 일정 수정</h3>
            <button type="button" class="modal-close" id="closeEditTripModalBtn">&times;</button>
        </div>

        <form id="editTripForm" action="<%= request.getContextPath() %>/schedule" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="scheduleId" id="editScheduleId">

            <div class="field">
                <label class="label" for="editDestInput">어디로 떠나시나요?</label>
                <input id="editDestInput" class="input" type="text" placeholder="예: 포천, 강릉, 제주">
            </div>

            <div class="row-2">
                <div class="field">
                    <label class="label" for="editStartInput">출발일</label>
                    <input id="editStartInput" class="input" type="date" name="visitDate" required>
                </div>
                <div class="field">
                    <label class="label" for="editEndInput">종료일</label>
                    <input id="editEndInput" class="input" type="date" required>
                </div>
            </div>

            <div class="field">
                <label class="label">누구와 함께하나요?</label>
                <div class="chip-group" id="editCompanionGroup">
                    <button type="button" class="chip-btn active" data-val="혼자">혼자</button>
                    <button type="button" class="chip-btn" data-val="연인">연인</button>
                    <button type="button" class="chip-btn" data-val="친구">친구</button>
                    <button type="button" class="chip-btn" data-val="가족">가족</button>
                    <button type="button" class="chip-btn" data-val="기타">기타</button>
                </div>
            </div>

            <div class="field">
                <label class="label" for="editTitleInput">여행 이름</label>
                <input id="editTitleInput" class="input" type="text" name="tripTitle" required>
            </div>

            <div class="field">
                <label class="label" for="editMemoDetailInput">메모</label>
                <input id="editMemoDetailInput" class="input" type="text" placeholder="숙소, 이동 수단, 준비물 등 메모를 적어 보세요">
                <input id="editMemoHidden" type="hidden" name="memo">
            </div>

            <div class="modal-actions">
                <button type="button" class="secondary-btn" id="cancelEditTripModalBtn">취소</button>
                <button type="submit" class="primary-btn" style="padding: 11px;">수정 저장</button>
            </div>
        </form>
    </div>
</div>

<div class="modal-backdrop" id="profileModal">
    <div class="modal-card">
        <div class="modal-head">
            <h3 class="modal-title">프로필 수정</h3>
            <button type="button" class="modal-close" id="closeProfileModalBtn">&times;</button>
        </div>

        <form action="<%= request.getContextPath() %>/profile" method="post">
            <div class="avatar-edit-row">
                <div class="modal-preview" id="modalAvatarPreview">
                    <% if (hasProfileImage) { %>
                        <img src="<%= profileImage %>" alt="미리보기">
                    <% } else { %>
                        <%= avatarChar %>
                    <% } %>
                </div>
                <div>
                    <div class="label" style="margin-bottom: 6px;">프로필 사진</div>
                    <div class="photo-btn-group">
                        <button type="button" class="mini-btn primary-outline" id="choosePhotoBtn">사진 선택</button>
                        <button type="button" class="mini-btn" id="resetPhotoBtn">기본 문자</button>
                    </div>
                    <input type="file" id="photoFileInput" accept="image/*" style="display: none;">
                    <input type="hidden" name="profileImage" id="profileImageInput" value="<%= hasProfileImage ? profileImage : "" %>">
                    <input type="hidden" name="removeImage" id="removeImageInput" value="0">
                </div>
            </div>

            <div class="field">
                <label class="label">아이디</label>
                <input class="input" type="text" value="<%= userId %>" disabled style="background:#f3f4f6; color:#6b7280;">
            </div>

            <div class="field">
                <label class="label" for="profileNameInput">이름</label>
                <input id="profileNameInput" class="input" type="text" name="name" value="<%= userName %>" required>
            </div>

            <div class="field">
                <label class="label" for="profilePwInput">새 비밀번호 (변경할 때만 입력)</label>
                <input id="profilePwInput" class="input" type="password" name="password" placeholder="변경하지 않으려면 비워 두세요">
            </div>

            <div class="modal-actions">
                <button type="button" class="secondary-btn" id="cancelProfileModalBtn">취소</button>
                <button type="submit" class="primary-btn" style="padding: 11px;">저장하기</button>
            </div>
        </form>
    </div>
</div>

<script>
    (function () {
        var profileWrap = document.getElementById("profileWrap");
        var toggleBtn = document.getElementById("profileToggleBtn");
        var dropdown = document.getElementById("profileDropdown");

        toggleBtn.addEventListener("click", function (e) {
            e.stopPropagation();
            dropdown.classList.toggle("open");
        });

        document.addEventListener("click", function (e) {
            if (!profileWrap.contains(e.target)) {
                dropdown.classList.remove("open");
            }
        });

        var profileModal = document.getElementById("profileModal");
        var openProfileModalBtn = document.getElementById("openProfileModalBtn");
        var closeProfileModalBtn = document.getElementById("closeProfileModalBtn");
        var cancelProfileModalBtn = document.getElementById("cancelProfileModalBtn");

        var choosePhotoBtn = document.getElementById("choosePhotoBtn");
        var resetPhotoBtn = document.getElementById("resetPhotoBtn");
        var photoFileInput = document.getElementById("photoFileInput");
        var profileImageInput = document.getElementById("profileImageInput");
        var removeImageInput = document.getElementById("removeImageInput");
        var modalAvatarPreview = document.getElementById("modalAvatarPreview");
        var fallbackChar = "<%= avatarChar %>";

        function renderPreview(dataUrl) {
            if (dataUrl) {
                modalAvatarPreview.innerHTML = '<img src="' + dataUrl + '" alt="미리보기">';
            } else {
                modalAvatarPreview.textContent = fallbackChar;
            }
        }

        openProfileModalBtn.addEventListener("click", function () {
            dropdown.classList.remove("open");
            profileModal.classList.add("open");
        });

        function closeProfileModal() {
            profileModal.classList.remove("open");
        }

        closeProfileModalBtn.addEventListener("click", closeProfileModal);
        cancelProfileModalBtn.addEventListener("click", closeProfileModal);
        profileModal.addEventListener("click", function (e) {
            if (e.target === profileModal) closeProfileModal();
        });

        choosePhotoBtn.addEventListener("click", function () {
            photoFileInput.click();
        });

        resetPhotoBtn.addEventListener("click", function () {
            photoFileInput.value = "";
            profileImageInput.value = "";
            removeImageInput.value = "1";
            renderPreview("");
        });

        photoFileInput.addEventListener("change", function () {
            var file = this.files && this.files[0];
            if (!file) return;

            var reader = new FileReader();
            reader.onload = function (ev) {
                var img = new Image();
                img.onload = function () {
                    var canvas = document.createElement("canvas");
                    var size = 160;
                    canvas.width = size;
                    canvas.height = size;
                    var ctx = canvas.getContext("2d");

                    var minSide = Math.min(img.width, img.height);
                    var sx = (img.width - minSide) / 2;
                    var sy = (img.height - minSide) / 2;
                    ctx.drawImage(img, sx, sy, minSide, minSide, 0, 0, size, size);

                    var resized = canvas.toDataURL("image/jpeg", 0.82);
                    profileImageInput.value = resized;
                    removeImageInput.value = "0";
                    renderPreview(resized);
                };
                img.src = ev.target.result;
            };
            reader.readAsDataURL(file);
        });

        function setupChipGroup(groupId, onSelect) {
            var chips = document.querySelectorAll("#" + groupId + " .chip-btn");
            for (var i = 0; i < chips.length; i++) {
                chips[i].addEventListener("click", function () {
                    for (var j = 0; j < chips.length; j++) {
                        chips[j].classList.remove("active");
                    }
                    this.classList.add("active");
                    onSelect(this.getAttribute("data-val"));
                });
            }
        }

        function setActiveChip(groupId, val) {
            var chips = document.querySelectorAll("#" + groupId + " .chip-btn");
            var matched = false;
            for (var i = 0; i < chips.length; i++) {
                var isMatch = (chips[i].getAttribute("data-val") === val);
                chips[i].classList.toggle("active", isMatch);
                if (isMatch) matched = true;
            }
            if (!matched && chips.length > 0) {
                chips[0].classList.add("active");
                return chips[0].getAttribute("data-val");
            }
            return matched ? val : "혼자";
        }

        function buildMemo(dest, startVal, endVal, companion, detail) {
            var parts = [];
            if (dest) parts.push("장소: " + dest);
            if (startVal && endVal) {
                parts.push("기간: " + startVal + " ~ " + endVal);
            }
            if (companion) parts.push("동행: " + companion);
            if (detail) parts.push(detail);
            return parts.join(" · ");
        }

        function parseMemoParts(rawMemo) {
            var dest = "";
            var companion = "혼자";
            var extraParts = [];

            if (rawMemo) {
                var tokens = rawMemo.split(" · ");
                for (var i = 0; i < tokens.length; i++) {
                    var t = tokens[i].trim();
                    if (!t) continue;
                    if (t.indexOf("장소: ") === 0) {
                        dest = t.substring(4).trim();
                    } else if (t.indexOf("기간: ") === 0) {
                    } else if (t.indexOf("동행: ") === 0) {
                        companion = t.substring(4).trim();
                    } else {
                        extraParts.push(t);
                    }
                }
            }
            return {
                dest: dest,
                companion: companion,
                detail: extraParts.join(" · ")
            };
        }

        var createCompanion = "혼자";
        setupChipGroup("companionGroup", function (val) {
            createCompanion = val;
        });

        var startInput = document.getElementById("visitDateInput");
        var endInput = document.getElementById("endDateInput");

        startInput.addEventListener("change", function () {
            if (!startInput.value) return;
            endInput.min = startInput.value;
            if (!endInput.value || endInput.value < startInput.value) {
                endInput.value = startInput.value;
            }
        });

        endInput.addEventListener("change", function () {
            if (startInput.value && endInput.value && endInput.value < startInput.value) {
                endInput.value = startInput.value;
            }
        });

        var createForm = document.getElementById("tripForm");
        createForm.addEventListener("submit", function (e) {
            if (startInput.value && endInput.value && endInput.value < startInput.value) {
                e.preventDefault();
                alert("종료일은 출발일보다 빠를 수 없어요!");
                endInput.focus();
                return;
            }
            var dest = document.getElementById("destInput").value.trim();
            var detail = document.getElementById("memoDetailInput").value.trim();
            document.getElementById("memoHidden").value = buildMemo(dest, startInput.value, endInput.value, createCompanion, detail);
        });

        var editModal = document.getElementById("editTripModal");
        var closeEditBtn = document.getElementById("closeEditTripModalBtn");
        var cancelEditBtn = document.getElementById("cancelEditTripModalBtn");
        var editForm = document.getElementById("editTripForm");

        var editIdInput = document.getElementById("editScheduleId");
        var editDestInput = document.getElementById("editDestInput");
        var editStartInput = document.getElementById("editStartInput");
        var editEndInput = document.getElementById("editEndInput");
        var editTitleInput = document.getElementById("editTitleInput");
        var editMemoDetailInput = document.getElementById("editMemoDetailInput");
        var editMemoHidden = document.getElementById("editMemoHidden");

        var editCompanion = "혼자";
        setupChipGroup("editCompanionGroup", function (val) {
            editCompanion = val;
        });

        editStartInput.addEventListener("change", function () {
            if (!editStartInput.value) return;
            editEndInput.min = editStartInput.value;
            if (!editEndInput.value || editEndInput.value < editStartInput.value) {
                editEndInput.value = editStartInput.value;
            }
        });

        editEndInput.addEventListener("change", function () {
            if (editStartInput.value && editEndInput.value && editEndInput.value < editStartInput.value) {
                editEndInput.value = editStartInput.value;
            }
        });

        function closeEditModal() {
            editModal.classList.remove("open");
        }

        closeEditBtn.addEventListener("click", closeEditModal);
        cancelEditBtn.addEventListener("click", closeEditModal);
        editModal.addEventListener("click", function (e) {
            if (e.target === editModal) closeEditModal();
        });

        var editButtons = document.querySelectorAll(".js-edit-trip");
        for (var k = 0; k < editButtons.length; k++) {
            editButtons[k].addEventListener("click", function () {
                var id = this.getAttribute("data-id");
                var title = this.getAttribute("data-title") || "";
                var startVal = this.getAttribute("data-start") || "";
                var endVal = this.getAttribute("data-end") || startVal;
                var rawMemo = this.getAttribute("data-memo") || "";

                var parsed = parseMemoParts(rawMemo);
                editIdInput.value = id;
                editTitleInput.value = title;
                editStartInput.value = startVal;
                editEndInput.min = startVal;
                editEndInput.value = endVal;
                editDestInput.value = parsed.dest;
                editMemoDetailInput.value = parsed.detail;
                editCompanion = setActiveChip("editCompanionGroup", parsed.companion);

                editModal.classList.add("open");
            });
        }

        editForm.addEventListener("submit", function (e) {
            if (editStartInput.value && editEndInput.value && editEndInput.value < editStartInput.value) {
                e.preventDefault();
                alert("종료일은 출발일보다 빠를 수 없어요!");
                editEndInput.focus();
                return;
            }
            var dest = editDestInput.value.trim();
            var detail = editMemoDetailInput.value.trim();
            editMemoHidden.value = buildMemo(dest, editStartInput.value, editEndInput.value, editCompanion, detail);
        });

        // 여행 상세 / 일차별 탭 + 외부 날씨 API 연동
        var activeDayBySchedule = {};
        var loadedWeatherBySchedule = {};

        function addDaysStr(isoDateStr, offsetDays) {
            if (!isoDateStr) return "";
            var parts = isoDateStr.split("-");
            if (parts.length !== 3) return "";
            var d = new Date(Number(parts[0]), Number(parts[1]) - 1, Number(parts[2]));
            d.setDate(d.getDate() + offsetDays);
            var yyyy = d.getFullYear();
            var mm = String(d.getMonth() + 1).padStart(2, "0");
            var dd = String(d.getDate()).padStart(2, "0");
            return yyyy + "-" + mm + "-" + dd;
        }

        function getDayStorageKey(scheduleId, dayNum) {
            return "tripPlanner_dayNote_" + scheduleId + "_day" + dayNum;
        }

        function extractDestination(rawMemo, tripTitle) {
            if (rawMemo) {
                var tokens = rawMemo.split(" · ");
                for (var i = 0; i < tokens.length; i++) {
                    var t = tokens[i].trim();
                    if (t.indexOf("장소: ") === 0) {
                        var place = t.substring(4).trim();
                        if (place) return place;
                    }
                }
            }
            if (tripTitle) {
                var cleaned = tripTitle.replace(/여행|일정|투어|글램핑|캠핑/g, "").trim();
                if (cleaned) return cleaned;
            }
            return "";
        }

        function describeWeatherCode(code) {
            if (code === 0) return "맑음 ☀️";
            if (code === 1 || code === 2) return "대체로 맑음/구름 조금 🌤️";
            if (code === 3) return "흐림 ☁️";
            if (code === 45 || code === 48) return "안개 🌫️";
            if (code >= 51 && code <= 67) return "비 🌧️";
            if (code >= 71 && code <= 77) return "눈 ❄️";
            if (code >= 80 && code <= 82) return "소나기 🌦️";
            if (code >= 95) return "천둥번개 ⛈️";
            return "날씨 정보 확인됨";
        }

        function loadTripWeather(scheduleId, rawMemo, tripTitle) {
            var bannerEl = document.getElementById("weatherBanner-" + scheduleId);
            if (!bannerEl) return;

            var dest = extractDestination(rawMemo, tripTitle);
            if (!dest) {
                bannerEl.innerHTML = '<span class="weather-place">현지 날씨</span>'
                    + '<span class="weather-info weather-muted">여행지(장소) 정보가 없어 조회할 수 없어요.</span>';
                return;
            }

            if (loadedWeatherBySchedule[scheduleId]) {
                bannerEl.innerHTML = loadedWeatherBySchedule[scheduleId];
                return;
            }

            bannerEl.innerHTML = '<span class="weather-place">' + dest + ' 날씨</span>'
                + '<span class="weather-info weather-muted">외부 API에서 날씨 조회 중...</span>';

            var geoUrl = "https://geocoding-api.open-meteo.com/v1/search?name="
                + encodeURIComponent(dest) + "&count=1&language=ko&format=json";

            fetch(geoUrl)
                .then(function (res) {
                    if (!res.ok) throw new Error("Geocoding request failed");
                    return res.json();
                })
                .then(function (geoData) {
                    if (!geoData.results || geoData.results.length === 0) {
                        throw new Error("Location not found");
                    }
                    var placeObj = geoData.results[0];
                    var forecastUrl = "https://api.open-meteo.com/v1/forecast?latitude="
                        + encodeURIComponent(placeObj.latitude)
                        + "&longitude=" + encodeURIComponent(placeObj.longitude)
                        + "&current=temperature_2m,weather_code&timezone=auto";

                    return fetch(forecastUrl).then(function (wRes) {
                        if (!wRes.ok) throw new Error("Forecast request failed");
                        return wRes.json();
                    });
                })
                .then(function (weatherData) {
                    var current = weatherData.current || {};
                    var temp = (typeof current.temperature_2m === "number") ? current.temperature_2m.toFixed(1) + "°C" : "-";
                    var desc = describeWeatherCode(current.weather_code);
                    var html = '<span class="weather-place">' + dest + ' 현재 날씨</span>'
                        + '<span class="weather-info">' + desc + ' · ' + temp + '</span>';
                    loadedWeatherBySchedule[scheduleId] = html;
                    bannerEl.innerHTML = html;
                })
                .catch(function () {
                    bannerEl.innerHTML = '<span class="weather-place">' + dest + ' 날씨</span>'
                        + '<span class="weather-info weather-muted">날씨 정보를 불러오지 못했어요.</span>';
                });
        }

        function selectDayTab(scheduleId, startStr, dayNum) {
            activeDayBySchedule[scheduleId] = dayNum;
            var tabsContainer = document.getElementById("dayTabs-" + scheduleId);
            var headingEl = document.getElementById("dayHeading-" + scheduleId);
            var textareaEl = document.getElementById("dayNoteInput-" + scheduleId);
            var savedMsgEl = document.getElementById("daySavedMsg-" + scheduleId);

            if (!tabsContainer || !headingEl || !textareaEl) return;

            var tabButtons = tabsContainer.querySelectorAll(".day-tab-btn");
            for (var i = 0; i < tabButtons.length; i++) {
                var btnDay = Number(tabButtons[i].getAttribute("data-day"));
                tabButtons[i].classList.toggle("active", btnDay === dayNum);
            }

            var dayDate = addDaysStr(startStr, dayNum - 1);
            headingEl.textContent = dayNum + "일차" + (dayDate ? " (" + dayDate + ")" : "") + " 일정 메모";

            try {
                textareaEl.value = localStorage.getItem(getDayStorageKey(scheduleId, dayNum)) || "";
            } catch (e) {
                textareaEl.value = "";
            }
            if (savedMsgEl) savedMsgEl.textContent = "";
        }

        function renderDayTabs(scheduleId, startStr, totalDays) {
            var tabsContainer = document.getElementById("dayTabs-" + scheduleId);
            if (!tabsContainer) return;

            var count = Math.max(1, Number(totalDays) || 1);
            tabsContainer.innerHTML = "";

            for (var d = 1; d <= count; d++) {
                var btn = document.createElement("button");
                btn.type = "button";
                btn.className = "day-tab-btn";
                btn.setAttribute("data-day", String(d));
                btn.textContent = d + "일차";
                (function (dayIndex) {
                    btn.addEventListener("click", function () {
                        selectDayTab(scheduleId, startStr, dayIndex);
                    });
                })(d);
                tabsContainer.appendChild(btn);
            }

            var currentDay = activeDayBySchedule[scheduleId] || 1;
            if (currentDay > count) currentDay = 1;
            selectDayTab(scheduleId, startStr, currentDay);
        }

        var detailTriggers = document.querySelectorAll(".js-toggle-detail");
        for (var t = 0; t < detailTriggers.length; t++) {
            detailTriggers[t].addEventListener("click", function () {
                var id = this.getAttribute("data-id");
                var startVal = this.getAttribute("data-start") || "";
                var daysVal = Number(this.getAttribute("data-days") || "1");
                var titleVal = this.getAttribute("data-title") || "";
                var memoVal = this.getAttribute("data-memo") || "";
                var panel = document.getElementById("detailPanel-" + id);
                if (!panel) return;

                var willOpen = !panel.classList.contains("open");
                panel.classList.toggle("open", willOpen);
                if (willOpen) {
                    renderDayTabs(id, startVal, daysVal);
                    loadTripWeather(id, memoVal, titleVal);
                }
            });
        }

        var daySaveButtons = document.querySelectorAll(".js-save-day");
        for (var s = 0; s < daySaveButtons.length; s++) {
            daySaveButtons[s].addEventListener("click", function () {
                var id = this.getAttribute("data-id");
                var dayNum = activeDayBySchedule[id] || 1;
                var textareaEl = document.getElementById("dayNoteInput-" + id);
                var savedMsgEl = document.getElementById("daySavedMsg-" + id);
                if (!textareaEl) return;

                try {
                    localStorage.setItem(getDayStorageKey(id, dayNum), textareaEl.value);
                    if (savedMsgEl) savedMsgEl.textContent = "저장됨!";
                } catch (e) {
                    if (savedMsgEl) savedMsgEl.textContent = "저장 공간 제한으로 임시 유지 중";
                }
            });
        }
    })();
</script>
</body>
</html>