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
<title>회원 계정 리스트</title>
<link rel="stylesheet" type = "text/css" href="<%=cp%>/css/main.css">
<script type="text/javascript">
	
	function user_detail(code)
	{
		document.getElementById("user_identify_code_hidden").value = code;
		
	    document.getElementById("detailForm").submit();
	}

</script>
<style>
/* CSS는 인재 목록 형식과 동일하게 간결하게 유지 */
table {
    width: 90%;
    margin: 30px auto;
    border-collapse: collapse;
    font-size: 14px;
}

th, td {
    border: 1px solid #ccc;
    padding: 8px 10px;
    text-align: center;
}

/* 홀짝 구분 */
tr:nth-child(even) {
    background-color: #f9f9f9;
}

/* hover 시 살짝 강조 */
tr:hover {
    background-color: #eef6ff;
    cursor: pointer; /* 클릭 가능한 요소임을 표시 */
}

/* 헤더 구분 */
th {
    background-color: #e3e3e3;
    font-weight: bold;
}
</style>
</head>
<body>

<div class="container">
	
	<table>
		<c:forEach var="user" items="${userList}" >
			<tr onclick="user_detail('${user.user_identify_code}')">
				<td>${user.user_identify_code}</td>
				<td>${user.user_id}</td>
				<td>${user.name}</td>
				<td>${user.tel}</td>
				<td>${user.email}</td>
				<td>${user.created_at}</td>
			</tr>
		</c:forEach>
	</table>
</div>

<form id="detailForm" action="userinfodetailed.do" method="post">
    <input type="hidden" name="user_identify_code" id="user_identify_code_hidden"/>
</form>


</body>
</html>