<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <title>의뢰 상세</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Pretendard', -apple-system, BlinkMacSystemFont, system-ui, Roboto, sans-serif;
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
        }

        /* 뒤로가기 버튼 */
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: white;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            color: #495057;
            cursor: pointer;
            transition: all 0.3s;
            margin-bottom: 20px;
        }

        .back-btn:hover {
            border-color: #4a90e2;
            color: #4a90e2;
        }

        /* 메인 카드 */
        .detail-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.1);
            overflow: hidden;
            margin-bottom: 20px;
        }

        /* 헤더 영역 */
        .detail-header {
            padding: 30px;
            border-bottom: 1px solid #e9ecef;
        }

        .header-top {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .profile-img {
            width: 80px;
            height: 80px;
            border-radius: 12px;
            object-fit: cover;
            background: #e9ecef;
        }

        .header-info {
            flex: 1;
        }

        .job-badges {
            display: flex;
            gap: 8px;
            margin-bottom: 10px;
        }

        .badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
        }

        .badge.type {
            background: #e7f5ff;
            color: #1971c2;
        }

        .badge.type.personal {
            background: #fff3bf;
            color: #f08c00;
        }

        .badge.contract {
            background: #d3f9d8;
            color: #2b8a3e;
        }

        .store-name {
            font-size: 20px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 6px;
        }

        .job-meta {
            display: flex;
            gap: 15px;
            font-size: 14px;
            color: #868e96;
        }

        .job-meta span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .job-title {
            font-size: 28px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 16px;
        }

        .job-stats {
            display: flex;
            gap: 20px;
            padding: 16px;
            background: #f8f9fa;
            border-radius: 10px;
        }

        .stat-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #495057;
        }

        .stat-item .icon {
            font-size: 18px;
        }

        /* 급여 영역 */
        .salary-section {
            padding: 24px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .salary-label {
            font-size: 14px;
            opacity: 0.9;
            margin-bottom: 8px;
        }

        .salary-amount {
            font-size: 36px;
            font-weight: 700;
            letter-spacing: -1px;
        }

        /* 상세 정보 */
        .detail-body {
            padding: 30px;
        }

        .info-section {
            margin-bottom: 32px;
        }

        .info-section:last-child {
            margin-bottom: 0;
        }

        .section-title {
            font-size: 18px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-title .icon {
            font-size: 20px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 16px;
        }

        .info-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 16px;
            background: #f8f9fa;
            border-radius: 10px;
            transition: all 0.3s;
        }

        .info-item:hover {
            background: #e9ecef;
        }

        .info-icon {
            font-size: 20px;
            margin-top: 2px;
        }

        .info-content {
            flex: 1;
        }

        .info-label {
            font-size: 13px;
            color: #868e96;
            margin-bottom: 4px;
        }

        .info-value {
            font-size: 15px;
            font-weight: 600;
            color: #1a1a1a;
        }

        /* 업무 내용 */
        .description-box {
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            font-size: 15px;
            line-height: 1.8;
            color: #495057;
            white-space: pre-wrap;
        }

        /* 필수 사항 */
        .requirements-list {
            list-style: none;
            padding: 0;
        }

        .requirements-list li {
            padding: 12px 16px;
            background: #f8f9fa;
            border-radius: 8px;
            margin-bottom: 8px;
            font-size: 14px;
            color: #495057;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .requirements-list li:before {
            content: "✓";
            display: inline-block;
            width: 24px;
            height: 24px;
            background: #4a90e2;
            color: white;
            border-radius: 50%;
            text-align: center;
            line-height: 24px;
            font-weight: 700;
        }

        /* 지원자 정보 */
        .applicant-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }

        .applicant-count {
            font-size: 16px;
            color: #495057;
        }

        .applicant-count strong {
            font-size: 24px;
            color: #4a90e2;
            font-weight: 700;
        }

        .view-applicants-btn {
            padding: 10px 20px;
            background: white;
            border: 2px solid #4a90e2;
            color: #4a90e2;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .view-applicants-btn:hover {
            background: #4a90e2;
            color: white;
        }

        /* 액션 버튼 영역 */
        .action-section {
            position: sticky;
            bottom: 0;
            background: white;
            padding: 20px 30px;
            border-top: 1px solid #e9ecef;
            display: flex;
            gap: 12px;
        }

        .btn {
            flex: 1;
            padding: 16px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-primary {
            background: #4a90e2;
            color: white;
        }

        .btn-primary:hover {
            background: #357abd;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.3);
        }

        .btn-primary:disabled {
            background: #adb5bd;
            cursor: not-allowed;
            transform: none;
        }

        .btn-secondary {
            background: #f8f9fa;
            color: #495057;
            border: 2px solid #e1e8ed;
        }

        .btn-secondary:hover {
            background: #e9ecef;
        }

        .btn-danger {
            background: #ff6b6b;
            color: white;
        }

        .btn-danger:hover {
            background: #fa5252;
        }

        /* 신고 버튼 */
        .report-btn {
            position: absolute;
            top: 30px;
            right: 30px;
            padding: 8px 16px;
            background: white;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 13px;
            color: #868e96;
            cursor: pointer;
            transition: all 0.3s;
        }

        .report-btn:hover {
            border-color: #ff6b6b;
            color: #ff6b6b;
        }

        /* 마감 오버레이 */
        .closed-overlay {
            position: relative;
        }

        .closed-badge {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(0, 0, 0, 0.8);
            color: white;
            padding: 16px 32px;
            border-radius: 12px;
            font-size: 20px;
            font-weight: 700;
            z-index: 10;
        }

        .closed-overlay:after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255, 255, 255, 0.7);
            z-index: 5;
        }

        /* 모달 */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }

        .modal.active {
            display: flex;
        }

        .modal-content {
            background: white;
            border-radius: 16px;
            padding: 30px;
            max-width: 500px;
            width: 90%;
            max-height: 80vh;
            overflow-y: auto;
        }

        .modal-header {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 20px;
            color: #1a1a1a;
        }

        .modal-body {
            font-size: 15px;
            color: #495057;
            line-height: 1.8;
            margin-bottom: 24px;
        }

        .modal-footer {
            display: flex;
            gap: 10px;
        }

        /* 반응형 */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .detail-header {
                padding: 20px;
            }

            .header-top {
                flex-direction: column;
            }

            .job-title {
                font-size: 24px;
            }

            .salary-amount {
                font-size: 28px;
            }

            .detail-body {
                padding: 20px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .action-section {
                flex-direction: column;
            }

            .report-btn {
                position: static;
                width: 100%;
                margin-top: 10px;
            }

            .job-stats {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
<script type="text/javascript" src="http://code.jquery.com/jquery.min.js"></script>
<script type="text/javascript" src="<%=cp %>/js/jquery-ui.js"></script>
</head>
<body>
<div>
	<c:import url="TopMenu.jsp"></c:import>
</div>
    <div class="container">
        <!-- 뒤로가기 -->
        <button class="back-btn" onclick="history.back()">
            ← 목록으로
        </button>

            <!-- 헤더 -->
            <div class="detail-header" style="position: relative;">
                <button class="report-btn" onclick="openReportModal()">
                    		🚨 신고하기
                </button>
			<c:forEach var="str" items="${storeDetailedList }">
                <div class="header-top">
                    <img src="${str.store_photo != null ? str.store_photo : '/images/default-profile.png'}" 
                         alt="프로필" class="profile-img">
                    
                    <div class="header-info">
                        <div class="job-badges">
                            <span class="badge type">
                                	${str.store_tname }
                            </span>
                        </div>
                        <h2 class="store-name">${str.store_name }</h2>
                        <div class="job-meta">
                            <span>
                                	📅 ${str.created_at }
                            </span>
                        </div>
                    </div>
                </div>

                <h1 class="job-title">${str.title }</h1>

                <div class="job-stats">
                    <div class="stat-item">
                        <span class="icon">👥</span>
                        <span>지원자 <strong>1명</strong></span>
                    </div>
                    <div class="stat-item">
                        <span class="icon">👤</span>
                        <span>모집인원 <strong>3명</strong></span>
                    </div>
                </div>
            </div>

            <!-- 급여 -->
            <div class="salary-section">
                <div class="salary-label">${str.wage_tname }</div>
                <div class="salary-amount">${str.wage_amount }</div>
            </div>

            <!-- 상세 정보 -->
            <div class="detail-body">
                <!-- 기본 정보 -->
                <div class="info-section">
                    <h3 class="section-title">
                        <span class="icon">📋</span>
                        		기본 정보
                    </h3>
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-icon">📍</span>
                            <div class="info-content">
                                <div class="info-label">근무 장소</div>
                                <div class="info-value">${str.zip_code } ${str.basic_address } ${str.detailed_address }</div>
                            </div>
                        </div>
                        <div class="info-item">
                            <span class="info-icon">🏪</span>
                            <div class="info-content">
                                <div class="info-label">매장 유형</div>
                                <div class="info-value">${str.store_tname }</div>
                            </div>
                        </div>
                        <div class="info-item">
                            <span class="info-icon">📅</span>
                            <div class="info-content">
                                <div class="info-label">근무 날짜</div>
                                <div class="info-value">${str.work_at }</div>
                            </div>
                        </div>
                        <div class="info-item">
                            <span class="info-icon">⏰</span>
                            <div class="info-content">
                                <div class="info-label">근무 시간</div>
                                <div class="info-value">${str.start_at } ~ ${str.end_at }</div>
                            </div>
                        </div>
                        <div class="info-item">
                            <span class="info-icon">📞</span>
                            <div class="info-content">
                                <div class="info-label">${str.store_tel }</div>
                                <div class="info-value">
                                    <c:choose>
                                        <c:when test="${isMatched}">
                                           010-5665-2784
                                        </c:when>
                                        <c:otherwise>
                                            ${job.maskedPhone}
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                        <div class="info-item">
                            <span class="info-icon">👥</span>
                            <div class="info-content">
                                <div class="info-label">모집 인원</div>
                                <div class="info-value">3명</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 업무 내용 -->
                <div class="info-section">
                    <h3 class="section-title">
                        <span class="icon">📝</span>
                        	업무 내용
                    </h3>
                    <div class="description-box">
                       		${str.content }
                    </div>
                    
                    <h3 class="section-title">
                        <span class="icon">📝</span>
                        	 필수사항
                    </h3>
                    <div class="description-box">
                       		${str.required }
                    </div>
                       
                </div>
      </c:forEach>



              

            <!-- 액션 버튼 -->
            <div class="action-section">
                <c:choose>
                    <%-- 본인이 올린 공고 --%>
                    <c:when test="${isOwner}">
                        <button class="btn btn-secondary" onclick="location.href='/job/edit?id=${job.id}'">
                            수정하기
                        </button>
                        <button class="btn btn-danger" onclick="confirmDelete()">
                            삭제하기
                        </button>
                    </c:when>
                    
                    <%-- 일반 사용자 --%>
                    <c:otherwise>
                        <c:choose>
                            <%-- 이미 신청한 경우 --%>
                            <c:when test="${hasApplied}">
                                <button class="btn btn-secondary" disabled>
                                    신청 완료
                                </button>
                                <button class="btn btn-danger" onclick="cancelApplication()">
                                    신청 취소
                                </button>
                            </c:when>
                            
                            <%-- 매칭된 경우 --%>
                            <c:when test="${isMatched}">
                                <button class="btn btn-primary" disabled>
                                    매칭 완료
                                </button>
                            </c:when>
                            
                            <%-- 신청 가능한 경우 --%>
                            <c:otherwise>
                                <button class="btn btn-primary" 
                                        onclick="applyJob()"
                                        ${job.status == 'closed' ? 'disabled' : ''}>
                                    ${job.status == 'closed' ? '마감된 공고' : '지원하기'}
                                </button>
                            </c:otherwise>
                        </c:choose>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>


  


</body>
</html>