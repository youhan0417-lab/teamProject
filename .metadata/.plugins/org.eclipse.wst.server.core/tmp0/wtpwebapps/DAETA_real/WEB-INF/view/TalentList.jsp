<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>인재 목록</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<style type="text/css">

/* 기본 레이아웃 및 컨테이너 스타일 */
body {
    font-family: 'Malgun Gothic', sans-serif;
    margin: 0;
    padding: 0;
    background-color: #f4f7f6;
}

/* 상단 헤더와 사이드바를 제외한 주 내용 영역 */
.container {
 	margin: 40px;
    padding-top: 10px; 
    padding-left: 250px; /* 사이드바 너비만큼 여백 */
    min-height: 100vh;
    box-sizing: border-box;
}

.main-content-layout {
    width: 80%;
    margin: 20px auto;
    padding: 20px;
    background-color: #ffffff;
    border-radius: 10px;
    box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
    margin-top: 0;        /* 불필요한 마진 제거 */
    margin-top: -85px;
}


.talent-card-container {

    display: flex;
    flex-wrap: wrap;
    gap: 30px; 
    justify-content: flex-start;
    padding: 10px 0;
}

.talent-card {
    flex: 0 0 calc(50% - 15px); 
    max-width: calc(50% - 15px);
    background-color: #fff;
    border: 1px solid #d0d0d0;
    border-radius: 10px;
    overflow: hidden;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
    min-height: 250px;
    padding-bottom: 5px;
}

.talent-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
}

/* 카드 헤더 (프로필 이미지 영역) - 세로 축소 */
.card-header {
    background-color: #f9f9f9;
    padding: 10px;
    text-align: center;
}

/* 프로필 이미지 스타일 - 크기 유지 */
.card-profile-image {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    object-fit: cover;
    background-color: #e0e0e0;
    color: #555;
    display: flex;
    align-items: center;
    justify-content: center;
    line-height: 1.2;
    font-size: 14px;
    margin: 0 auto;
    border: 4px solid #007bff;
}

/* 카드 본문 (정보 영역) - 세로 축소 */
.card-body {
    padding: 15px;
    display: flex;
    flex-direction: column;
    gap: 8px;
}

/* 이름, 나이, 성별, 지역 표시 영역 */
.card-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid #e0e0e0;
    padding-bottom: 5px;
}

.card-user {
    font-size: 1.3em;
    font-weight: **bold**;
    color: #333;
}

.card-region {
    font-size: 1.0em;
    color: #6c757d;
    font-weight: 500;
}

/* 전문 분야 태그 영역 - 세로 축소 */
.card-fields {
    min-height: 30px;
    margin-bottom: 5px;
}

.card-field {
    display: inline-block;
    background-color: #e9ecef;
    color: #495057;
    padding: 5px 9px;
    border-radius: 4px;
    font-size: 0.85em;
    margin-right: 5px;
    margin-bottom: 5px;
    white-space: nowrap;
}

/* 통계 정보 영역 - 세로 축소 */
.card-stats {
    font-size: 0.95em;
    color: #555;
    line-height: 1.4;
    border-top: 1px solid #e0e0e0;
    padding-top: 10px;
}

/* 버튼 영역 - 세로 축소 */
.card-action {
    text-align: right;
    padding-top: 10px;
}

.request-button {
    background-color: #8b4c9e; 
    color: white;
    border: none;
    padding: 8px 18px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 1.0em;
    font-weight: **bold**;
    transition: background-color 0.2s;
}

.request-button:hover {
    background-color: #6a3a79;
}

/* 사이드바 컨테이너 스타일 조정 */
.sidebar {
    position: fixed;
    top: 200px;
    left: 30px; 
    width: 200px;
    background-color: #ffffff;
    border: 1px solid #e5e5e5;
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    box-sizing: border-box;
    z-index: 999;
    margin-top: -70px;
}

.sidebar h3 { /* "인재" 제목 스타일 */
    font-size: 16pt;
    font-weight: bold;
    color: #4a0072; /* 보라색 계열 */
    margin-bottom: 15px;
    border-bottom: 1px solid #ddd;
    padding-bottom: 8px;
}

.sidebar ul {
    list-style: none;
    padding: 0;
    margin: 0;
}

.sidebar ul li {
    margin: 10px 0;
}

.sidebar ul li a {
    text-decoration: none;
    font-size: 13pt;
    color: #333;
    display: block;
    padding: 4px 2px;
    transition: color 0.2s;
}

.sidebar ul li a:hover {
    color: #8b4c9e;
}

.sidebar ul li a.active { /* 현재 페이지 링크 스타일 */
    color: #8b4c9e;
    font-weight: bold;
}


</style>
<script>
	function submit_detailed(user_identify_code)
	{
		document.getElementById('detailUserInput').value = user_identify_code;
		document.getElementById('userDetailForm').submit();
	}
	
	// 'user_identify_code' 대신 'profile_id'를 받아서 처리하도록 함수 수정
	function submit_request(profile_id)
	{
		// ID를 suggestInput이 아닌, 새로 만든 profileSuggestInput에 설정
		document.getElementById('profileSuggestInput').value = profile_id;
		document.getElementById('suggestForm').submit();
	}
	
	function submit_profileId(profile_id)
	{
		document.getElementById('profileInput').value = profile_id;
		document.getElementById('profileIdForm').submit();
	}
</script>
</head>
<body>

<div>
    <c:import url="TopMenu.jsp"/>
</div>

<div class="sidebar">
    <c:import url="Talent_Sidebar.jsp"/>
</div>

<div class="container">

    <div class="main-content-layout">



        <div class="talent-card-container">
            <c:forEach var="list" items="${talentlist}">
                <div class="talent-card" onclick="submit_detailed('${list.user_identify_code}')">
                    <div class="card-header">
                        <c:choose>
                            <c:when test="${not empty list.profile_image}">
                                <img src="<%=cp%>${list.profile_image}" alt="프로필" class="card-profile-image">
                            </c:when>
                            <c:otherwise>
                                <div class="card-profile-image">프로<br/>필</div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="card-body">
                        
                        <div class="card-top">
                            <div class="card-user">${list.name} (${list.age }세, ${list.gender})</div>
                            <div class="card-region">${list.region_name}</div>
                        </div>

                        <div class="card-fields">
                            <c:forEach var="fieldName" items="${list_field[list.user_identify_code]}">
                                <span class="card-field">${fieldName}</span>
                            </c:forEach>
                        </div>

                        <div class="card-stats">
                            등록일: ${list.created_at}<br/>
                            참여: ${list.attend_count}회 / 결석: ${list.absence_count}회
                        </div>

                        <div class="card-action">
                            <button type="button" class="request-button" 
                                onclick="event.stopPropagation(); submit_request('${list.profile_id}')">
                                제안하기
                            </button>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

	</div>
</div> 
<form id="userDetailForm" action="talentdetailed.do" method="post">
	<input type="hidden" name="user_identify_code" id="detailUserInput">
</form>

<form id="suggestForm" action="request.do" method="post">
	<input type="hidden" name="talent_profile_id" id="profileSuggestInput">
	<input type="hidden" name="requesting_user_code" value="${user_identify_code}">
</form>

<form id="profileIdForm" action="request.do" method="post">
	<input type="hidden" name="source_profileId" id="profileInput">
	<input type="hidden" name="requesting_profile_Id" value="${profile_Id}">
</form>

</body>
</html>