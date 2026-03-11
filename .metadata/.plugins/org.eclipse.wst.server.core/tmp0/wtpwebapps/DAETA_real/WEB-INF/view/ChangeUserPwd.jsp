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
<title>비밀번호 변경 완료 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .success-info {
        text-align: center;
        padding: 30px 20px;
    }
    
    .success-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        background: #28a745;
        color: white;
        font-size: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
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
    
    .security-tips {
        background: #f8f9fa;
        padding: 20px;
        border-radius: 5px;
        margin-top: 30px;
    }
    
    .security-tips h4 {
        color: #333;
        margin: 0 0 15px;
        font-size: 16px;
        display: flex;
        align-items: center;
    }
    
    .security-tips h4:before {
        content: "🔒";
        margin-right: 8px;
    }
    
    .security-tips ul {
        margin: 0;
        padding-left: 20px;
    }
    
    .security-tips li {
        color: #666;
        margin: 8px 0;
        line-height: 1.4;
    }
    </style>
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>비밀번호 변경 완료</h2>
		<p>비밀번호가 성공적으로 변경되었습니다</p>
	</div>
	
	<div class="login-form">
		<div class="success-info">
			<div class="success-icon">✓</div>
			<h3>비밀번호 변경 성공</h3>
			<p>새로운 비밀번호로 변경이 완료되었습니다.</p>
			<p>변경된 비밀번호로 로그인해주세요.</p>
			
			<c:if test="${not empty message}">
				<div class="message-box">
					${message}
				</div>
			</c:if>
		</div>
		
		<div class="action-buttons">
			<button class="btn-purple" onclick="location.href='<%=cp%>/loginuser.do'">로그인하기</button>
		</div>
	</div>
	
	<div class="security-tips">
		<h4>보안 팁</h4>
		<ul>
			<li>비밀번호를 정기적으로 변경하세요</li>
			<li>다른 사이트와 다른 비밀번호를 사용하세요</li>
			<li>비밀번호를 다른 사람과 공유하지 마세요</li>
			<li>공용 컴퓨터에서는 로그아웃을 꼭 해주세요</li>
		</ul>
	</div>
</div>

</body>
</html>