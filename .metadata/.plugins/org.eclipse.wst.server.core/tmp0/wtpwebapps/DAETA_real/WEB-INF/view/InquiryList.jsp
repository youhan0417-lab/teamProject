<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FAQ</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/inquiry.css">
<style type="text/css">
.mypage-wrapper {
    display: flex;
    gap: 30px; /* 사이드바와 콘텐츠 간 거리 */
    align-items: flex-start; /* 위쪽 정렬 */
}
.inquiry-container {
    flex: 1; /* 남은 공간 모두 차지 */
}
</style>

</head>
<body>
<c:import url="TopMenu.jsp"/>
<div class="mypage-wrapper">


	<jsp:include page="Service_Sidebar.jsp"/>

	<div class="inquiry-container">
	  <h1 class="inquiry-title">문의</h1>
			<table class="inquiry-table">
				<thead>
					<tr>	
						<th style="width: 400px">문의 제목</th>
						<th>문의 날짜</th>
						<th>답변 여부</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="inquiry" items="${list}">
						 <tr>
						 	<td style="width: 400px; text-align: center;">
						 	<a href="<%=cp %>/inquirydetailed.do?inquiryId=${inquiry.inquiryId }">${inquiry.title }</td>
						 	
						 	<td><fmt:formatDate value="${inquiry.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
						 	<td style=" text-align: center; font-weight: bold;">${inquiry.isAnswered }</td>
						 
						 </tr>
					</c:forEach>
				</tbody> 
			</table>
		<div>
			<button type="button" class="write-btn" onclick="location.href='<%=cp%>/inquirywriteform.do'">문의 작성</button>
		</div>
	</div>
</div>
</body>
</html>