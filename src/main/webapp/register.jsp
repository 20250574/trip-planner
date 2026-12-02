<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회원가입 - trip-planner</title>
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px 16px;
            background: #f5f7fb;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans KR", sans-serif;
            color: #1f2937;
            box-sizing: border-box;
        }
        .register-card {
            width: 100%;
            max-width: 420px;
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 20px;
            padding: 28px 24px;
            box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05);
            box-sizing: border-box;
        }
        .brand {
            font-size: 24px;
            font-weight: 800;
            letter-spacing: -0.5px;
            color: #3b73e8;
            margin-bottom: 6px;
        }
        .sub-copy {
            font-size: 13px;
            color: #6b7280;
            margin: 0 0 22px 0;
        }
        .field {
            margin-bottom: 14px;
        }
        .label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }
        .input {
            width: 100%;
            padding: 11px 13px;
            border: 1px solid #d1d5db;
            border-radius: 12px;
            font-size: 14px;
            box-sizing: border-box;
            background: #ffffff;
            transition: border-color 0.15s ease;
        }
        .input:focus {
            outline: none;
            border-color: #5b8def;
        }
        .submit-btn {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border: none;
            border-radius: 12px;
            background: #5b8def;
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
        }
        .submit-btn:hover {
            background: #487be0;
        }
        .notice-err {
            font-size: 13px;
            padding: 10px 12px;
            border-radius: 10px;
            margin-bottom: 14px;
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
        .footer-link {
            margin-top: 18px;
            padding-top: 16px;
            border-top: 1px solid #f3f4f6;
            text-align: center;
            font-size: 13px;
            color: #6b7280;
        }
        .footer-link a {
            color: #3b73e8;
            font-weight: 700;
            text-decoration: none;
            margin-left: 4px;
        }
        .footer-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="register-card">
        <div class="brand">trip planner</div>
        <p class="sub-copy">새 계정을 만들고 여행 일정을 기록해 보세요</p>

        <%
            String errorMsg = (String) request.getAttribute("errorMsg");
            if (errorMsg != null && !errorMsg.trim().isEmpty()) {
        %>
            <div class="notice-err"><%= errorMsg %></div>
        <%
            }
        %>

        <form action="<%= request.getContextPath() %>/register" method="post">
            <div class="field">
                <label class="label" for="memberId">아이디</label>
                <input id="memberId" class="input" type="text" name="memberId" placeholder="사용할 아이디를 입력하세요" required>
            </div>

            <div class="field">
                <label class="label" for="password">비밀번호</label>
                <input id="password" class="input" type="password" name="password" placeholder="비밀번호를 입력하세요" required>
            </div>

            <div class="field">
                <label class="label" for="name">이름</label>
                <input id="name" class="input" type="text" name="name" placeholder="이름 또는 닉네임을 입력하세요" required>
            </div>

            <button type="submit" class="submit-btn">가입하기</button>
        </form>

        <div class="footer-link">
            이미 계정이 있으신가요?
            <a href="<%= request.getContextPath() %>/login">로그인</a>
        </div>
    </div>
</body>
</html>