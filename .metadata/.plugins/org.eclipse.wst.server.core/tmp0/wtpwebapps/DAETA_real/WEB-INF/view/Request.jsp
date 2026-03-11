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
<title>제안할 요청 선택</title>
<link rel="stylesheet" type = "text/css" href="<%=cp%>/css/main.css">
<style type="text/css">
    body {
    font-family: 'Malgun Gothic', Arial, sans-serif;
    background-color: #f4f7f6;
    color: #333;
    margin: 0;
    padding: 0;
}

/* 상단 메뉴 임포트 영역 */
body > div:first-of-type {
    all: revert;
}

/* 메인 컨테이너 */
body > div:nth-of-type(2) {
    max-width: 1200px;
    margin: 40px auto;
    padding: 30px;
    background-color: #fff;
    border-radius: 12px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

/* 메인 제목 */
h1 {
    font-size: 28px;
    font-weight: bold;
    color: #333;
    margin: 0 0 30px 0;
    padding-bottom: 15px;
    border-bottom: 3px solid #8b4c9e;
}

/* 섹션 제목 */
h2 {
    font-size: 20px;
    font-weight: bold;
    color: #8b4c9e;
    margin: 0 0 20px 0;
    padding-left: 10px;
    border-left: 4px solid #8b4c9e;
}

/* 리스트 섹션 */
.list-section {
    margin-top: 40px;
    padding: 25px;
    background-color: #fafafa;
    border-radius: 8px;
    border: 1px solid #e0e0e0;
}

.list-section:first-of-type {
    margin-top: 0;
}

/* 구분선 */
hr {
    border: none;
    border-top: 2px solid #e0e0e0;
    margin: 40px 0;
}

/* 안내 문구 */
.list-section p {
    font-size: 15px;
    color: #666;
    padding: 20px;
    text-align: center;
    background-color: #fff;
    border-radius: 6px;
    border: 1px dashed #ddd;
}

.list-section p button {
    margin-left: 10px;
    background-color: #8b4c9e;
    color: white;
    border: none;
    padding: 8px 16px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    transition: all 0.2s;
}

.list-section p button:hover {
    background-color: #6a3a79;
    transform: translateY(-1px);
}

/* 테이블 스타일 */
table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 0;
    background-color: #fff;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

thead {
    background-color: #8b4c9e;
}

th {
    background-color: #8b4c9e;
    color: white;
    padding: 14px 12px;
    text-align: left;
    font-weight: bold;
    font-size: 14px;
    border: none;
}

td {
    border: none;
    border-bottom: 1px solid #e0e0e0;
    padding: 14px 12px;
    text-align: left;
    font-size: 14px;
    color: #555;
}

tbody tr {
    transition: background-color 0.2s;
}

tbody tr:hover {
    background-color: #f9f9f9;
}

tbody tr:last-child td {
    border-bottom: none;
}

/* 테이블 이미지 */
td img {
    width: 60px;
    height: 60px;
    object-fit: cover;
    border-radius: 6px;
    border: 2px solid #e0e0e0;
}

/* 선택 버튼 */
td button {
    background-color: #8b4c9e;
    color: white;
    border: none;
    padding: 8px 20px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    transition: all 0.2s;
    box-shadow: 0 2px 4px rgba(139, 76, 158, 0.2);
}

td button:hover {
    background-color: #6a3a79;
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(139, 76, 158, 0.3);
}

td button:active {
    transform: translateY(0);
}

/* 반응형 디자인 */
@media (max-width: 768px) {
    body > div:nth-of-type(2) {
        margin: 20px;
        padding: 20px;
    }
    
    h1 {
        font-size: 24px;
    }
    
    h2 {
        font-size: 18px;
    }
    
    .list-section {
        padding: 15px;
    }
    
    table {
        font-size: 13px;
    }
    
    th, td {
        padding: 10px 8px;
    }
    
    td img {
        width: 50px;
        height: 50px;
    }
}
</style>
<script type="text/javascript">

	function submit_store_id(storeReqId)
	{
		document.getElementById("store_req_id").value = storeReqId;
		
		document.getElementById("storeIdForm").submit();
	}
	function submit_person_id(personReqId)
	{
		document.getElementById("person_req_id").value = personReqId;
		
		document.getElementById("personIdForm").submit();
	}
</script>
</head>
<body>

<div>
    <c:import url="TopMenu.jsp"/>
</div>

<div>
	<h1>제안할 요청 선택</h1>

    <div class="list-section">
        <h2>매장 구인 요청 목록</h2>
        <c:choose>
            <c:when test="${empty StoreInfo }">
                <p>등록된 매장 구인 요청이 없습니다.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>매장 요청 ID</th>
                            <th>매장명</th>
                            <th>주소</th>
                            <th>제목</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="info" items="${StoreInfo }">
                        <tr>
                            <td>${info.store_req_id }</td>
                            <td>${info.store_name }</td>
                            <td>${info.basic_address }</td>
                            <td>${info.title }</td>
                            <td>
                                <button type="button" onclick="submit_store_id('${info.store_req_id}')">선택</button>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>	
        </c:choose>
    </div>

    <hr>
    
    <div class="list-section">
        <h2>개인 구인 요청 목록 </h2>
        <c:choose>
            <c:when test="${empty PersonInfo }">
                <p>등록된 개인 구인 요청이 없습니다. <button type="button" onclick="location.href='requestcompleted.do'">개인 요청 등록하기</button></p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>개인 요청 ID</th>
                            <th>제목</th>
                            <th>내용 (일부)</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="info" items="${PersonInfo }">
                        <tr>
                            <td>${info.person_req_id }</td>
                            <td>${info.title }</td>
                            <td>${info.content }</td>
                            <td>
                                <button type="button" onclick="submit_person_id('${info.person_req_id}')">선택</button>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>	
        </c:choose>
    </div>
</div>

<form id="storeIdForm" action="requestcompleted.do" method="post">
	<input type="hidden" name="talent_profile_id" value="${talent_profile_id}">
	<input type="hidden" name="requesting_user_code" value="${requesting_user_code}">
	<input type="hidden" name="store_req_id" id="store_req_id"> 
</form>

<form id="personIdForm" action="requestcompleted.do" method="post">
	<input type="hidden" name="talent_profile_id" value="${talent_profile_id}">
	<input type="hidden" name="requesting_user_code" value="${requesting_user_code}">
	<input type="hidden" name="person_req_id" id="person_req_id">
</form>

</body>
</html>