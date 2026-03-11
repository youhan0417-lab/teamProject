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
<title>DAETA 홈페이지</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<style>
/* 홈페이지 전용 스타일 */
.home-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
}

/* 상단 영역 (공지 + 로그인) */
.top-section {
    display: grid;
    grid-template-columns: 2fr 1fr;
    gap: 20px;
    margin-bottom: 40px;
}

/* 로그인 영역 */
.login-section {
    background: #fff;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    height: fit-content;
}

.login-section h2 {
    margin-bottom: 10px;
    color: var(--accent);
}

/* 고정 공지 영역 */
.fixed-notice-section {
}

.fixed-notice-header {
    background: #e6d9f0;
    padding: 15px 20px;
    border-radius: 8px 8px 0 0;
    font-size: 18px;
    font-weight: 700;
    color: #333;
}

.fixed-notice-list {
    background: #fff;
    border-radius: 0 0 8px 8px;
    overflow: hidden;
}

.fixed-notice-item {
    padding: 15px 20px;
    border-bottom: 1px solid #f0f0f0;
    cursor: pointer;
    transition: background 0.2s;
}

.fixed-notice-item:last-child {
    border-bottom: none;
}

.fixed-notice-item:hover {
    background: #f9f9f9;
}

.notice-title {
    font-size: 15px;
    color: #333;
    font-weight: 500;
}

/* 의뢰 목록 영역 */
.request-section {
    margin-bottom: 40px;
}

.request-header {
    background: #d9d9d9;
    padding: 15px 20px;
    border-radius: 8px;
    font-size: 18px;
    font-weight: 700;
    color: #333;
    margin-bottom: 20px;
}

.request-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 20px;
}

.request-card {
    background: #e8e8e8;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    transition: transform 0.2s, box-shadow 0.2s;
    cursor: pointer;
}

.request-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
}

.request-card-header {
    background: #fff;
    padding: 20px;
    display: flex;
    align-items: center;
    gap: 15px;
}

.store-logo {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    background: #f0f0f0;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    flex-shrink: 0;
}

.store-logo img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.store-logo-placeholder {
    font-size: 24px;
    color: #999;
    font-weight: 700;
}

.request-info {
    flex: 1;
}

.request-title {
    font-size: 18px;
    font-weight: 700;
    color: #222;
    margin-bottom: 5px;
}

.request-location {
    font-size: 13px;
    color: #666;
}

.request-card-body {
    padding: 20px;
}

.request-detail {
    font-size: 14px;
    color: #333;
    line-height: 1.8;
    margin-bottom: 15px;
}

.request-countdown {
    color: var(--accent);
    font-weight: 700;
    font-size: 18px;
    margin-top: 10px;
}

.request-meta {
    font-size: 13px;
    color: #888;
    margin-top: 10px;
}

/* 로그인하면 추천받을 수 있다는 메시지 */
.login-prompt {
    background: #f0f0f0;
    padding: 60px 20px;
    text-align: center;
    border-radius: 8px;
    font-size: 24px;
    color: #666;
    font-weight: 500;
}
</style>
</head>
<body>
<jsp:include page="TopMenu.jsp"></jsp:include>

<div class="home-container">
    <!-- 상단 영역 (공지 + 로그인) -->
    <div class="top-section">
        <!-- 고정 공지 영역 -->
        <div class="fixed-notice-section">
            <div class="fixed-notice-header">
                공지사항
            </div>
            <div class="fixed-notice-list">
                <c:forEach var="fixedList" items="${fixedList}">
                    <div class="fixed-notice-item">
                        <span class="notice-title">${fixedList.title}</span>
                    </div>
                </c:forEach>
                <c:if test="${empty fixedList}">
                    <div class="fixed-notice-item">
                        <span class="notice-title">등록된 공지사항이 없습니다.</span>
                    </div>
                </c:if>
            </div>
        </div>
        
        <!-- 로그인 영역 -->
        <div class="login-section">
            <c:if test="${identifyCode == null}">
                <form action="loginuser.do" method="get">
                    <button type="submit" class="btn-primary">로그인하러가기</button>
                </form> 
            </c:if>
            
            <c:if test="${identifyCode != null}">
                <h2>안녕하세요, ${userInfo.name}님</h2>
                <p>아이디: ${userInfo.id}</p>
                <form action="logout.do" method="post">
                    <button type="submit" class="btn-secondary">로그아웃</button>
                </form>
            </c:if>
        </div>
    </div>

    <!-- 의뢰 목록 영역 -->
    <div class="request-section">
        <div class="request-header">
            최신 의뢰 목록
        </div>
        
        <c:if test="${identifyCode == null}">
            <div class="login-prompt">
                로그인하시면 최신 의뢰 목록을 확인할 수 있습니다.
            </div>
        </c:if>
        
        <c:if test="${identifyCode != null}">
        <!-- SELECT  STORE_REQ_ID AS store_req_id,TITLE AS title,WAGE_AMOUNT AS wage_amount,
        WORK_AT AS work_at,START_AT AS start_at,END_AT AS end_at,CREATED_AT AS created_at,
        STORE_NAME AS store_name,STORE_PHOTO AS store_photo,
        FIELD_NAME AS field_name,CHILD_REGION_NAME AS child_region_name,
        PARENT_REGION_NAME AS parent_region_name,WAGE_TNAME AS wage_tname,STORE_TNAME AS store_tcode
		 -->
            <div class="request-grid">
                <c:forEach var="req" items="${requestList}">
                    <div class="request-card">
                        <div class="request-card-header">
                            <div class="store-logo">
                                <c:choose>
                                    <c:when test="${not empty req.store_photo}">
                                        <img src="${req.store_photo}" alt="${req.store_name}">
                                    </c:when>
                                    <c:otherwise>
                                        <span class="store-logo-placeholder">M</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="request-info">
                                <div class="request-title">${req.title}</div>
                                <div class="request-location">
                                    주소: ${req.parent_region_name} ${req.child_region_name}
                                </div>
                            </div>
                        </div>
                        <div class="request-card-body">
                            <div class="request-detail">
                                시간: ${req.start_at} ~ ${req.end_at}
                            </div>
                            <div class="request-meta">
                                가게명: ${req.store_name} ${req.store_tname}
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>
</div>

</body>
</html>