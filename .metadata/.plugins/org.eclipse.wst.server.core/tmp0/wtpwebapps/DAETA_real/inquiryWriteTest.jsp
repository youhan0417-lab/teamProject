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
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/inquiryWrite.css">
</head>
<body>
<div class="write-container">
  <h1 class="write-page-title">문의 게시판</h1>
  
  <div class="write-card">
    <form class="write-form" method="post" enctype="multipart/form-data">
      
      <div class="required-notice">
        필수 입력 항목입니다.
      </div>
      
      <!-- 카테고리 -->
      <div class="form-group">
        <label class="form-label required">카테고리</label>
        <select class="form-select" name="category" required>
          <option value="">선택하세요</option>
          <option value="delivery">배송</option>
          <option value="product">상품</option>
          <option value="payment">결제</option>
          <option value="refund">환불</option>
          <option value="etc">기타</option>
        </select>
      </div>
      
      <!-- 제목 -->
      <div class="form-group">
        <label class="form-label required">제목</label>
        <input type="text" class="form-input" name="title" 
               placeholder="제목을 입력하세요" required>
      </div>
      
      <!-- 내용 -->
      <div class="form-group">
        <label class="form-label required">내용</label>
        <textarea class="form-textarea" name="content" 
                  placeholder="문의 내용을 입력하세요" required></textarea>
        <span class="form-help">최소 10자 이상 입력해주세요.</span>
      </div>
      
      <!-- 파일 첨부 -->
      <div class="form-group">
        <label class="form-label">첨부파일</label>
        <div class="file-upload-wrapper">
          <input type="file" class="file-input" id="fileUpload" name="file">
          <label for="fileUpload" class="file-label">
            📎 파일 선택
          </label>
          <span class="file-name" id="fileName">선택된 파일 없음</span>
        </div>
        <span class="form-help">최대 10MB, jpg, png, pdf 파일만 가능합니다.</span>
      </div>
      
      <!-- 비밀글 설정 -->
      <div class="form-group">
        <div class="checkbox-group">
          <input type="checkbox" class="form-checkbox" id="isSecret" name="isSecret">
          <label for="isSecret" class="checkbox-label">비밀글로 설정</label>
        </div>
      </div>
      
      <!-- 버튼 -->
      <div class="write-actions">
        <button type="submit" class="btn btn-submit">등록하기</button>
        <a href="#" class="btn btn-cancel">취소</a>
      </div>
      
    </form>
  </div>
</div>

<script>
// 파일명 표시
document.getElementById('fileUpload').addEventListener('change', function(e) {
  const fileName = e.target.files[0] ? e.target.files[0].name : '선택된 파일 없음';
  document.getElementById('fileName').textContent = fileName;
});
</script>
</body>
</html>