<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
	request.setCharacterEncoding("UTF-8");
String cp = request.getContextPath();
%>
<!-- 공고 검색 리스트 뷰페이지 -->
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>공고 찾기 - 대타</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Pretendard', -apple-system, BlinkMacSystemFont, system-ui,
		Roboto, sans-serif;
	background-color: #f8f9fa;
	color: #333;
	line-height: 1.6;
}

.container {
	max-width: 1200px;
	margin: 0 auto;
	padding: 20px;
}

/* 헤더 */
.page-header {
	background: white;
	padding: 30px;
	border-radius: 12px;
	margin-bottom: 30px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.page-header h1 {
	font-size: 28px;
	font-weight: 700;
	margin-bottom: 10px;
	color: #1a1a1a;
}

.page-header p {
	color: #666;
	font-size: 15px;
}

/* 검색 영역 */
.search-section {
	background: white;
	padding: 25px;
	border-radius: 12px;
	margin-bottom: 20px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.search-box {
	display: flex;
	gap: 10px;
	margin-bottom: 15px;
}

.search-input {
	flex: 1;
	padding: 14px 20px;
	border: 2px solid #e1e8ed;
	border-radius: 8px;
	font-size: 15px;
	transition: all 0.3s;
}

.search-input:focus {
	outline: none;
	border-color: #4a90e2;
	box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
}

.search-btn {
	padding: 14px 32px;
	background: #4a90e2;
	color: white;
	border: none;
	border-radius: 8px;
	font-size: 15px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s;
}

.search-btn:hover {
	background: #357abd;
	transform: translateY(-1px);
}

.search-hint {
	font-size: 13px;
	color: #999;
	margin-top: 8px;
}

/* 필터 영역 */
.filter-section {
	background: white;
	padding: 25px;
	border-radius: 12px;
	margin-bottom: 20px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.filter-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 20px;
}

.filter-header h3 {
	font-size: 18px;
	font-weight: 600;
	color: #1a1a1a;
}

.filter-reset {
	padding: 8px 16px;
	background: #f1f3f5;
	border: none;
	border-radius: 6px;
	font-size: 14px;
	cursor: pointer;
	transition: all 0.3s;
}

.filter-reset:hover {
	background: #e9ecef;
}

.filter-group {
	margin-bottom: 20px;
}

.filter-group:last-child {
	margin-bottom: 0;
}

.filter-label {
	display: block;
	font-size: 14px;
	font-weight: 600;
	color: #495057;
	margin-bottom: 10px;
}

.filter-select {
	width: 100%;
	padding: 12px 16px;
	border: 2px solid #e1e8ed;
	border-radius: 8px;
	font-size: 14px;
	background: white;
	cursor: pointer;
	transition: all 0.3s;
}

.filter-select:focus {
	outline: none;
	border-color: #4a90e2;
	box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
}

.filter-select:hover {
	border-color: #4a90e2;
}

.filter-input {
	width: 100%;
	padding: 12px 16px;
	border: 2px solid #e1e8ed;
	border-radius: 8px;
	font-size: 14px;
	transition: all 0.3s;
}

.filter-input:focus {
	outline: none;
	border-color: #4a90e2;
	box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
}

/* 결과 헤더 */
.result-header {
	background: white;
	padding: 20px 25px;
	border-radius: 12px;
	margin-bottom: 20px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.result-count {
	font-size: 16px;
	color: #495057;
}

.result-count strong {
	color: #4a90e2;
	font-weight: 700;
}

.sort-options {
	display: flex;
	gap: 10px;
}

.sort-btn {
	padding: 8px 16px;
	background: #f8f9fa;
	border: 2px solid #e1e8ed;
	border-radius: 6px;
	font-size: 14px;
	cursor: pointer;
	transition: all 0.3s;
}

.sort-btn:hover {
	border-color: #4a90e2;
	color: #4a90e2;
}

.sort-btn.active {
	background: #4a90e2;
	color: white;
	border-color: #4a90e2;
}

/* 공고 리스트 컨테이너 */
.job-list-container {
	background: white;
	border-radius: 12px;
	padding: 20px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
	margin-bottom: 20px;
}

/* 공고 리스트 (스크롤 가능) */
.job-list {
	max-height: 800px;
	overflow-y: auto;
	padding-right: 10px;
}

/* 스크롤바 스타일 */
.job-list::-webkit-scrollbar {
	width: 8px;
}

.job-list::-webkit-scrollbar-track {
	background: #f1f3f5;
	border-radius: 4px;
}

.job-list::-webkit-scrollbar-thumb {
	background: #adb5bd;
	border-radius: 4px;
}

.job-list::-webkit-scrollbar-thumb:hover {
	background: #868e96;
}

.job-card {
	background: #f8f9fa;
	border-radius: 12px;
	padding: 24px;
	margin-bottom: 15px;
	transition: all 0.3s;
	cursor: pointer;
	border: 2px solid transparent;
}

.job-card:last-child {
	margin-bottom: 0;
}

.job-card:hover {
	transform: translateX(5px);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	border-color: #4a90e2;
	background: white;
}

.job-card-header {
	display: flex;
	gap: 15px;
	margin-bottom: 16px;
}

.job-profile-img {
	width: 60px;
	height: 60px;
	border-radius: 10px;
	object-fit: cover;
	background: #e9ecef;
}

.job-header-info {
	flex: 1;
}

.job-type-badge {
	display: inline-block;
	padding: 4px 12px;
	background: #e7f5ff;
	color: #1971c2;
	border-radius: 4px;
	font-size: 12px;
	font-weight: 600;
	margin-bottom: 6px;
}

.job-type-badge.personal {
	background: #fff3bf;
	color: #f08c00;
}

.job-store-name {
	font-size: 18px;
	font-weight: 700;
	color: #1a1a1a;
	margin-bottom: 4px;
}

.job-title {
	font-size: 20px;
	font-weight: 700;
	color: #1a1a1a;
	margin-bottom: 12px;
}

.job-description {
	color: #666;
	font-size: 15px;
	line-height: 1.6;
	margin-bottom: 16px;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.job-details {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 12px;
	margin-bottom: 16px;
}

.job-detail-item {
	display: flex;
	align-items: center;
	gap: 8px;
	font-size: 14px;
	color: #495057;
}

.job-detail-item .icon {
	color: #4a90e2;
	font-weight: 600;
}

.job-footer {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-top: 16px;
	border-top: 1px solid #e9ecef;
}

.job-salary {
	font-size: 22px;
	font-weight: 700;
	color: #4a90e2;
}

.job-date {
	font-size: 13px;
	color: #868e96;
}

/* 페이지네이션 */
.pagination {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 5px;
	padding: 30px 20px;
}

.page-btn {
	min-width: 40px;
	height: 40px;
	padding: 0 12px;
	border: 2px solid #e1e8ed;
	background: white;
	border-radius: 8px;
	font-size: 14px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s;
	color: #495057;
}

.page-btn
:hover
:not
 
(
:disabled
 
)
:not
 
(
.active
 
)
{
border-color
:
 
#4a90e2
;

	
color
:
 
#4a90e2
;

	
background
:
 
#f0f7ff
;


}
.page-btn.active {
	background: #4a90e2;
	color: white;
	border-color: #4a90e2;
}

.page-btn:disabled {
	opacity: 0.4;
	cursor: not-allowed;
}

.page-btn.arrow {
	font-size: 18px;
}

.page-ellipsis {
	padding: 0 8px;
	color: #868e96;
	font-weight: 600;
}

/* 빈 결과 */
.empty-result {
	padding: 60px 20px;
	text-align: center;
}

.empty-result .icon {
	font-size: 64px;
	color: #dee2e6;
	margin-bottom: 20px;
}

.empty-result h3 {
	font-size: 20px;
	color: #495057;
	margin-bottom: 10px;
}

.empty-result p {
	color: #868e96;
	font-size: 15px;
}

/* 반응형 */
@media ( max-width : 768px) {
	.container {
		padding: 15px;
	}
	.page-header {
		padding: 20px;
	}
	.page-header h1 {
		font-size: 24px;
	}
	.search-box {
		flex-direction: column;
	}
	.result-header {
		flex-direction: column;
		gap: 15px;
		align-items: flex-start;
	}
	.job-details {
		grid-template-columns: 1fr;
	}
	.job-footer {
		flex-direction: column;
		align-items: flex-start;
		gap: 10px;
	}
	.pagination {
		gap: 3px;
		flex-wrap: wrap;
	}
	.page-btn {
		min-width: 36px;
		height: 36px;
		font-size: 13px;
	}
	.job-list {
		max-height: 600px;
	}
}
</style>
<script type="text/javascript"
	src="http://code.jquery.com/jquery.min.js"></script>
<script type="text/javascript" src="<%=cp%>/js/jquery-ui.js"></script>
<script type="text/javascript">
	function moveToStoreDetailed(storeReqId,createdAt)
	{
		//alert("dfafad");
		window.location.href = 'storerequestdetailed.do?store_req_id='+storeReqId +'&created_at=' + createdAt;
	}
	
	function moveToPersonRequestDetailed(personReqId, pcreatedAt)
	{
		//alert("fd");
		window.location.href = 'personrequestdetailed.do?person_req_id='+personReqId +'&pcreated_at=' + pcreatedAt;
	}
	 function goPage(page) {
	        const params = new URLSearchParams(window.location.search);
	        params.set('page', page); // page 파라미터 추가
	        window.location.href = window.location.pathname + '?' + params.toString();
	    }



</script>
</head>
<%@ page import="java.util.*"%>
<%@ page import="java.util.HashMap"%>
<body>
	<div>
		<c:import url="TopMenu.jsp"></c:import>
	</div>
	<div class="container">
		<!-- 페이지 헤더 -->
		<div class="page-header">
			<h1>공고 찾기</h1>
			<p>원하는 조건의 대체 인력 공고를 찾아보세요</p>
		</div>

		<!-- 검색 영역 -->
		<div class="search-section">
			<form action="requestlist.do" method="get">
				<div class="search-box">
					<input type="text" name="keyword" class="search-input"
						placeholder="제목,분야 ,매장명,으로 검색" value="${param.keyword}">
					<button type="submit" class="search-btn">검색</button>
				</div>
				<p class="search-hint">💡 예: 카페 바리스타, 서빙, 편의점 등</p>
			</form>
		</div>

		<!-- 필터 영역 -->
	
		<div class="filter-section">
		<form id="filterForm" action="/job/search" method="get">
			<div class="filter-header">
				<h3>상세 필터</h3>
				<button type="reset" class="filter-reset" onclick="resetFilters()">
					초기화</button>
			</div>

			
				<!-- 지역 필터 -->
				<div class="filter-group">
					<label class="filter-label">지역(시)</label> <select name="region"
						class="filter-select" onchange="submitFilterForm()">
						<option value="">전체</option>
						<c:forEach var="region" items="${list}">
							<option value="${region.regionCode}">${region.regionName}</option>
						</c:forEach>
					</select>
				</div>

				<div class="filter-group">
					<label class="filter-label">지역(구)</label> <select name="region"
						class="filter-select" onchange="submitFilterForm()">
						<option value="">전체</option>
						<c:forEach var="guList" items="${guList}">
							<option value="${guList.regionCode}">${guList.regionName}</option>
						</c:forEach>
					</select>
				</div>

				<!-- 매장 유형 필터 -->
				<div class="filter-group">
					<label class="filter-label">매장 유형</label> <select name="storeType"
						class="filter-select" onchange="submitFilterForm()">
						<option value="">전체</option>
						<c:forEach var="storeList" items="${storeList }">
							<option value="${storeList.store_tcode }">${storeList.store_tname}</option>
						</c:forEach>
					</select>
				</div>

				<!-- 날짜 필터 -->
				<div class="filter-group">
					<label class="filter-label">업무 날짜</label> <input type="date"
						name="workDate" class="filter-input" value="${request.work_at}"
						onchange="submitFilterForm()">
				</div>
			</form>
		</div>



		<!-- 결과 헤더 -->
		<div class="result-header">
			<div class="result-count">
				총 <strong>${stCount + personRequestCount } </strong>개의 공고
			</div>
		</div>

		<div class="job-list-container">
			<c:forEach var="req" items="${requestList }">
				<div class="job-card"  onclick="moveToStoreDetailed('${req.store_req_id}', '${req.created_at}')">
					<div class="job-card-header">
						${req.store_photo}
						<div class="job-header-info">
							<span class="job-type-badge personal">매장</span>
							<div class="job-store-name">${req.store_name }</div>
						</div>

					</div>


					<h3 class="job-title">${req.title }</h3>
					<p class="job-description">${req.field_name }</p>
					<div class="job-details">
						<div class="job-detail-item">
							<span>📍</span>${req.parent_region_name} ${req.child_region_name }
						</div>
						<div class="job-detail-item">
							<span>🏪</span>${req.store_tname }
						</div>
						<div class="job-detail-item">
							<span>📅</span>${req.work_at }
						</div>
						<div class="job-detail-item">
							<span>⏰</span>${req.start_at } ~ ${req.end_at }
						</div>
					</div>
					<div class="job-footer">
						<div class="job-salary">${req.wage_tname }${req.wage_amount }원</div>
						<div class="job-date">등록일: ${req.created_at }</div>
					</div>
				</div>
			</c:forEach>


			<c:forEach var="prl" items="${personRequestList }">
				<div class="job-card" onclick="moveToPersonRequestDetailed('${prl.person_req_id}', '${prl.pcreated_at}')">
					<div class="job-card-header">
						${prl.profile_image}
						<div class="job-header-info">
							<span class="job-type-badge personal">개인</span>
							<%-- <div class="job-store-name">${req.store_name }</div> --%>
						</div>

					</div>


					<h3 class="job-title">${prl.ptitle }</h3>
					<%-- <p class="job-description">${prl.field_name }</p> --%>
					<div class="job-details">
						<div class="job-detail-item">
							<span>📍</span>${prl.pparent_region_name} ${prl.pchild_region_name }
						</div>
						
 						<div class="job-detail-item">
							<%--  <span>🏪</span>${req.store_tname }  --%>
						</div> 
						
						<div class="job-detail-item">
							<span>📅</span>${prl.pwork_at }
						</div>
						<div class="job-detail-item">
							<span>⏰</span>${prl.pstart_at } ~ ${prl.pend_at }
						</div>
					</div>
					<div class="job-footer">
						<div class="job-salary">${prl.pwage_tname }${prl.pwage_amount }원</div>
						<div class="job-date">등록일: ${prl.pcreated_at }</div>
					</div>
				</div>
			</c:forEach>
		</div>
		
		<!-- 페이지네이션 -->
<div class="pagination">
    <c:if test="${currentPage > 1}">
        <button class="page-btn arrow" onclick="goPage(${currentPage - 1})">&laquo;</button>
    </c:if>

    <c:forEach begin="1" end="${totalPage}" var="i">
        <button class="page-btn ${i == currentPage ? 'active' : ''}" onclick="goPage(${i})">${i}</button>
    </c:forEach>

    <c:if test="${currentPage < totalPage}">
        <button class="page-btn arrow" onclick="goPage(${currentPage + 1})">&raquo;</button>
    </c:if>
</div>
		
</body>
</html>