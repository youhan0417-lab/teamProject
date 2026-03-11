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
<title>마이페이지 - 계약서 관리</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css">
<style>

.contract-list-container {
	width: 100%;
	max-width: 1000px;
	background: #fff;
	padding: 50px 60px;
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
	border: 1px solid rgba(75, 0, 130, 0.1);
	box-sizing: border-box;
}

.contract-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 30px;
	padding-bottom: 20px;
	border-bottom: 2px solid rgba(75, 0, 130, 0.1);
}

.contract-header h2 {
	font-size: 22px;
	font-weight: 700;
	color: var(--accent);
	margin: 0;
}

.contract-count {
	font-size: 15px;
	color: #666;
	font-weight: 500;
}

.contract-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 20px;
	margin-bottom: 30px;
}

.contract-card {
	background: #fff;
	border: 2px solid rgba(75, 0, 130, 0.15);
	border-radius: 8px;
	padding: 25px 20px;
	display: flex;
	flex-direction: column;
	align-items: center;
	text-align: center;
	cursor: pointer;
	transition: all 0.2s;
	position: relative;
}

.contract-card:hover {
	border-color: var(--accent);
	box-shadow: 0 4px 12px rgba(75, 0, 130, 0.15);
	transform: translateY(-2px);
}

.contract-icon {
	width: 60px;
	height: 60px;
	background: rgba(75, 0, 130, 0.08);
	border-radius: 8px;
	display: flex;
	align-items: center;
	justify-content: center;
	margin-bottom: 15px;
	font-size: 28px;
	color: var(--accent);
	font-weight: bold;
}

.contract-title {
	font-size: 16px;
	font-weight: 600;
	color: #333;
	margin-bottom: 8px;
}

.contract-info {
	font-size: 14px;
	color: #666;
	margin-bottom: 5px;
}

.contract-date {
	font-size: 13px;
	color: #999;
	margin-top: 8px;
}

.pagination {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	margin-top: 40px;
}

.pagination-dot {
	width: 8px;
	height: 8px;
	border-radius: 50%;
	background: #ddd;
	cursor: pointer;
	transition: all 0.2s;
}

.pagination-dot.active {
	background: var(--accent);
	width: 24px;
	border-radius: 4px;
}

.pagination-number {
	font-size: 14px;
	color: #666;
	padding: 5px 10px;
	cursor: pointer;
	border-radius: 4px;
	transition: all 0.2s;
	font-weight: 500;
}

.pagination-number.active {
	background: var(--accent);
	color: #fff;
	font-weight: 700;
}

.pagination-number:hover:not(.active) {
	background: rgba(75, 0, 130, 0.1);
	color: var(--accent);
}

.empty-state {
	text-align: center;
	padding: 80px 20px;
	color: #999;
}

.empty-state-icon {
	font-size: 60px;
	margin-bottom: 20px;
	opacity: 0.3;
}

.empty-state-text {
	font-size: 16px;
	color: #666;
}
</style>
</head>
<body>
	<%-- <jsp:include page="TestMenu.jsp" /> --%>
	<div class="container">
		
		<%-- <jsp:include page="mypage_sidebar.jsp" /> --%>
		
		<div class="content">
			<div class="contract-list-container">
				<div class="contract-header">
					<h2>계약서 관리</h2>
					<span class="contract-count">총 <strong style="color: var(--accent);">5</strong>건</span>
				</div>
				
				<div class="contract-grid">
					<!-- 계약서 카드 1 -->
					<div class="contract-card">
						<div class="contract-icon">📄</div>
						<div class="contract-title">알바 모집합니다</div>
						<div class="contract-info">공고 작성자: 김사장</div>
						<div class="contract-date">2025.01.15</div>
					</div>
					
					<!-- 계약서 카드 2 -->
					<div class="contract-card">
						<div class="contract-icon">📄</div>
						<div class="contract-title">주말 아르바이트 구함</div>
						<div class="contract-info">공고 작성자: 이매니저</div>
						<div class="contract-date">2025.01.14</div>
					</div>
					
					<!-- 계약서 카드 3 -->
					<div class="contract-card">
						<div class="contract-icon">📄</div>
						<div class="contract-title">카페 직원 모집</div>
						<div class="contract-info">공고 작성자: 박점장</div>
						<div class="contract-date">2025.01.10</div>
					</div>
				</div>
				
				<!-- 페이지네이션 -->
				<div class="pagination">
					<span class="pagination-number active">1</span>
					<span class="pagination-number">2</span>
					<span class="pagination-number">3</span>
					<span class="pagination-number">4</span>
					<span class="pagination-number">5</span>
				</div>
				
				<!-- 계약서가 없을 때
				<div class="empty-state">
					<div class="empty-state-icon">📋</div>
					<div class="empty-state-text">등록된 계약서가 없습니다.</div>
				</div>
				-->
			</div>
		</div>
	</div>
</body>
</html>