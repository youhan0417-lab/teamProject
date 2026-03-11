<%@ page contentType="text/html; charset=UTF-8"%>
<%
    String currentPage = request.getRequestURI();
%>
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/myPage.css"> 
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/daeta.css">

<div class="mypage-sidebar">

	<div>
		<h3>고객 센터</h3>
		<ul>
    <li>
        <a href="noticelistuser.do"
           class="<%= currentPage.contains("NoticeListUser.jsp") ? "active" : "" %>">
           공지사항
        </a>
    </li>
    <li>
        <a href="reportwriteform.do"
           class="<%= currentPage.contains("Report") ? "active" : "" %>">
           신고
        </a>
    </li>
    <li>
        <a href="inquirylist.do"
           class="<%= currentPage.contains("Inquiry") ? "active" : "" %>">
           문의
        </a>
    </li>
    <li>
        <a href="faqlist.do"
           class="<%= currentPage.contains("Faq") ? "active" : "" %>">
     FAQ
        </a>
    </li>
   
</ul>
	</div>

	<div >
		
	</div>

</div>