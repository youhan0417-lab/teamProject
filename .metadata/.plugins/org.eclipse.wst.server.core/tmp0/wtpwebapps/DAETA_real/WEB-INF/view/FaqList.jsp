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
	  	<h1 class="inquiry-title">FAQ</h1>
		<table class="inquiry-table">
			<thead>
				<tr>
					<th>글 번호</th>
					<th style="width: 400px">글 제목</th>
					<th>수정</th>
				</tr>
			</thead>
			
			<tbody>
				<c:forEach var="faq" items="${list}" varStatus="status">
					 <tr>
					 	<td>${status.index+1}</td>
					 	<td style="width: 400px; text-align: center;">
					 	<a href="<%=cp %>/faqdetailed.do?faqId=${faq.faqId }">${faq.title }</td>
					 	
					 	<td>
						 	<button type="button" onclick="location.href='<%=cp%>/faqdelete.do?faqId=${faq.faqId }'">삭제 테스트</button>
					 	</td>
					 
					 </tr>
				</c:forEach>
			</tbody>
		</table>
		
		<div>
			<button type="button" class="write-btn" onclick="location.href='<%=cp%>/faqwriteform.do'">공지 작성</button>
		</div>
    </div>
</div>

</body>
</html>