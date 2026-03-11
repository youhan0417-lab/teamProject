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
<title>관리자 로그인 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>Admin Login</h2>
		<p>관리자 계정으로 로그인하세요</p>
	</div>
	
	<!-- 로그인 -->
	<div class="login-form">
		<form role="form" action="<%=cp%>/loginadmin.do" method="post">
			<div class="form-group">
				<label for="id"><span>관리자 아이디</span></label>
				<input type="text" id="Id" name="Id" placeholder="관리자 아이디를 입력하세요" required="required">
			</div>
			
			<div class="form-group">
				<label for="password"><span>비밀번호</span></label>
				<input type="password" id="password" name="password" placeholder="비밀번호를 입력하세요" required="required">
			</div>
			
			<!-- <div class="form-group">
				<input type="checkbox" id="firstAdmin" name="firstAdmin" value="0" />
			</div> -->
			
			<div class="form-links">
				<a href="<%=cp%>/findadminpwd.do">비밀번호 찾기</a>
			</div>
			
			<button class="btn-purple" type="submit">관리자 로그인</button>
			
			<c:if test="${not empty message}">
				<div class="error-message">${message}</div>
			</c:if>
		</form>
	</div>
	
	<!-- 일반 사용자 로그인 -->
	<!-- 
    <div class="signup-section">
		<h3>일반 사용자이신가요?</h3>
		<button class="btn-outline" onclick="location.href='<%=cp%>/loginuser.do'">일반 로그인</button>
	</div> 
    -->
</div>

</body>
</html>