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
<title>공지사항(관리자)</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">


</head>
<body>
<c:import url="TopMenu.jsp"/>


<table>
	<thead>
		<tr>
			<th>글 번호</th>
			<th style="width: 400px">글 제목</th>
			<th>작성자</th>
		</tr>
	</thead>
	
	<tbody>
		<!-- 고정 리스트 -->
		<c:forEach var="fixedNotice" items="${fixedList}">
			<tr>
				<td>고정</td>
				<td style="width: 400px; text-align: center;">
			 	<a href="<%=cp %>/noticedetailed.do?noticeId=${fixedNotice.noticeId }">${fixedNotice.title }</td>
			 	<td>${fixedNotice.adminId }</td>
			 	<td>
				 	<button type="button" onclick="location.href='<%=cp%>/fixednoticedelete.do?noticeId=${fixedNotice.noticeId }'">고정 해제 테스트</button>
			 	</td>
			</tr>
		</c:forEach>
		<!-- 고정 리스트 끝 -->
		
		<c:forEach var="notice" items="${list}">
			 <tr>
			 	<td>${notice.noticeId }</td>
			 	<td style="width: 400px; text-align: center;">
			 	<a href="<%=cp %>/noticedetailed.do?noticeId=${notice.noticeId }">${notice.title }</td>
			 	<td>${notice.adminId }</td>
			 	
			 	<td>
				 	<button type="button" onclick="location.href='<%=cp%>/noticefix.do?noticeId=${notice.noticeId }'">고정 테스트</button>
			 	</td>
			 	<td>
				 	<button type="button" onclick="location.href='<%=cp%>/noticedelete.do?noticeId=${notice.noticeId }'">삭제 테스트</button>
			 	</td>
			 
			 </tr>
		</c:forEach>
	</tbody>
</table>

<div>
	<button type="button" onclick="location.href='<%=cp%>/noticewriteform.do'">공지 작성</button>
</div>

<%-- <c:if test="${not empty errMsg}">
<script>
    alert("${errMsg}");
</script>
</c:if>
 --%>
</body>
</html>