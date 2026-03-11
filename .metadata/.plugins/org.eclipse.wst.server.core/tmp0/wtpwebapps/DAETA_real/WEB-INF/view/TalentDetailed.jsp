<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Talent Detailed</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
<style>
body {
    font-family: 'Malgun Gothic', Arial, sans-serif;
    background-color: #f4f7f6;
    color: #333;
    margin: 0;
    padding: 0;
}

/* 상단 메뉴 임포트 영역 - CSS 리셋 */
body > div:first-of-type {
    all: revert;
}

/* 메인 컨테이너 */
.container {
    max-width: 900px;
    margin: 40px auto;
    padding: 0;
}

/* 모든 섹션 기본 스타일 - 카드 형태로 분리 */
.section {
    margin-bottom: 15px;
    padding: 25px 30px;
    border: 1px solid #e0e0e0;
    background-color: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

.section:last-of-type {
    margin-bottom: 20px;
}

/* 섹션 제목 */
.section h3 {
    margin-bottom: 20px;
    margin-top: 0;
    color: #333;
    font-size: 16px;
    font-weight: bold;
    padding-bottom: 10px;
    border-bottom: 1px solid #e0e0e0;
}

/* 기본 정보 섹션 레이아웃 */
.profile-section {
    display: grid;
    grid-template-columns: 180px 1fr;
    gap: 30px;
}

.profile-section h3 {
    grid-column: 1 / -1;
}

/* 왼쪽: 프로필 이미지 + 이름/나이/성별 */
.profile-left {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 15px;
}

.profile-image-wrapper img {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    object-fit: cover;
    background-color: #e0e0e0;
    border: 3px solid #ddd;
    display: block;
}

.profile-basic {
    text-align: center;
}

.profile-name {
    font-size: 18px;
    font-weight: bold;
    color: #333;
    margin-bottom: 8px;
}

.profile-detail {
    font-size: 14px;
    color: #555;
    line-height: 1.6;
    margin: 4px 0;
}

/* 오른쪽: 나머지 정보 */
.profile-right {
    display: flex;
    flex-direction: column;
    gap: 12px;
    padding-top: 0;
}

.profile-right .item {
    margin: 0;
    padding-left: 0;
    font-size: 14px;
    line-height: 1.8;
    color: #555;
}

.profile-right .item::before {
    content: none;
}

/* 일반 아이템 스타일 */
.item {
    margin: 6px 0;
    padding-left: 15px;
    font-size: 14px;
    line-height: 1.8;
    position: relative;
    color: #555;
}

.item::before {
    content: "•";
    position: absolute;
    left: 0;
    color: #999;
    font-weight: bold;
}

/* 버튼 영역 */
form {
    max-width: 900px;
    margin: 0 auto 40px;
    padding: 0;
    text-align: right;
}

.button {
    background-color: #8b4c9e; 
    color: white;
    border: none;
    padding: 12px 28px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    transition: all 0.2s;
    box-shadow: 0 2px 4px rgba(139, 76, 158, 0.2);
}

.button:hover {
    background-color: #6a3a79;
    box-shadow: 0 4px 8px rgba(139, 76, 158, 0.3);
    transform: translateY(-1px);
}

/* 반응형 디자인 */
@media (max-width: 768px) {
    .container {
        margin: 20px;
    }
    
    .profile-section {
        grid-template-columns: 1fr;
        gap: 20px;
    }
    
    .profile-left {
        align-items: center;
    }
    
    .profile-image-wrapper img {
        width: 100px;
        height: 100px;
    }
}
</style>
</head>
<body>

<div>
    <c:import url="TopMenu.jsp"/>
</div>

<div class="container">
    <div class="section profile-section">
        <h3>기본 정보</h3>
        <div class="profile-left">
            <div class="profile-image-wrapper">
                <img src="<%=cp%>${talent_detailed.profile_image}" alt="프사">
            </div>
            <div class="profile-basic">
                <div class="profile-name">${talent_detailed.name}</div>
                <div class="profile-detail">${talent_detailed.age}세  ${talent_detailed.gender}</div>
            </div>
        </div>
        <div class="profile-right">
            <div class="item">전화번호: ${talent_detailed.tel}</div>
            <div class="item">관심지역: ${talent_detailed.region_name}</div>
            <div class="item">한줄소개: ${talent_detailed.introduction}</div>
            <div class="item">학력: ${talent_detailed.education_name}</div>
        </div>
    </div>

    <div class="section">
        <h3>관심분야</h3>
        <c:forEach var="field" items="${list_field}">
            <div class="item">${field.field_name}</div>
        </c:forEach>
    </div>

    <div class="section">
        <h3>경력</h3>
        <c:forEach var="list_career" items="${list_career}">
            <div class="item">${list_career.field_name}</div>
        </c:forEach>
    </div>

    <div class="section">
        <h3>자격증</h3>
        <c:forEach var="list_certificate" items="${list_certificate}">
            <div class="item">${list_certificate.certificate_name}</div>
        </c:forEach>
    </div>

    <div class="section">
        <h3>가능요일</h3>
        <c:forEach var="days" items="${day_name}">
            <div class="item">${days.day_name}</div>
        </c:forEach>
    </div>

    <div class="section">
        <h3>가능시간대</h3>
        <c:forEach var="times" items="${time_name}">
            <div class="item">${times.time_name}</div>
        </c:forEach>
    </div>
</div>



<form action="request.do" method="post">
    <input type="hidden" name="requesting_user_code" value="${user_identify_code}"> 
	<input type="hidden" name="talent_profile_id" value="${talent_detailed.profile_id}"> 
	<button class="button" type="submit">내 공고 제안하기</button>
</form>

</body>
</html>