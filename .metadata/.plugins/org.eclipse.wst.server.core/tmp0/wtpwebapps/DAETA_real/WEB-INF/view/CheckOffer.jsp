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
<title>요청 리스트</title>
<style type="text/css">


body {

    font-family: 'Malgun Gothic', sans-serif;

    margin: 0;

    padding: 0;

    background-color: #f4f7f6;

}



/* 상단 헤더와 사이드바를 제외한 주 내용 영역 */

.container {

    margin: 0;

    padding-top: 0; 

    padding-left: 250px; /* 사이드바 너비만큼 여백 */

    padding-right: 40px;

    min-height: 100vh;

    box-sizing: border-box;

}



.main-content-layout {

    width: 80%;

    margin: 0 auto;

    margin-top: -85px; /* 상단으로 끌어올리기 */

    padding: 20px;

    background-color: #ffffff;

    border-radius: 10px;

    box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);

}



/* 사이드바 컨테이너 스타일 */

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



.sidebar h3 {

    font-size: 16pt;

    font-weight: bold;

    color: #4a0072;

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



.sidebar ul li a.active {

    color: #8b4c9e;

    font-weight: bold;

}



/* 섹션 제목 */

h2 {

    color: #333;

    font-size: 1.5em;

    margin-bottom: 5px;

    padding-bottom: 10px;

    border-bottom: 2px solid #8b4c9e;

}



/* 테이블 스타일 */

table {

    width: 100%;

    border-collapse: collapse;

    margin: -40px 0 40px 0;

    background: #fff;

    box-shadow: 0 2px 8px rgba(0,0,0,0.1);

}



th, td {

    border: 1px solid #e0e0e0;

    padding: 12px 15px;

    text-align: center;

}



th {

    background-color: #8b4c9e;

    color: white;

    font-weight: bold;

}



tr:nth-child(even) {

    background-color: #f9f9f9;

}



tr:hover {

    background-color: #f0e6f5;

    transition: 0.2s;

}



/* 버튼 스타일 */

button {

    background-color: #8b4c9e;

    color: white;

    border: none;

    padding: 8px 18px;

    border-radius: 5px;

    cursor: pointer;

    font-size: 0.95em;

    font-weight: bold;

    transition: background-color 0.2s;

}



button:hover {

    background-color: #6a3a79;

}



</style>

<script type="text/javascript">
	function goStoreDetailed(storeReqId, createdAt)
	{
		var url = "<%=cp%>/storerequestdetailed.do";
		url += "?store_req_id=" + storeReqId;
		url += "&created_at=" + createdAt;
		location.href = url;
	}

	function goPersonDetailed(personReqId, createdAt)
	{
		var url = "<%=cp%>/personrequestdetailed.do";
		url += "?person_req_id=" + personReqId;
		url += "&pcreated_at=" + createdAt;
		location.href = url;
	}
</script>

</head>
<body>

	<div>
		<c:import url="TopMenu.jsp" />
	</div>

	<div class="sidebar">
		<c:import url="Talent_Sidebar.jsp" />
	</div>

	<div class="container">
		   
		<div class="main-content-layout">
			       
			<h2>매장 요청 리스트 (점포의 제안)</h2>
			<table>
				<tr>
					<th>매장 이름</th>
					<th>제목</th>
					<th>근무 기간</th>
					<th>임금 형태</th>
					<th>임금액</th>
					<th>상세 보기</th>
				</tr>

				<c:forEach var="store" items="${Store_req}">
                <tr>
						<td>${store.store_name}</td>
						<td>${store.title}</td>
						<td>${store.start_at}~${store.end_at}</td>
						<td>${store.wage_tname}</td>
						<td>${store.wage_amount}원</td>
						<td>
							<button
								onclick="goStoreDetailed('${store.store_req_id}', '${store.created_at}')">상세 보기</button>
						</td>
					</tr>
            </c:forEach>
			</table>

			       
			<h2>개인 요청 리스트 (개인의 구직 제안)</h2>
			       
			<table>
				<tr>
					<th>제목</th>
					<th>근무 기간</th>
					<th>임금 형태</th>
					<th>임금액</th>
					<th>상세 보기</th> </tr>

				<c:forEach var="person" items="${person_req}">
					<tr>
						<td>${person.title}</td>
						<td>${person.start_at}~${person.end_at}</td>
						<td>${person.wage_tname}</td>
						<td>${person.wage_amount}원</td>
						<td>
							<button onclick="goPersonDetailed('${person.person_req_id}', '${person.created_at}')">상세 보기</button>
						</td>
					</tr>
            </c:forEach>

			</table>

			   
		</div>
	</div>
</body>
</html>