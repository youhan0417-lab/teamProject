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
<title>InquiryWriteForm.jsp</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/inquiryWrite.css">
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
	  <h1 class="inquiry-title">문의 작성</h1>
		<div class="write-card">
    		<form action="inquirywrite.do" method="post">
      
		      <div class="required-notice">
		        필수 입력 항목입니다.
		      </div>
		      
		      <!-- 제목 -->
		      <div class="form-group">
		        <label class="form-label required">제목</label>
		        <input type="text" class="form-input" name="title" 
		               placeholder="제목을 입력하세요" required>
		      </div>
		      
		      <!-- 작성자 -->
		      <div class="form-group">
		        <label class="form-label required">작성자</label>
		        <input type="text" class="form-input" name="user" value="${identifyCode}">
		      </div>
		      
		      <!-- 내용 -->
		      <div class="form-group">
		        <label class="form-label required">내용</label>
		        <textarea class="form-textarea" name="content" 
		                  placeholder="문의 내용을 입력하세요" required></textarea>
		        <span class="form-help">최소 10자 이상 입력해주세요.</span>
		      </div>
		      
		      <!-- 버튼 -->
		      <div class="write-actions">
		        <button type="submit" class="btn btn-submit">등록하기</button>
		        <button type="button" onclick="location.href='<%=cp%>/inquirylist.do'" class="btn btn-cancel">취소</button>
		        
		      </div>
		      
		    </form>
  </div>
		
 </div>
</div>


</body>
</html>