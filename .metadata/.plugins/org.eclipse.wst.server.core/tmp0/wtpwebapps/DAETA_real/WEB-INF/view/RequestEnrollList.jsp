
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%
										request.setCharacterEncoding("UTF-8");
										String cp = request.getContextPath();
									%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>공고 등록 내역 - 대타</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Pretendard', -apple-system, BlinkMacSystemFont, system-ui,
		Roboto, sans-serif;
	background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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
	background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
}

/* 액션 헤더 */
.action-header {
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(10px);
	padding: 20px 28px;
	border-radius: 16px;
	margin-bottom: 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.tab-menu {
	display: flex;
	gap: 10px;
}

.tab-item {
	padding: 10px 20px;
	background: transparent;
	border: none;
	border-radius: 8px;
	font-size: 15px;
	font-weight: 700;
	color: #6b7280;
	cursor: pointer;
	transition: all 0.3s;
}

.tab-item:hover {
	background: rgba(240, 147, 251, 0.1);
	color: #f093fb;
}

.tab-item.active {
	background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
	color: white;
	box-shadow: 0 4px 16px rgba(240, 147, 251, 0.4);
}

.add-job-btn {
	padding: 12px 28px;
	background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	font-weight: 700;
	cursor: pointer;
	transition: all 0.3s;
	box-shadow: 0 4px 16px rgba(240, 147, 251, 0.3);
}

.add-job-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 24px rgba(240, 147, 251, 0.4);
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
	background: linear-gradient(180deg, #f093fb 0%, #f5576c 100%);
	opacity: 0;
	transition: opacity 0.3s;
}

.job-card:hover {
	border-color: rgba(240, 147, 251, 0.3);
	box-shadow: 0 12px 40px rgba(240, 147, 251, 0.2);
	transform: translateY(-4px);
}

.job-card:hover::before {
	opacity: 1;
}

.job-card.closed {
	opacity: 0.8;
	background: rgba(250, 250, 250, 0.95);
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
	background: linear-gradient(135deg, #fce7f3 0%, #fbcfe8 100%);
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

.badge.status.closed {
	background: #9ca3af;
	color: white;
}

.badge.type {
	background: rgba(240, 147, 251, 0.1);
	color: #f093fb;
	border: 2px solid rgba(240, 147, 251, 0.3);
}

.badge.contract {
	background: rgba(16, 185, 129, 0.1);
	color: #059669;
	border: 2px solid rgba(16, 185, 129, 0.3);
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
	background: rgba(240, 147, 251, 0.05);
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

/* 지원자 정보 */
.applicant-section {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 16px;
	margin-bottom: 20px;
}

.applicant-box {
	padding: 20px;
	background: linear-gradient(135deg, rgba(240, 147, 251, 0.08) 0%,
		rgba(245, 87, 108, 0.08) 100%);
	border-radius: 12px;
	border: 2px solid rgba(240, 147, 251, 0.2);
	cursor: pointer;
	transition: all 0.3s;
}

.applicant-box:hover {
	border-color: #f093fb;
	background: white;
	box-shadow: 0 4px 16px rgba(240, 147, 251, 0.2);
}

.applicant-label {
	font-size: 13px;
	color: #6b7280;
	margin-bottom: 8px;
	font-weight: 600;
}

.applicant-count {
	font-size: 28px;
	font-weight: 700;
	background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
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
	background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
	color: white;
	box-shadow: 0 4px 16px rgba(240, 147, 251, 0.3);
}

.btn-view:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 24px rgba(240, 147, 251, 0.4);
}

.btn-edit {
	background: white;
	color: #f093fb;
	border: 2px solid #f093fb;
}

.btn-edit:hover {
	background: rgba(240, 147, 251, 0.1);
}

.btn-delete {
	background: white;
	color: #ef4444;
	border: 2px solid #ef4444;
}

.btn-delete:hover {
	background: #fef2f2;
}

.btn-close {
	background: white;
	color: #f59e0b;
	border: 2px solid #f59e0b;
}

.btn-close:hover {
	background: #fffbeb;
}

.btn:disabled {
	opacity: 0.5;
	cursor: not-allowed;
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
	.action-header {
		flex-direction: column;
		gap: 16px;
		align-items: stretch;
	}
	.tab-menu {
		overflow-x: auto;
	}
	.job-header {
		flex-direction: column;
		align-items: center;
		text-align: center;
	}
	.job-details {
		grid-template-columns: 1fr;
	}
	.applicant-section {
		grid-template-columns: 1fr;
	}
	.job-actions {
		flex-wrap: wrap;
	}
}
</style>
<script type="text/javascript"
	src="http://code.jquery.com/jquery.min.js"></script>
<script type="text/javascript" src="<%=cp %>/js/jquery-ui.js"></script>
<script type="text/javascript">
document.addEventListener('DOMContentLoaded', function() {
    document.querySelectorAll('.tab-item').forEach(tab => {
        tab.addEventListener('click', function() {
            // 탭 active 처리
            document.querySelectorAll('.tab-item').forEach(t => t.classList.remove('active'));
            this.classList.add('active');

            const filter = this.textContent.trim(); // "전체", "진행중", "마감"

            // 공고 카드 필터링
            document.querySelectorAll('.job-card').forEach(card => {
                const statusBadge = card.querySelector('.badge.status');
                if (!statusBadge) return; // status badge가 없으면 skip

                const statusText = statusBadge.textContent.includes('마감') ? '마감' : '진행중';

                if (filter === '전체' || statusText === filter) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });
});

</script>
</head>
<body>
	<div>
		<c:import url="TopMenu.jsp"></c:import>
	</div>
	<div class="container">
		<!-- 페이지 헤더 -->
		<div class="page-header">
			<h1>📝 공고 등록 내역</h1>
			<p>내가 등록한 공고를 관리하고 지원자를 확인하세요</p>
		</div>

		<!-- 통계 카드 -->
		<div class="stats-grid">
			<div class="stat-card">
				<div class="stat-label">전체 공고</div>
				<div class="stat-value">${storeRequestCount + personRequestCount  }건</div>
			</div>
			<div class="stat-card">
				<div class="stat-label">진행중</div>
				<div class="stat-value">${processStoreRequestCount + personProcessingCount	}</div>
			</div>
			<div class="stat-card">
				<div class="stat-label">총 지원자</div>
				<div class="stat-value">${volunteer + personVolunteer}명</div>
			</div>
			<div class="stat-card">
				<div class="stat-label">매칭 성공</div>
				<div class="stat-value">${matchingCount + personMatchingCount}건</div>
			</div>
		</div>

		<!-- 액션 헤더 -->
		<div class="action-header">
			<div class="tab-menu">
				<button class="tab-item active">전체</button>
				<button class="tab-item">진행중</button>
				<button class="tab-item">마감</button>
			</div>
			<button class="add-job-btn" onclick="location.href='/job/register'">
				➕ 새 공고 등록</button>
		</div>

		<!-- 공고 리스트 -->
		<div class="job-list">

			<!-- 진행중 공고 1 -->
			<c:forEach items="${requestEnrollList }" var="re">
				<div class="job-card">
					<div class="job-header">
						<img
							src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=200&h=200&fit=crop"
							alt="카페" class="job-profile">
						<div class="job-info">
							<div class="job-badges">
								<span class="badge status ${re.status == '마감' ? 'closed' : ''}">
									${re.status == '마감' ? '⛔ 마감' : '🟢 진행중'} </span> <span
									class="badge type">🏪 매장</span> <span class="badge contract">📄
									계약서</span>
							</div>
							<h3 class="job-title">${re.title }</h3>
							<div class="job-store">${re.store_name }</div>
						</div>
					</div>

					<div class="job-details">
						<div class="detail-item">
							<div class="detail-icon">📍</div>
							<div class="detail-content">
								<div class="detail-label">근무지</div>
								<div class="detail-value">${re.parent_region_name }
									${re.child_region_name }</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">📅</div>
							<div class="detail-content">
								<div class="detail-label">근무일</div>
								<div class="detail-value">${re.work_at }</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">⏰</div>
							<div class="detail-content">
								<div class="detail-label">근무시간</div>
								<div class="detail-value">${re.start_at }-${re.end_at }</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">💰</div>
							<div class="detail-content">
								<div class="detail-label">급여</div>
								<div class="detail-value">${re.wage_tname }
									${re.wage_amount }원</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">👥</div>
							<div class="detail-content">
								<div class="detail-label">모집인원</div>
								<div class="detail-value">2명</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">📝</div>
							<div class="detail-content">
								<div class="detail-label">등록일</div>
								<div class="detail-value">${re.created_at }</div>
							</div>
						</div>
					</div>
					<%-- 		
									                <div class="applicant-section">
									                    <div class="applicant-box" onclick="showApplicants(1)">
									         <div class="applicant-label">지원자 수</div>
									                        <div class="applicant-count">${storeRequestVolunteer}명</div>               
									                    </div>
									                </div> --%>

					<div class="job-actions">
						<button class="btn btn-view" onclick="location.href='mystorerequestdetailed.do?storeReqId=${re.store_req_id}'">상세보기</button>
						<button class="btn btn-delete">삭제</button>
					</div>
				</div>
			</c:forEach>
			<!-- 진행중 공고 1 -->
			<c:forEach items="${personRequestlist }" var="pr">
				<div class="job-card">
					<div class="job-header">
						<img
							src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=200&h=200&fit=crop"
							alt="카페" class="job-profile">
						<div class="job-info">
							<div class="job-badges">
								<span class="badge status ${pr.status == '마감' ? 'closed' : ''}">
									${pr.status == '마감' ? '⛔ 마감' : '🟢 진행중'} </span> <span
									class="badge type">🏪 개인</span> <span class="badge contract">📄
									계약서</span>
							</div>
							<h3 class="job-title">${pr.title }</h3>
							<%-- <div class="job-store">${re.store_name }</div> --%>
						</div>
					</div>

					<div class="job-details">
						<div class="detail-item">
							<div class="detail-icon">📍</div>
							<div class="detail-content">
								<div class="detail-label">근무지</div>
								<div class="detail-value">${pr.parent_region_name }
									${pr.child_region_name }</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">📅</div>
							<div class="detail-content">
								<div class="detail-label">근무일</div>
								<div class="detail-value">${pr.work_at }</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">⏰</div>
							<div class="detail-content">
								<div class="detail-label">근무시간</div>
								<div class="detail-value">${pr.start_at }-${pr.end_at }</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">💰</div>
							<div class="detail-content">
								<div class="detail-label">급여</div>
								<div class="detail-value">${pr.wage_tname }
									${pr.wage_amount }원</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">👥</div>
							<div class="detail-content">
								<div class="detail-label">모집인원</div>
								<div class="detail-value">2명</div>
							</div>
						</div>
						<div class="detail-item">
							<div class="detail-icon">📝</div>
							<div class="detail-content">
								<div class="detail-label">등록일</div>
								<div class="detail-value">${pr.created_at }</div>
							</div>
						</div>
					</div>

					<div class="applicant-section">
						<%-- <div class="applicant-box" onclick="showApplicants(1)">
									                        <div class="applicant-label">지원자 수</div>
									                        <div class="applicant-count">${pr.applyCount }명</div>
									                    </div> --%>
					</div>

					<div class="job-actions">
						<button class="btn btn-view" onclick="location.href='mypersonrequestdetailed.do?personReqId=${pr.person_req_id}'">상세보기</button>
						<button class="btn btn-delete">삭제</button>
					</div>
				</div>
			</c:forEach>
		</div>
	</div>



	</div>
	</div>


</body>
</html>