<%@page import="com.test.mybatis.NoticeListDTO"%>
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
<title>상세 문의 사항</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/inquiryAnswer.css">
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
  <div class="detail-container inquiry-container">
  <h1 class="detail-page-title">문의 상세</h1>
  
  <div class="detail-card">
    <!-- 게시글 헤더 -->
    <div class="detail-header">
      <h2 class="detail-title">${listDetailed.title }</h2>
      <div class="detail-meta">
        <div class="meta-item">
          <span class="meta-label">작성자</span>
          <span class="meta-value">ㅇㅇㅇ</span>
        </div>
        <div class="meta-divider"></div>
        <div class="meta-item">
          <span class="meta-label">작성일</span>
          <span class="meta-value"><fmt:formatDate value="${listDetailed.createdAt}" pattern="yyyy-MM-dd HH:mm"/></span>
        </div>
        <div class="meta-divider"></div>
        <div class="meta-item">
          <span class="meta-label">조회수</span>
          <span class="meta-value">7</span>
        </div>
      </div>
    </div>
    
    <!-- 게시글 내용 -->
    <div class="detail-content">
      ${listDetailed.content }
    </div>
    
    
    <c:if test="${listAnswer != null }">
    <!-- 답변 (있는 경우) -->
    <div class="reply-section">
      <div class="reply-header">
        <span class="reply-badge">답변</span>
        <span class="reply-author">관리자</span>
        <span class="reply-date"><fmt:formatDate value="${listAnswer.createdAt}" pattern="yyyy-MM-dd HH:mm"/></span>
      </div>
      <div class="reply-content">
        <p>${listAnswer.answer}</p>
      </div>
    </div>
	</c:if>

    <!-- 하단 버튼 -->
    <div class="detail-actions">
      <div class="action-left">
        <button type="button" onclick="location.href='<%=cp%>/inquirylist.do'" class="btn btn-list">목록</button>
      </div>
      <div class="action-right">
        <button class="btn btn-edit">수정</button>
        <button class="btn btn-delete">삭제</button>
      </div>
    </div>
  </div>

</div>
</div>
</div>
</body>
</html>