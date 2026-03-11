<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Info Detailed</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
</head>
<body>

<div>
	<div>
		<div>
			식별코드: ${user_basic.user_identify_code}<br>
			아이디: ${user_basic.user_id}<br>
			이름: ${user_basic.name}<br>
			전화번호: ${user_basic.tel}<br>
			이메일: ${user_basic.email}<br>
			가입일: ${user_basic.created_at}<br>
			
			<hr>

			매장 의뢰 신고 횟수: ${store_report_count}<br>
			개인 의뢰 신고 횟수: ${person_report_count}<br>
			이력서 신고 횟수: ${profile_report_count}<br>
			매장 등록 공고 수: ${store_request_count}<br>
			개인 등록 공고 수: ${person_request_count}<br>
			매장 매칭 성공 횟수: ${store_match_count}<br>
			개인 매칭 성공 횟수: ${person_match_count}<br>
		</div>
	</div>
</div>

</body>
</html>