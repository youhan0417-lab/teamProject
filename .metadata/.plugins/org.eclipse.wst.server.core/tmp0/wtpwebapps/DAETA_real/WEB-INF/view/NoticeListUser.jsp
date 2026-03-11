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
<title>공지사항</title>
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
<jsp:include page="Service_Sidebar.jsp" />
	<div class="inquiry-container">
		<h1 class="inquiry-title">공지사항</h1>
		
	  	<table class="inquiry-table">
			<thead>
				<tr>
					<th>글 번호</th>
					<th style="width: 400px">글 제목</th>
					<th>작성 일자</th>
				</tr>
			</thead>
			
			<tbody>
				<!-- 고정 리스트 -->
				<c:forEach var="fixedNotice" items="${fixedList}">
					<tr class="fixed" style="background-color: #FFB4B4;">
						<td><img src="images/megaphone.png" width="30px";></td>
						<td style="width: 600px; text-align: center;">
					 	<a href="<%=cp %>/noticedetailed.do?noticeId=${fixedNotice.noticeId }">${fixedNotice.title }</td>
						<td style="text-align: center;"><fmt:formatDate value="${fixedNotice.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
					 	
					</tr>
				</c:forEach>
				<!-- 고정 리스트 끝 -->
				
				<c:forEach var="notice" items="${list}">
					 <tr>
					 	<td>${notice.noticeId }</td>
					 	<td style="width: 600px; text-align: center;">
					 	<a href="<%=cp %>/noticedetailed.do?noticeId=${notice.noticeId }">${notice.title }</td>
						<td style="text-align: center;"><fmt:formatDate value="${notice.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
					 	
					 </tr>
				</c:forEach>
			</tbody>
		</table>
				
	</div>
</div>


<%-- <c:if test="${not empty errMsg}">
<script>
    alert("${errMsg}");
</script>
</c:if>
 --%>
</body>
</html>