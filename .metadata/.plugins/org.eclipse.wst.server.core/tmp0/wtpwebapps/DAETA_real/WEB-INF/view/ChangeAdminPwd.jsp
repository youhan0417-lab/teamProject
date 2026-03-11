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
<title>관리자 비밀번호 변경 완료 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .success-info {
        text-align: center;
        padding: 30px 20px;
    }
    
    .admin-success-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        font-size: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    }
    
    .success-info h3 {
        color: #333;
        margin: 20px 0 15px;
        font-size: 20px;
    }
    
    .success-info p {
        color: #666;
        margin: 10px 0;
        line-height: 1.5;
    }
    
    .message-box {
        background: #d4edda;
        color: #155724;
        padding: 15px;
        border-radius: 5px;
        margin: 20px 0;
        border: 1px solid #c3e6cb;
    }
    
    .action-buttons {
        margin-top: 30px;
    }
    
    .admin-security-reminder {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        color: white;
        padding: 25px;
        border-radius: 10px;
        margin-top: 30px;
    }
    
    .admin-security-reminder h4 {
        margin: 0 0 20px;
        font-size: 18px;
        text-align: center;
    }
    
    .security-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 15px;
    }
    
    .security-item {
        background: rgba(255, 255, 255, 0.2);
        padding: 15px;
        border-radius: 8px;
        text-align: center;
    }
    
    .security-item strong {
        display: block;
        font-size: 14px;
        margin-bottom: 5px;
    }
    
    .security-item p {
        font-size: 12px;
        margin: 0;
        opacity: 0.9;
    }
    
    .admin-features {
        background: #e8f5e8;
        border: 1px solid #c3e6cb;
        border-radius: 5px;
        padding: 20px;
        margin-top: 30px;
    }
    
    .admin-features h4 {
        color: #155724;
        margin: 0 0 15px;
        font-size: 16px;
        display: flex;
        align-items: center;
    }
    
    .admin-features h4:before {
        content: "⚙️";
        margin-right: 8px;
    }
    
    .admin-features ul {
        margin: 0;
        padding-left: 20px;
    }
    
    .admin-features li {
        color: #155724;
        margin: 8px 0;
        line-height: 1.4;
    }
    
    @media (max-width: 600px) {
        .security-grid {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>관리자 비밀번호 변경 완료</h2>
		<p>관리자 비밀번호가 성공적으로 변경되었습니다</p>
	</div>
	
	<div class="login-form">
		<div class="success-info">
            <h3>관리자 비밀번호 변경 성공</h3>
            <p>새로운 비밀번호로 변경이 완료되었습니다.</p>
            <p>변경된 비밀번호로 관리자 로그인해주세요.</p>
            
            <c:if test="${not empty message}">
                <div class="message-box">
                    ${message}
                </div>
            </c:if>
		</div>
		
		<div class="action-buttons">
			<button class="btn-purple" onclick="location.href='<%=cp%>/loginadmin.do'">관리자 로그인하기</button>
		</div>
	</div>
	
	<div class="admin-security-reminder">
		<h4>관리자 계정 보안 관리</h4>
		<div class="security-grid">
			<div class="security-item">
				<strong>안전한 보관</strong>
				<p>비밀번호를 안전한 곳에 보관하세요</p>
			</div>
			<div class="security-item">
				<strong>공유 금지</strong>
				<p>관리자 계정 정보를 공유하지 마세요</p>
			</div>
			<div class="security-item">
				<strong>로그아웃</strong>
				<p>사용 후 반드시 로그아웃하세요</p>
			</div>
		</div>
	</div>
	
</div>

</body>
</html>