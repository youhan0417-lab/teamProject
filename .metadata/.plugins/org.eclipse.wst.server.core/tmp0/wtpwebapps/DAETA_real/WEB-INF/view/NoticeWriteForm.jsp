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
<title>NoticeWrite.jsp</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
</head>
<body>
<c:import url="TopMenu.jsp"/>
<div class="container">
<jsp:include page="Service_Sidebar.jsp" />
	<div class="content">
		<form action="noticewrite.do" method="get">
			공지 제목 : <input type="text" name="title"><br>
			공지 작성자 : <input type="text" name="adminId"><br>
			<!-- 나중에 readonly 사용해야함 -->
			공지 내용 : <textarea rows="10" cols="50" name="content"></textarea>
			
			<button type="submit">공지 등록</button>
			
		</form>
	
	</div>
</div>





</body>
</html>