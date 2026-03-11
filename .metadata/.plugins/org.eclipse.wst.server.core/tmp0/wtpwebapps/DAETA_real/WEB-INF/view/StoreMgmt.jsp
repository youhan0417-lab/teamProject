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
<title>StoreMgmt.jsp</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css">
</head>
<body>

		 <jsp:include page="TopMenu.jsp" /> 
	
<div class="container">
	 <jsp:include page="mypage_sidebar.jsp" />
	
	<div class="content">
 		<div class="profile-edit-container">
			<h3>매장 목록</h3>
		
			<ul class="store-list">
				 
				<li class="store-list-item">
					<div class="store-info">
						<h4>카페 소림 (카페)</h4>
						<p>주소 | 대표자명</p>
					</div>
					<div class="store-actions">
						<div class="store-actions-buttons">
							<button type="button" class="btn-secondary">수정</button>
							<button type="button" class="btn-secondary">삭제</button>
						</div>
						<span class="store-note">* 진행 중인 공고 존재</span>
					</div>
				</li>
				<li class="store-list-item">
					<div class="store-info">
						<h4>도원 (음식점)</h4>
						<p>주소 | 대표자명</p>
					</div>
					<div class="store-actions">
						<div class="store-actions-buttons">
							<button type="button" class="btn-purple">수정</button>
							<button type="button" class="btn-danger">삭제</button>
						</div>
					</div>
				</li> 
				
				<!--  
				<c:forEach var="s" items="${userStoreList }">
					<li class="store-list-item">
						<div class="store-info">
							<h4>${s.storeName }(${s.storeTypeName })</h4>
							<p>${s.storeAddress } | ${s.ownerName }</p>
						</div>
						
						<div class="store-actions">
							<c:choose>
								<c:when test="${s.count > 0 }">
									<div class="store-actions-buttons">
										<button type="button" class="btn-secondary" disabled="disabled">수정</button>
										<button type="button" class="btn-secondary" disabled="disabled">삭제</button>
									</div>
								</c:when>
								<c:otherwise>
									<div class="store-actions-buttons">
										<button type="button" class="btn-purple">수정</button>
										<button type="button" class="btn-purple">삭제</button>
									</div>
								</c:otherwise>
							</c:choose>
						</div>
					</li>
				</c:forEach>
				 -->
				
				<%-- <c:if test="${empty userStoreList }">
					<li class="store-list-item-empty">
						<p>등록된 매장이 없습니다. 새 매장을 등록해주세요.</p>
					</li>
				</c:if> --%>
		  	</ul>	  
		</div> 
  	</div> 
</div>
</body>
</html>