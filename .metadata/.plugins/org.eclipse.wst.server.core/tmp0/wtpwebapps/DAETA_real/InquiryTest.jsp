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

/* 문의 게시판 메인 컨테이너 */
.inquiry-container {
  max-width: 1200px;
  margin: 0 auto;
  margin-left: 250px;
  padding: 20px 40px;
  padding-top: 10px;
}

/* 페이지 제목 */
.inquiry-title {
  font-size: 32px;
  font-weight: 700;
  color: #2c3e50;
  margin-top: 0;
  margin-bottom: 30px;
  padding-bottom: 15px;
  border-bottom: 2px solid #e0e0e0;
  position: relative;
}

.inquiry-title::after {
  content: '';
  position: absolute;
  bottom: -2px;
  left: 0;
  width: 80px;
  height: 2px;
  background: #6b46c1;
}

/* 검색 영역 */
.search-area {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  gap: 15px;
}

.search-box {
  display: flex;
  gap: 10px;
  flex: 1;
  max-width: 500px;
}

.search-box select {
  padding: 10px 15px;
  border: 1px solid #ddd;
  border-radius: 6px;
  font-size: 14px;
  outline: none;
  cursor: pointer;
  transition: border-color 0.2s;
}

.search-box select:focus {
  border-color: #6b46c1;
}

.search-box input[type="text"] {
  flex: 1;
  padding: 10px 15px;
  border: 1px solid #ddd;
  border-radius: 6px;
  font-size: 14px;
  outline: none;
  transition: border-color 0.2s;
}

.search-box input[type="text"]:focus {
  border-color: #6b46c1;
}

.search-btn {
  padding: 10px 25px;
  background: #6b46c1;
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: background 0.2s;
}

.search-btn:hover {
  background: #5a3aa8;
}

.write-btn {
  padding: 10px 25px;
  background: white;
  color: #333;
  border: 1px solid #ddd;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.write-btn:hover {
  border-color: #6b46c1;
  color: #6b46c1;
}

/* 게시판 테이블 */
.inquiry-table {
  width: 100%;
  border-collapse: collapse;
  background: white;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
  border-radius: 8px;
  overflow: hidden;
}

.inquiry-table thead {
  background: #f8f9fa;
  border-bottom: 2px solid #e9ecef;
}

.inquiry-table th {
  padding: 16px;
  text-align: center;
  font-size: 14px;
  font-weight: 600;
  color: #495057;
  letter-spacing: 0.3px;
}

.inquiry-table th:nth-child(1) { width: 8%; }
.inquiry-table th:nth-child(2) { width: 12%; }
.inquiry-table th:nth-child(3) { width: 40%; }
.inquiry-table th:nth-child(4) { width: 12%; }
.inquiry-table th:nth-child(5) { width: 12%; }
.inquiry-table th:nth-child(6) { width: 8%; }
.inquiry-table th:nth-child(7) { width: 8%; }

.inquiry-table tbody tr {
  border-bottom: 1px solid #f1f3f5;
  transition: background 0.2s;
}

.inquiry-table tbody tr:hover {
  background: #f8f9ff;
}

.inquiry-table td {
  padding: 16px;
  font-size: 14px;
  color: #495057;
  text-align: center;
}

/* 번호 */
.inquiry-table td:first-child {
  font-weight: 500;
  color: #868e96;
}

/* 상태 배지 */
.status-badge {
  display: inline-block;
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.status-waiting {
  background: #fff3cd;
  color: #856404;
}

.status-completed {
  background: #e7f3ff;
  color: #004085;
}

.status-processing {
  background: #f3e7ff;
  color: #6b46c1;
}

/* 제목 */
.inquiry-table td:nth-child(3) {
  text-align: left;
  font-weight: 500;
}

.inquiry-table td:nth-child(3) a {
  color: #333;
  text-decoration: none;
  transition: color 0.2s;
}

.inquiry-table td:nth-child(3) a:hover {
  color: #6b46c1;
}

/* 비밀글 아이콘 */
.secret-icon {
  display: inline-block;
  margin-right: 5px;
  color: #6b46c1;
  font-size: 12px;
}

/* 날짜 */
.inquiry-table td:nth-child(5) {
  color: #868e96;
}

/* 조회수 */
.inquiry-table td:nth-child(6) {
  color: #868e96;
}

/* 페이지네이션 */
.pagination {
  display: flex;
  justify-content: center;
  align-items: center;
  margin-top: 40px;
  gap: 5px;
}

.pagination a,
.pagination span {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 36px;
  height: 36px;
  padding: 0 12px;
  border: 1px solid #dee2e6;
  background: white;
  color: #495057;
  text-decoration: none;
  border-radius: 6px;
  font-size: 14px;
  transition: all 0.2s;
}

.pagination a:hover {
  border-color: #6b46c1;
  color: #6b46c1;
  background: #f8f9ff;
}

.pagination .active {
  background: #6b46c1;
  color: white;
  border-color: #6b46c1;
  font-weight: 600;
}

.pagination .disabled {
  opacity: 0.4;
  cursor: not-allowed;
  pointer-events: none;
}

/* 게시물 없음 메시지 */
.no-data {
  text-align: center;
  padding: 60px 20px;
  color: #adb5bd;
  font-size: 15px;
}

/* 반응형 */
@media (max-width: 768px) {
  .sidebar {
    position: relative !important;
    top: 0 !important;
    height: auto !important;
  }

  .inquiry-container {
    margin-left: 0;
    padding: 15px;
  }

  .inquiry-title {
    font-size: 24px;
  }

  .search-area {
    flex-direction: column;
    align-items: stretch;
  }

  .search-box {
    max-width: 100%;
  }

  .write-btn {
    width: 100%;
  }

  .inquiry-table th:nth-child(2),
  .inquiry-table td:nth-child(2),
  .inquiry-table th:nth-child(4),
  .inquiry-table td:nth-child(4),
  .inquiry-table th:nth-child(5),
  .inquiry-table td:nth-child(5),
  .inquiry-table th:nth-child(6),
  .inquiry-table td:nth-child(6),
  .inquiry-table th:nth-child(7),
  .inquiry-table td:nth-child(7) {
    display: none;
  }

  .inquiry-table th:nth-child(1) { width: 15%; }
  .inquiry-table th:nth-child(3) { width: 85%; }
  .inquiry-table td:nth-child(1) { width: 15%; }
  .inquiry-table td:nth-child(3) { width: 85%; }
}

</style>
</head>
<body>

<div class="inquiry-container">
  <h1 class="inquiry-title">문의 게시판</h1>
  
  <div class="search-area">
    <div class="search-box">
      <select>
        <option>전체</option>
        <option>제목</option>
        <option>작성자</option>
      </select>
      <input type="text" placeholder="검색어를 입력하세요">
      <button class="search-btn">검색</button>
    </div>
    <button class="write-btn">글쓰기</button>
  </div>

  <table class="inquiry-table">
    <thead>
      <tr>
        <th>번호</th>
        <th>상태</th>
        <th>제목</th>
        <th>작성자</th>
        <th>작성일</th>
        <th>조회</th>
        <th>답변</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>15</td>
        <td><span class="status-badge status-waiting">대기중</span></td>
        <td><a href="#"><span class="secret-icon">🔒</span>배송 문의드립니다</a></td>
        <td>홍길동</td>
        <td>2024.11.10</td>
        <td>23</td>
        <td>0</td>
      </tr>
    </tbody>
  </table>
</div>

</body>
</html>