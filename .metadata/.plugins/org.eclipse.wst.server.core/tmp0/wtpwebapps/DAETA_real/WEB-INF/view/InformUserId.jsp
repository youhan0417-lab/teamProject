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
<title>아이디 찾기 결과 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .result-info {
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
    
    .result-info h3 {
        color: #333;
        margin: 20px 0 15px;
        font-size: 20px;
    }
    
    .result-info p {
        color: #666;
        margin: 10px 0;
        line-height: 1.5;
    }
    
    .email-info {
        background: #f8f9fa;
        padding: 15px;
        border-radius: 5px;
        margin: 20px 0;
        border-left: 4px solid #7B68EE;
    }
    
    .email-info span {
        color: #333;
        font-weight: 500;
    }
    
    .action-buttons {
        display: flex;
        gap: 15px;
        margin-top: 30px;
    }
    
    .action-buttons button {
        flex: 1;
    }
    
    .additional-info {
        background: #f8f9fa;
        padding: 20px;
        border-radius: 5px;
        margin-top: 30px;
    }
    
    .additional-info h4 {
        color: #333;
        margin: 0 0 15px;
        font-size: 16px;
    }
    
    .additional-info ul {
        margin: 0;
        padding-left: 20px;
    }
    
    .additional-info li {
        color: #666;
        margin: 8px 0;
        line-height: 1.4;
    }
</style>
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>아이디 찾기 완료</h2>
		<p>요청하신 아이디 찾기가 완료되었습니다</p>
	</div>
	
	<div class="login-form">
		<div class="result-info">
			<div class="success-icon">✓</div>
			<h3>아이디 정보가 전송되었습니다</h3>
			<p>입력하신 이메일 주소로 아이디 정보를 발송했습니다.</p>
			<p>메일함을 확인해주세요.</p>
			
			<div class="email-info">
				<span>전송된 이메일: ${email}</span>
			</div>
		</div>
		
		<div class="action-buttons">
			<button class="btn-purple" onclick="location.href='<%=cp%>/loginuser.do'">로그인하기</button>
			<button class="btn-outline" onclick="location.href='<%=cp%>/finduserid.do'">다시 찾기</button>
		</div>
	</div>
	
	<div class="additional-info">
		<h4>메일이 오지 않나요?</h4>
		<ul>
			<li>스팸메일함을 확인해보세요</li>
			<li>이메일 주소를 정확히 입력했는지 확인해보세요</li>
			<li>문제가 지속되면 고객센터에 문의해주세요</li>
		</ul>
	</div>
</div>

</body>
</html>