<%@ page contentType="text/html; charset=UTF-8"%>
<%
    String currentPage = request.getRequestURI();
%>
<div class="mypage-sidebar">
	
	<div>
		<h3>마이페이지</h3>
		<ul>
    <li>
        <a href="myprofile.do"
           class="<%= currentPage.contains("MyProfile.jsp") ? "active" : "" %>">
           내 프로필
        </a>
    </li>
    <li>
        <a href="profileupdateform.do"
           class="<%= currentPage.contains("ProfileUpdateForm.jsp") ? "active" : "" %>">
           프로필 수정
        </a>
    </li>
    <li>
        <a href="myresume.do"
           class="<%= currentPage.contains("MyResume.jsp") ? "active" : "" %>">
           이력서 관리
        </a>
    </li>
    <li>
        <a href="storeenrollform.do"
           class="<%= currentPage.contains("StoreEnroll.jsp") ? "active" : "" %>">
           매장등록
        </a>
    </li>
    <li>
        <a href="storemgmt.do"
           class="<%= currentPage.contains("StoreMgmt.jsp") ? "active" : "" %>">
           매장관리
        </a>
    </li>
     <li>
        <a href="contractlist.do"
           class="<%= currentPage.contains("ContractList.jsp") ? "active" : "" %>">
           계약서 목록
        </a>
    </li> 
</ul>
	</div>

	 <div class="sidebar-bottom">
		<a href="accountmgmt.do" class="<%=currentPage.contains("AccountMgmt.jsp") ? "active" : "" %>">
		계정 관리
		</a>
	</div> 

</div>