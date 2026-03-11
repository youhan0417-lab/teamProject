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
<title>마이페이지 - 내 프로필</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css"> 
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
	<jsp:include page="TopMenu.jsp" /> 
	<div class="container">
		<jsp:include page="mypage_sidebar.jsp" /> 
		
		<div class="content">
			<div class="profile-card">
				<div class="profile-image-wrapper" id="profilePreview">
					<i class="fa-solid fa-user"></i>
				</div>
				<div class="profile-info">
					<p><strong>이름 </strong>${profile.userName }</p>
					<p><strong>성별 </strong>${profile.gender }</p>
					<p><strong>나이 </strong>${profile.userAge }세</p>
					<p><strong>불참횟수 </strong>${profile.noShowCount }회</p>
				</div>
			</div>
		</div>
	</div>
</body>
</html>