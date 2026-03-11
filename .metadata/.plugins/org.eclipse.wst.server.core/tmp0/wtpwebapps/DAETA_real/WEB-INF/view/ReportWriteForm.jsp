<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
	
	String reportId = "";
	
	if (request.getParameter("reportId")!=null)
		reportId = request.getParameter("reportId");
	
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
	  <h1 class="inquiry-title">신고 작성</h1>
		<div class="write-card">
    		<form action="reportwrite.do" method="post">
      
		      <div class="required-notice">
		        필수 입력 항목입니다.
		      </div>
		      
		      <!-- 제목 -->
		      <div class="form-group">
		        <label class="form-label required">신고 대상</label>
		        <input type="text" class="form-input" name="reportId" 
		               value="<%=reportId%>">
		      </div>
		      
		      <!-- 카테고리 -->
		      <div class="form-group">
		        <label class="form-label required">신고 유형</label>
		        <select class="form-select" name="reportCode" required>
		          <option value="">-- 선택하세요 --</option>
		            <c:forEach var="reportType" items="${reportType}">
						<option value="${reportType.reportCode}">${reportType.reportName}</option>
					</c:forEach>
		        </select>
		      </div>
		      
		      <!-- 작성자 -->
		      <div class="form-group">
		        <label class="form-label required">신고자</label>
		        <input type="text" class="form-input" name="reporter" value="${identifyCode}">
		      </div>
		      
		      <!-- 내용 -->
		      <div class="form-group">
		        <label class="form-label required">내용</label>
		        <textarea class="form-textarea" name="content" 
		                  placeholder="신고 내용을 입력하세요" required></textarea>
		        <span class="form-help">최소 10자 이상 입력해주세요.</span>
		      </div>
		      
		      <!-- 버튼 -->
		      <div class="write-actions">
		        <button type="submit" class="btn btn-submit">신고 접수</button>
		        
		      </div>
		      
		    </form>
		    
  </div>
		
 </div>
</div>


</body>
</html>
