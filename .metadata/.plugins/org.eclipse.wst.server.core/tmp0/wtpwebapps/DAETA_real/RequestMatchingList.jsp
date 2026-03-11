<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>구직 매칭 내역 - 대타</title>
<style type="text/css">
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Pretendard', -apple-system, BlinkMacSystemFont, system-ui,
		Roboto, sans-serif;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: #333;
	line-height: 1.6;
	min-height: 100vh;
	padding: 40px 20px;
}

.container {
	max-width: 1200px;
	margin: 0 auto;
}

/* 페이지 헤더 */
.page-header {
	text-align: center;
	margin-bottom: 40px;
	color: white;
}

.page-header h1 {
	font-size: 36px;
	font-weight: 700;
	margin-bottom: 12px;
	text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.page-header p {
	font-size: 16px;
	opacity: 0.9;
}

/* 통계 카드 */
.stats-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
	gap: 20px;
	margin-bottom: 30px;
}

.stat-card {
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(10px);
	padding: 28px;
	border-radius: 16px;
	box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
	transition: all 0.3s;
	border: 1px solid rgba(255, 255, 255, 0.5);
}

.stat-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
}

.stat-label {
	font-size: 14px;
	color: #6b7280;
	margin-bottom: 10px;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.stat-value {
	font-size: 32px;
	font-weight: 700;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
}

/* 탭 메뉴 */
.tab-menu {
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(10px);
	padding: 10px;
	border-radius: 16px;
	margin-bottom: 30px;
	display: flex;
	gap: 10px;
	box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.tab-item {
	flex: 1;
	padding: 14px 24px;
	background: transparent;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	font-weight: 700;
	color: #6b7280;
	cursor: pointer;
	transition: all 0.3s;
}

.tab-item:hover {
	background: rgba(102, 126, 234, 0.1);
	color: #667eea;
}

.tab-item.active {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	box-shadow: 0 4px 16px rgba(102, 126, 234, 0.4);
}

/* 공고 리스트 */
.job-list {
	display: grid;
	gap: 20px;
}

.job-card {
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(10px);
	border-radius: 20px;
	padding: 28px;
	box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
	border: 2px solid transparent;
	transition: all 0.3s;
	position: relative;
	overflow: hidden;
}

.job-card::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 5px;
	height: 100%;
	background: linear-gradient(180deg, #667eea 0%, #764ba2 100%);
	opacity: 0;
	transition: opacity 0.3s;
}

.job-card:hover {
	border-color: rgba(102, 126, 234, 0.3);
	box-shadow: 0 12px 40px rgba(102, 126, 234, 0.2);
	transform: translateY(-4px);
}

.job-card:hover::before {
	opacity: 1;
}

.job-card.matched {
	border-color: rgba(16, 185, 129, 0.4);
	background: linear-gradient(135deg, rgba(255, 255, 255, 0.98) 0%,
		rgba(236, 253, 245, 0.95) 100%);
}

.job-card.matched::before {
	background: linear-gradient(180deg, #10b981 0%, #34d399 100%);
	opacity: 1;
}

/* 카드 헤더 */
.job-header {
	display: flex;
	gap: 20px;
	margin-bottom: 20px;
	align-items: flex-start;
}

.job-profile {
	width: 80px;
	height: 80px;
	border-radius: 50%;
	object-fit: cover;
	background: linear-gradient(135deg, #e9d5ff 0%, #ddd6fe 100%);
	border: 3px solid white;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.job-info {
	flex: 1;
}

.job-badges {
	display: flex;
	gap: 8px;
	margin-bottom: 12px;
	flex-wrap: wrap;
}

.badge {
	display: inline-flex;
	align-items: center;
	gap: 4px;
	padding: 6px 14px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
	text-transform: uppercase;
	letter-spacing: 0.3px;
}

.badge.status {
	background: linear-gradient(135deg, #10b981 0%, #059669 100%);
	color: white;
	box-shadow: 0 2px 8px rgba(16, 185, 129, 0.3);
}

.badge.status.progress {
	background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%);
}

.badge.status.closed {
	background: #9ca3af;
	color: white;
}

.badge.type {
	background: rgba(102, 126, 234, 0.1);
	color: #667eea;
	border: 2px solid rgba(102, 126, 234, 0.3);
}

.badge.attendance {
	background: rgba(16, 185, 129, 0.1);
	color: #059669;
	border: 2px solid rgba(16, 185, 129, 0.3);
}

.badge.attendance.absent {
	background: rgba(239, 68, 68, 0.1);
	color: #dc2626;
	border: 2px solid rgba(239, 68, 68, 0.3);
}

.badge.attendance.late {
	background: rgba(251, 191, 36, 0.1);
	color: #f59e0b;
	border: 2px solid rgba(251, 191, 36, 0.3);
}

.job-title {
	font-size: 22px;
	font-weight: 700;
	color: #1f2937;
	margin-bottom: 10px;
}

.job-store {
	font-size: 16px;
	color: #6b7280;
	font-weight: 600;
}

/* 공고 상세 정보 */
.job-details {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
	gap: 16px;
	margin-bottom: 20px;
	padding: 20px;
	background: rgba(102, 126, 234, 0.05);
	border-radius: 12px;
}

.detail-item {
	display: flex;
	align-items: center;
	gap: 10px;
}

.detail-icon {
	font-size: 20px;
	width: 36px;
	height: 36px;
	background: white;
	border-radius: 8px;
	display: flex;
	align-items: center;
	justify-content: center;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.detail-content {
	flex: 1;
}

.detail-label {
	font-size: 12px;
	color: #9ca3af;
	font-weight: 600;
	text-transform: uppercase;
}

.detail-value {
	font-size: 15px;
	font-weight: 700;
	color: #1f2937;
}

/* 매칭 성공 알림 */
.match-success {
	padding: 20px;
	background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
	border-radius: 12px;
	margin-bottom: 20px;
	border: 2px solid #10b981;
	display: flex;
	align-items: center;
	gap: 16px;
	box-shadow: 0 4px 16px rgba(16, 185, 129, 0.2);
}

.match-success .icon {
	font-size: 40px;
}

.match-success .text {
	flex: 1;
}

.match-success .title {
	font-size: 18px;
	font-weight: 700;
	color: #065f46;
	margin-bottom: 6px;
}

.match-success .description {
	font-size: 14px;
	color: #047857;
	line-height: 1.6;
}

/* 연락처 정보 */
.contact-info {
	padding: 20px;
	background: linear-gradient(135deg, rgba(102, 126, 234, 0.08) 0%,
		rgba(118, 75, 162, 0.08) 100%);
	border-radius: 12px;
	margin-bottom: 20px;
}

.contact-info-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 10px 0;
	border-bottom: 1px solid rgba(0, 0, 0, 0.05);
}

.contact-info-row:last-child {
	border-bottom: none;
}

.info-label {
	font-size: 14px;
	color: #6b7280;
	font-weight: 600;
}

.info-value {
	font-size: 15px;
	color: #1f2937;
	font-weight: 700;
}

.info-value.highlight {
	color: #667eea;
}

/* 다른 매칭자 정보 */
.other-workers {
	padding: 16px;
	background: #f9fafb;
	border-radius: 10px;
	margin-bottom: 20px;
}

.other-workers-title {
	font-size: 14px;
	font-weight: 700;
	color: #4b5563;
	margin-bottom: 12px;
}

.workers-list {
	display: flex;
	gap: 8px;
	flex-wrap: wrap;
}

.worker-item {
	padding: 8px 16px;
	background: white;
	border-radius: 8px;
	font-size: 13px;
	color: #6b7280;
	border: 1px solid #e5e7eb;
}

/* 액션 버튼 */
.job-actions {
	display: flex;
	gap: 12px;
	padding-top: 20px;
	border-top: 2px solid rgba(0, 0, 0, 0.05);
}

.btn {
	flex: 1;
	padding: 14px 24px;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	font-weight: 700;
	cursor: pointer;
	transition: all 0.3s;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.btn-view {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
}

.btn-view:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 24px rgba(102, 126, 234, 0.4);
}

/* 반응형 */
@media ( max-width : 768px) {
	body {
		padding: 20px 15px;
	}
	.page-header h1 {
		font-size: 28px;
	}
	.stats-grid {
		grid-template-columns: repeat(2, 1fr);
	}
	.tab-menu {
		flex-direction: column;
	}
	.job-header {
		flex-direction: column;
		align-items: center;
		text-align: center;
	}
	.job-details {
		grid-template-columns: 1fr;
	}
	.job-actions {
		flex-direction: column;
	}
}
</style>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
<script type="text/javascript" src="http://code.jquery.com/jquery.min.js"></script>
<script type="text/javascript" src="<%=cp %>/js/jquery-ui.js"></script>
</head>
<body>
<%-- <div>
	<c:import url="TestMenu.jsp"></c:import>
</div> --%>
	<div class="container">

		<!-- 페이지 헤더 -->
		<div class="page-header">
			<h1>📋 구직 매칭 내역</h1>
			<p>내가 매칭된 공고의 진행 상황을 확인하세요</p>
		</div>

		<!-- 통계 카드 -->
		<div class="stats-grid">
			<div class="stat-card">
				<div class="stat-label">전체 매칭</div>
				<div class="stat-value">12건</div>
			</div>
			<div class="stat-card">
				<div class="stat-label">진행중</div>
				<div class="stat-value">1건</div>
			</div>
			<div class="stat-card">
				<div class="stat-label">완료</div>
				<div class="stat-value">10건</div>
			</div>
			<div class="stat-card">
				<div class="stat-label">출석률</div>
				<div class="stat-value">95%</div>
			</div>
		</div>
		
		<!-- 탭 메뉴 -->
		<div class="tab-menu">
			<button class="tab-item active">전체</button>
			<button class="tab-item">진행중</button>
			<button class="tab-item">마감</button>
		</div>

		<!-- 매칭 리스트 -->
		<div class="job-list">
			
			<!-- 진행중 매칭 -->
			<div class="job-card matched">
				<div class="match-success">
					<div class="icon">🎯</div>
					<div class="text">
						<div class="title">진행중인 매칭</div>
						<div class="description">
							업무일이 다가오고 있습니다. 시간과 장소를 확인해주세요!
						</div>
					</div>
				</div>

				<div class="job-header">
					<img src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=200&h=200&fit=crop" 
						 alt="카페" class="job-profile">
					<div class="job-info">
						<div class="job-badges">
							<span class="badge status progress">⏰ 진행중</span>
							<span class="badge type">🏪 매장</span>
						</div>
						<h3 class="job-title">주말 카페 바리스타</h3>
						<div class="job-store">스타벅스 강남점</div>
					</div>
				</div>

				<div class="job-details">
					<div class="detail-item">
						<div class="detail-icon">📍</div>
						<div class="detail-content">
							<div class="detail-label">근무지</div>
							<div class="detail-value">서울 강남구 역삼동</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">📅</div>
						<div class="detail-content">
							<div class="detail-label">근무일</div>
							<div class="detail-value">2025-11-15 (토)</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">⏰</div>
						<div class="detail-content">
							<div class="detail-label">근무시간</div>
							<div class="detail-value">09:00 - 18:00</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">💰</div>
						<div class="detail-content">
							<div class="detail-label">급여</div>
							<div class="detail-value">시급 12,000원</div>
						</div>
					</div>
				</div>

				<div class="contact-info">
					<div class="contact-info-row">
						<span class="info-label">매칭 확정일</span>
						<span class="info-value">2025-11-09 10:15</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">담당자 연락처</span>
						<span class="info-value highlight">010-1234-5678</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">매장 주소</span>
						<span class="info-value">서울시 강남구 역삼동 123-45</span>
					</div>
				</div>

				<div class="other-workers">
					<div class="other-workers-title">👥 함께 일하는 동료 (2명)</div>
					<div class="workers-list">
						<div class="worker-item">김○○</div>
						<div class="worker-item">이○○</div>
					</div>
				</div>

				<div class="job-actions">
					<button class="btn btn-view">상세보기</button>
				</div>
			</div>

			<!-- 완료된 매칭 1 (출석) -->
			<div class="job-card">
				<div class="job-header">
					<img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=200&h=200&fit=crop" 
						 alt="레스토랑" class="job-profile">
					<div class="job-info">
						<div class="job-badges">
							<span class="badge status closed">✓ 완료</span>
							<span class="badge attendance">출석</span>
							<span class="badge type">🏪 매장</span>
						</div>
						<h3 class="job-title">저녁 시간대 홀 서빙</h3>
						<div class="job-store">이탈리안 레스토랑 강남본점</div>
					</div>
				</div>

				<div class="job-details">
					<div class="detail-item">
						<div class="detail-icon">📍</div>
						<div class="detail-content">
							<div class="detail-label">근무지</div>
							<div class="detail-value">서울 강남구 논현동</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">📅</div>
						<div class="detail-content">
							<div class="detail-label">근무일</div>
							<div class="detail-value">2025-11-05 (일)</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">⏰</div>
						<div class="detail-content">
							<div class="detail-label">근무시간</div>
							<div class="detail-value">17:00 - 23:00</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">💰</div>
						<div class="detail-content">
							<div class="detail-label">급여</div>
							<div class="detail-value">시급 15,000원</div>
						</div>
					</div>
				</div>

				<div class="contact-info">
					<div class="contact-info-row">
						<span class="info-label">출결 상태</span>
						<span class="info-value" style="color: #10b981;">✓ 출석</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">평가</span>
						<span class="info-value" style="color: #10b981;">👍 좋아요</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">완료일</span>
						<span class="info-value">2025-11-05</span>
					</div>
				</div>

				<div class="job-actions">
					<button class="btn btn-view">상세보기</button>
				</div>
			</div>

			<!-- 완료된 매칭 2 (출석) -->
			<div class="job-card">
				<div class="job-header">
					<img src="https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=200&h=200&fit=crop" 
						 alt="편의점" class="job-profile">
					<div class="job-info">
						<div class="job-badges">
							<span class="badge status closed">✓ 완료</span>
							<span class="badge attendance">출석</span>
							<span class="badge type">🏪 매장</span>
						</div>
						<h3 class="job-title">평일 야간 근무</h3>
						<div class="job-store">CU 편의점 역삼점</div>
					</div>
				</div>

				<div class="job-details">
					<div class="detail-item">
						<div class="detail-icon">📍</div>
						<div class="detail-content">
							<div class="detail-label">근무지</div>
							<div class="detail-value">서울 강남구 역삼동</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">📅</div>
						<div class="detail-content">
							<div class="detail-label">근무일</div>
							<div class="detail-value">2025-11-02 (목)</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">⏰</div>
						<div class="detail-content">
							<div class="detail-label">근무시간</div>
							<div class="detail-value">22:00 - 06:00</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">💰</div>
						<div class="detail-content">
							<div class="detail-label">급여</div>
							<div class="detail-value">시급 13,500원</div>
						</div>
					</div>
				</div>

				<div class="contact-info">
					<div class="contact-info-row">
						<span class="info-label">출결 상태</span>
						<span class="info-value" style="color: #10b981;">✓ 출석</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">평가</span>
						<span class="info-value" style="color: #10b981;">👍 좋아요</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">완료일</span>
						<span class="info-value">2025-11-02</span>
					</div>
				</div>

				<div class="job-actions">
					<button class="btn btn-view">상세보기</button>
				</div>
			</div>

			<!-- 완료된 매칭 3 (지각) -->
			<div class="job-card">
				<div class="job-header">
					<img src="https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=200&h=200&fit=crop" 
						 alt="베이커리" class="job-profile">
					<div class="job-info">
						<div class="job-badges">
							<span class="badge status closed">✓ 완료</span>
							<span class="badge attendance late">지각</span>
							<span class="badge type">🏪 매장</span>
						</div>
						<h3 class="job-title">주말 오픈 베이커리 스태프</h3>
						<div class="job-store">파리바게뜨 삼성점</div>
					</div>
				</div>

				<div class="job-details">
					<div class="detail-item">
						<div class="detail-icon">📍</div>
						<div class="detail-content">
							<div class="detail-label">근무지</div>
							<div class="detail-value">서울 강남구 삼성동</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">📅</div>
						<div class="detail-content">
							<div class="detail-label">근무일</div>
							<div class="detail-value">2025-10-28 (토)</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">⏰</div>
						<div class="detail-content">
							<div class="detail-label">근무시간</div>
							<div class="detail-value">06:00 - 14:00</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">💰</div>
						<div class="detail-content">
							<div class="detail-label">급여</div>
							<div class="detail-value">시급 11,000원</div>
						</div>
					</div>
				</div>

				<div class="contact-info">
					<div class="contact-info-row">
						<span class="info-label">출결 상태</span>
						<span class="info-value" style="color: #f59e0b;">⚠ 지각</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">평가</span>
						<span class="info-value" style="color: #6b7280;">👎 보통</span>
					</div>
					<div class="contact-info-row">
						<span class="info-label">완료일</span>
						<span class="info-value">2025-10-28</span>
					</div>
				</div>

				<div class="job-actions">
					<button class="btn btn-view">상세보기</button>
				</div>
			</div>

		</div>
	</div>

	<script>
		// 탭 전환
		document.querySelectorAll('.tab-item').forEach(tab => {
			tab.addEventListener('click', function() {
				document.querySelectorAll('.tab-item').forEach(t => t.classList.remove('active'));
				this.classList.add('active');
				
				const filter = this.textContent.trim();
				console.log('필터:', filter);
				// 실제로는 서버에서 필터링된 데이터를 가져와야 함