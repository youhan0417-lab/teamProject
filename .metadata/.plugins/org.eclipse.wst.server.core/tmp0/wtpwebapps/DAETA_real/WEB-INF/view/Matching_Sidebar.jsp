<%@ page contentType="text/html; charset=UTF-8"%>
<%
    String currentPage = request.getRequestURI();
%>
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/myPage.css"> 
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/daeta.css">

<div class="mypage-sidebar">

	<div>
		<h3>매칭</h3>
		<ul>
    <li>
        <a href="matchinglistperson.do"
           class="<%= currentPage.contains("Person.jsp") ? "active" : "" %>">
           구인 매칭
        </a>
    </li>
    <li>
        <a href="matchinglistworker.do"
           class="<%= currentPage.contains("Worker.jsp") ? "active" : "" %>">
           구직 매칭
        </a>
    </li>
   
</ul>
	</div>

	<div >
		
	</div>

</div>