<%@ page contentType="text/html; charset=UTF-8"%>
<%
    String currentPage = request.getRequestURI();
%>
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/myPage.css"> 
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/daeta.css">
<div class="sidebar">
	<div>
		<h3>인재</h3>
		<ul>
			<li>
				<a href="talentlist.do"
					class="<%= currentPage.contains("TalentList.jsp") ? "active" : "" %>">
					인재 목록
				</a>
			</li>
			<li>
				<a href="checkoffer.do"
					class="<%= currentPage.contains("CheckOffer.jsp") ? "active" : "" %>">
					요청 목록
				</a>
			</li>
		</ul>
	</div>
</div>