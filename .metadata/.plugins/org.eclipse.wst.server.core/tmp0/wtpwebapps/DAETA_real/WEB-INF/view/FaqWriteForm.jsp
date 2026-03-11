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
<title>FaqWrite.jsp</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
</head>
<body>
<c:import url="TopMenu.jsp"/>

<form action="faqwrite.do" method="post">
	FAQ 제목 : <input type="text" name="title"><br>
	FAQ 작성자 : <input type="text" name="adminId"><br>
	<!-- 나중에 readonly 사용해야함 -->
	FAQ 내용 : <textarea rows="10" cols="50" name="content"></textarea>
	
	<button type="submit">FAQ 등록</button>
	
</form>



</body>
</html>