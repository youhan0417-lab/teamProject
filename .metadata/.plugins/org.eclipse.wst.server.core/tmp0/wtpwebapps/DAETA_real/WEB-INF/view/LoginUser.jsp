<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    request.setCharacterEncoding("UTF-8");
    String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<style>
/* 로그인 페이지 전용 스타일 */
body {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f5f5f5;
}

.login-wrapper {
    width: 100%;
    max-width: 480px;
    background: #ffffff;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    padding: 50px 40px;
}

.login-header {
    text-align: center;
    margin-bottom: 40px;
}

.login-header h2 {
    font-size: 32px;
    font-weight: 700;
    color: #222;
    margin-bottom: 10px;
}

.login-header p {
    font-size: 15px;
    color: #666;
}

.login-form {
    margin-bottom: 40px;
}

.form-group {
    margin-bottom: 24px;
}

.form-group label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    color: #333;
    margin-bottom: 8px;
}

.form-group input {
    width: 100%;
    height: 48px;
    border: 1px solid #ddd;
    border-radius: 8px;
    padding: 0 16px;
    font-size: 15px;
    transition: all 0.2s;
}

.form-group input:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 3px rgba(75, 0, 130, 0.1);
    outline: none;
}

.form-links {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-bottom: 24px;
}

.form-links a {
    font-size: 14px;
    color: var(--accent);
    text-decoration: none;
    font-weight: 500;
}

.form-links a:hover {
    text-decoration: underline;
}

.login-form button {
    width: 100%;
    height: 52px;
    font-size: 16px;
    border-radius: 8px;
    margin: 0;
}

.error-message {
    margin-top: 16px;
    padding: 12px;
    background: #ffeaea;
    color: #d9534f;
    border-radius: 6px;
    font-size: 14px;
    text-align: center;
}

.signup-section {
    text-align: center;
    padding-top: 30px;
    border-top: 1px solid #e8e8e8;
}

.signup-section h3 {
    font-size: 16px;
    font-weight: 500;
    color: #333;
    margin-bottom: 16px;
}

.signup-section button {
    width: 100%;
    height: 52px;
    font-size: 16px;
    border-radius: 8px;
    margin: 0;
}

.admin-login-section {
    text-align: center;
    margin-top: 24px;
}

.admin-login-section a {
    font-size: 13px;
    color: #888;
    text-decoration: none;
}

.admin-login-section a:hover {
    color: var(--accent);
    text-decoration: underline;
}
</style>
</head>
<body>
<div class="login-wrapper">
    <!-- 헤더 -->
    <div class="login-header">
        <h2>Welcome</h2>
        <p>로그인하여 서비스를 이용하세요</p>
    </div>

    <!-- 로그인 폼 -->
    <div class="login-form">
        <form role="form" action="homepagecheck.do">
            <div class="form-group">
                <label for="id">아이디</label>
                <input type="text" id="id" name="id" placeholder="아이디를 입력하세요" required>
            </div>
            
            <div class="form-group">
                <label for="password">비밀번호</label>
                <input type="password" id="password" name="password" placeholder="비밀번호를 입력하세요" required>
            </div>
            
            <div class="form-links">
                <a href="finduserid.do">아이디 찾기</a>
                <a href="finduserpwd.do">비밀번호 찾기</a>
            </div>
            
            <button class="btn-purple" type="submit">로그인</button>
            
            <c:if test="${not empty message}">
                <div class="error-message">${message}</div>
            </c:if>
        </form>
    </div>

    <!-- 회원가입 -->
    <div class="signup-section">
        <h3>아직 회원이 아니신가요?</h3>
        <button class="btn-outline" onclick="location.href='#'">회원가입</button>
    </div>

    <!-- 관리자 로그인 (필요시 주석 해제) -->
    <!-- 
    <div class="admin-login-section">
        <a href="<%=cp%>/loginadmin.do">관리자 로그인</a>
    </div>
    -->
</div>
</body>
</html>