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
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
<style type="text/css">
	/* 사이드바 고정 */
.sidebar {
  position: fixed !important;
  top: 80px !important;
  left: 0 !important;
  height: calc(100vh - 80px) !important;
  overflow-y: auto !important;
  z-index: 100 !important;
}

/* 상세보기 메인 컨테이너 */
.detail-container {
  max-width: 1200px;
  margin: 0 auto;
  margin-left: 250px;
  padding: 20px 40px;
  padding-top: 10px;
}

/* 페이지 제목 */
.detail-page-title {
  font-size: 32px;
  font-weight: 700;
  color: #2c3e50;
  margin-top: 0;
  margin-bottom: 30px;
  padding-bottom: 15px;
  border-bottom: 2px solid #e0e0e0;
  position: relative;
}

.detail-page-title::after {
  content: '';
  position: absolute;
  bottom: -2px;
  left: 0;
  width: 80px;
  height: 2px;
  background: #6b46c1;
}

/* 게시글 상세보기 카드 */
.detail-card {
  background: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
  overflow: hidden;
  margin-bottom: 20px;
}

/* 게시글 헤더 */
.detail-header {
  padding: 30px;
  border-bottom: 1px solid #e9ecef;
}

.detail-title {
  font-size: 24px;
  font-weight: 600;
  color: #212529;
  margin: 0 0 20px 0;
  line-height: 1.4;
}

.detail-meta {
  display: flex;
  gap: 25px;
  align-items: center;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #868e96;
}

.meta-label {
  font-weight: 600;
  color: #495057;
}

.meta-value {
  color: #495057;
}

/* 구분선 */
.meta-divider {
  width: 1px;
  height: 14px;
  background: #dee2e6;
}

/* 게시글 내용 */
.detail-content {
  padding: 40px 30px;
  min-height: 300px;
  font-size: 15px;
  line-height: 1.8;
  color: #495057;
}

.detail-content p {
  margin: 0 0 15px 0;
}

/* 하단 버튼 영역 */
.detail-actions {
  display: flex;
  justify-content: space-between;
  padding: 20px 30px;
  background: #f8f9fa;
  border-top: 1px solid #e9ecef;
}

.action-left,
.action-right {
  display: flex;
  gap: 10px;
}

.btn {
  padding: 10px 20px;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border: none;
}

.btn-list {
  background: white;
  color: #495057;
  border: 1px solid #dee2e6;
}

.btn-list:hover {
  background: #f8f9fa;
  border-color: #adb5bd;
}

.btn-edit {
  background: white;
  color: #6b46c1;
  border: 1px solid #6b46c1;
}

.btn-edit:hover {
  background: #6b46c1;
  color: white;
}

.btn-delete {
  background: white;
  color: #dc3545;
  border: 1px solid #dc3545;
}

.btn-delete:hover {
  background: #dc3545;
  color: white;
}

.btn-reply {
  background: #6b46c1;
  color: white;
  border: 1px solid #6b46c1;
}

.btn-reply:hover {
  background: #5a3aa8;
}

/* 이전글/다음글 네비게이션 */
.post-navigation {
  background: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
  overflow: hidden;
}

.nav-item {
  display: flex;
  align-items: center;
  padding: 15px 25px;
  border-bottom: 1px solid #e9ecef;
  text-decoration: none;
  color: #495057;
  transition: background 0.2s;
}

.nav-item:last-child {
  border-bottom: none;
}

.nav-item:hover {
  background: #f8f9ff;
}

.nav-label {
  font-size: 13px;
  font-weight: 600;
  color: #868e96;
  min-width: 60px;
}

.nav-title {
  flex: 1;
  font-size: 14px;
  color: #495057;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.nav-item:hover .nav-title {
  color: #6b46c1;
}

/* 답변 영역 (있는 경우) */
.reply-section {
  background: #f8f9ff;
  border-top: 2px solid #6b46c1;
  padding: 30px;
  margin-top: 20px;
}

.reply-header {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 15px;
}

.reply-badge {
  display: inline-block;
  padding: 4px 12px;
  background: #6b46c1;
  color: white;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.reply-author {
  font-weight: 600;
  color: #495057;
}

.reply-date {
  font-size: 13px;
  color: #868e96;
}

.reply-content {
  font-size: 15px;
  line-height: 1.8;
  color: #495057;
  padding-left: 10px;
}

/* 반응형 */
@media (max-width: 768px) {
  .sidebar {
    position: relative !important;
    top: 0 !important;
    height: auto !important;
  }

  .detail-container {
    margin-left: 0;
    padding: 15px;
  }

  .detail-page-title {
    font-size: 24px;
  }

  .detail-header {
    padding: 20px;
  }

  .detail-title {
    font-size: 20px;
  }

  .detail-meta {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }

  .meta-divider {
    display: none;
  }

  .detail-content {
    padding: 25px 20px;
  }

  .detail-actions {
    flex-direction: column;
    gap: 10px;
    padding: 15px;
  }

  .action-left,
  .action-right {
    width: 100%;
  }

  .btn {
    flex: 1;
  }

  .nav-item {
    padding: 12px 15px;
  }

  .nav-label {
    min-width: 50px;
    font-size: 12px;
  }

  .nav-title {
    font-size: 13px;
  }

  .reply-section {
    padding: 20px;
  }
}
</style>
</head>
<body>
<div class="detail-container">
  <h1 class="detail-page-title">문의 게시판</h1>
  
  <div class="detail-card">
    <!-- 게시글 헤더 -->
    <div class="detail-header">
      <h2 class="detail-title">배송 문의드립니다</h2>
      <div class="detail-meta">
        <div class="meta-item">
          <span class="meta-label">작성자</span>
          <span class="meta-value">홍길동</span>
        </div>
        <div class="meta-divider"></div>
        <div class="meta-item">
          <span class="meta-label">작성일</span>
          <span class="meta-value">2024.11.10 14:23</span>
        </div>
        <div class="meta-divider"></div>
        <div class="meta-item">
          <span class="meta-label">조회수</span>
          <span class="meta-value">42</span>
        </div>
      </div>
    </div>
    
    <!-- 게시글 내용 -->
    <div class="detail-content">
      <p>안녕하세요. 배송 관련 문의드립니다.</p>
      <p>주문한 상품이 아직 도착하지 않았는데 언제쯤 받을 수 있을까요?</p>
    </div>
    
    <!-- 답변 (있는 경우) -->
    <div class="reply-section">
      <div class="reply-header">
        <span class="reply-badge">답변</span>
        <span class="reply-author">관리자</span>
        <span class="reply-date">2024.11.10 15:30</span>
      </div>
      <div class="reply-content">
        <p>안녕하세요. 고객님의 주문 건은 현재 배송 중이며, 내일 오전 중으로 도착 예정입니다.</p>
      </div>
    </div>
    
    <!-- 하단 버튼 -->
    <div class="detail-actions">
      <div class="action-left">
        <a href="#" class="btn btn-list">목록</a>
      </div>
      <div class="action-right">
        <button class="btn btn-edit">수정</button>
        <button class="btn btn-delete">삭제</button>
      </div>
    </div>
  </div>
  
  <!-- 이전글/다음글 -->
  <div class="post-navigation">
    <a href="#" class="nav-item">
      <span class="nav-label">이전글</span>
      <span class="nav-title">환불 절차 문의</span>
    </a>
    <a href="#" class="nav-item">
      <span class="nav-label">다음글</span>
      <span class="nav-title">회원 탈퇴 어떻게 하나요?</span>
    </a>
  </div>
</div>
</body>
</html>