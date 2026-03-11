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
<title>구직 매칭 페이지</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/matching.css">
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
<c:import url="TopMenu.jsp"/>

</head>
<body>
<div class="mypage-wrapper">
<jsp:include page="Matching_Sidebar.jsp"/>

<div class="inquiry-container">
		<h1 class="inquiry-title">구직 매칭</h1>
		<div class="job-card matched">
		<c:if test="${empty listWorker}">
				<div class="match-success">
					<div class="icon">🎯</div>
					<div class="text">
						<div class="title">진행중인 매칭</div>
						<div class="description">
							현재 진행중인 매칭이 없습니다!
						</div>
					</div>
				</div>
		</c:if>
		<c:if test="${not empty listWorker}">
			<div class="match-success">
					<div class="icon">🎯</div>
						<div class="text">
							<div class="title">진행중인 매칭</div>
							<div class="description">
								업무일이 다가오고 있습니다. 시간과 장소를 확인해주세요!
						</div>
					</div>
			</div>
		</c:if>
		<c:forEach var="matchingList" items="${listWorker}" >

				<div class="job-header">
					<img src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=200&h=200&fit=crop" 
						 alt="카페" class="job-profile">
					<div class="job-info">
						<div class="job-badges">
							<span class="badge status progress">⏰ 진행중</span>
							<c:if test="${matchingList.source == 'STORE'}">
								<span class="badge type">🏪 매장</span>						
							</c:if>
							<c:if test="${matchingList.source == 'PERSON'}">
								<span class="badge type">🧑 개인</span>
							</c:if>
						</div>
						<h3 class="job-title">${matchingList.title }</h3>
						<c:if test="${matchingList.source == 'STORE'}">
							<div class="job-store">${matchingList.storename}</div>
						</c:if>
					</div>
				</div>

				<div class="job-details">
					<div class="detail-item">
						<div class="detail-icon">📍</div>
						<div class="detail-content">
							<div class="detail-label">근무지</div>
							<div class="detail-value">${matchingList.address}</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">📅</div>
						<div class="detail-content">
							<div class="detail-label">근무일</div>
							<div class="detail-value"><fmt:formatDate value="${matchingList.workAt }" pattern="yyyy-MM-dd"/></div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">⏰</div>
						<div class="detail-content">
							<div class="detail-label">근무시간</div>
							<div class="detail-value"><fmt:formatDate value="${matchingList.startAt }" pattern="HH:mm"/> - <fmt:formatDate value="${matchingList.endAt }" pattern="HH:mm"/></div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">💰</div>
						<div class="detail-content">
							<div class="detail-label">급여</div>
							<div class="detail-value">시급 ${matchingList.wageAmount }원</div>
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
						<span class="info-value">${matchingList.address}</span>
					</div>
				</div>

				

				<div class="job-actions">
					<button class="btn btn-view">상세보기</button>
				</div>
				</c:forEach>
			</div>


	<div class="job-list">
	<c:forEach var="matching" items="${listWorkerDone}" >
		
		
	
	
		<div class="job-card">
				<div class="job-header">
					<img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=200&h=200&fit=crop" 
						 alt="레스토랑" class="job-profile">
					<div class="job-info">
						<div class="job-badges">
							<c:if test="${matching.att == null}">
								<span class="badge status notyet">평가 전</span>
							</c:if>
							<c:if test="${matching.att != null}">
								<span class="badge status closed">✓ 완료</span>
							</c:if>
							<c:choose>
								<c:when test="${matching.att == '출석'}">
									<span class="badge attendance">출석</span>						
								</c:when>
								<c:when test="${matching.att == '지각'}">
									<span class="badge attendance late">지각</span>						
								</c:when>
								<c:when test="${matching.att == '결석'}">
									<span class="badge attendance absent">결석</span>						
								</c:when>
							</c:choose>
						
						<c:if test="${matching.source == 'STORE'}">
							<span class="badge type">🏪 매장</span>						
						</c:if>
						<c:if test="${matching.source == 'PERSON'}">
							<span class="badge type">🧑 개인</span>
						</c:if>
						
						</div>
						<h3 class="job-title">${matching.title }</h3>
						<c:if test="${matching.source == 'STORE'}">
							<div class="job-store">${matching.storename}</div>
						</c:if>
					</div>
				</div>

				<div class="job-details">
					<div class="detail-item">
						<div class="detail-icon">📍</div>
						<div class="detail-content">
							<div class="detail-label">근무지</div>
							<div class="detail-value">${matching.address }</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">📅</div>
						<div class="detail-content">
							<div class="detail-label">근무일</div>
							<div class="detail-value"><fmt:formatDate value="${matching.workAt }" pattern="yyyy-MM-dd"/>
					 	</div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">⏰</div>
						<div class="detail-content">
							<div class="detail-label">근무시간</div>
							<div class="detail-value"><fmt:formatDate value="${matching.startAt }" pattern="HH:mm"/> - <fmt:formatDate value="${matching.endAt }" pattern="HH:mm"/></div>
						</div>
					</div>
					<div class="detail-item">
						<div class="detail-icon">💰</div>
						<div class="detail-content">
							<div class="detail-label">급여</div>
							<div class="detail-value">시급 ${matching.wageAmount }원</div>
						</div>
					</div>
				</div>

				<div class="contact-info">
					<div class="contact-info-row">
						<span class="info-label">출결 상태</span>
						<c:choose>
							<c:when test="${matching.att == '출석'}">
								<span class="info-value" style="color: #10b981;">✓ 출석</span>
							</c:when>
							<c:when test="${matching.att == '지각'}">
								<span class="info-value" style="color: #f59e0b;">⚠ 지각</span>		
							</c:when>
							<c:when test="${matching.att == '결석'}">
								<span class="info-value" style="color: #ff0000;">X 결석</span>						
							</c:when>
							<c:otherwise>
								<span class="info-value" style="color: #f59e0b;">평가 전</span>										
							</c:otherwise>
						</c:choose>
						
						
					</div>
					<div class="contact-info-row">
						<span class="info-label">평가</span>
						<c:if test="${matching.review == 0}">
							<span class="info-value" style="color: #10b981;">👍 좋아요</span>
						</c:if>
						<c:if test="${matching.review == 1}">
							<span class="info-value" style="color: #6b7280;">👎 싫어요</span>
						</c:if>
						<c:if test="${matching.review == null}">
							<span class="info-value" style="color: #f59e0b;">평가 전</span>										
						</c:if>
						
					</div>
					<div class="contact-info-row">
						<span class="info-label">완료일</span>
						<span class="info-value"><fmt:formatDate value="${matching.confirmedAt}" pattern="yyyy-MM-dd"/></span>
					</div>
				</div>

				<div class="job-actions">
					<button class="btn btn-view">상세보기</button>
				</div>
			</div>
	</c:forEach>
	</div>
	</div>
</div>
</body>
</html>