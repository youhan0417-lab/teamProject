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
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/main.css">
<style type="text/css">
body {
	background: #ccc; /* 회색 배경 (종이와 구분용) */
	display: flex;
	justify-content: center; /* 가로 중앙 정렬 */
	align-items: flex-start; /* 위쪽 정렬 (세로 중앙 정렬 원하면 center로 변경) */
	min-height: 100vh; /* 화면 전체 높이 기준 */
	margin: 0; /* 브라우저 기본 여백 제거 */
	padding: 40px 0; /* 위아래 여백 추가 */
}

.a4-paper {
	width: 210mm; /* A4 가로 */
	height: 297mm; /* A4 세로 */
	background: white;
	padding: 20mm;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
	font-family: "맑은 고딕", "Malgun Gothic", sans-serif;
	font-size: 12pt;
	line-height: 1.6;
	color: #000;
}

.title {
	text-align: center;
}

.sign {
	text-align: right;
}
</style>
</head>
<body>

	<div class="a4-paper">
		<div class="title">
			<h1>근로 계약서</h1>
		</div>

		<p>
			본 계약서는 매칭이 성사된 시점에 시스템에 의해 자동으로
			작성·저장되며, 별도의 서명 절차 없이 아래의 계약 정보 기준으로 효력이 발생합니다.
		</p>

		<p>
			<strong>고용주:</strong> (<span>유한</span>) <strong>근로자:</strong>
			(<span>김주형</span>)
		</p>

		<ol>
			<li><strong>근로계약기간:</strong> (<span>2025</span>)년 (<span>11</span>)월
				(<span>6</span>)일부터 (<span>2025</span>)년 (<span>11</span>)월 (<span>6</span>)일까지
			</li>

			<li><strong>근무장소:</strong> (<span>쌍용강북교육센터</span>)</li>
			<li><strong>업무내용:</strong> (<span>코딩</span>)</li>
			<li><strong>근로시간:</strong> (<span>9시간</span>)</li>

			<li><strong>임금조건:</strong> - 구분: (<span>시급</span>)
				- 금액: (<span>10,500</span>)원</li>

			<li><strong>계약서 발급:</strong><br> - 본 계약서는 매칭 완료 즉시 시스템에서 자동
				발급·저장되며, 근로자는 “내 계약서 보기” 메뉴에서 확인 가능합니다. (근로기준법 제17조에 따른 교부 의무 자동 이행)
			</li>

			<li><strong>기타 사항:</strong><br> - 본 계약서에 명시되지 않은 사항은 근로기준법
				및 관련 법령을 따릅니다.</li>
		</ol>

		<p>
			<strong>계약일자:</strong> (<span>시스템 기준일자: sysdate</span>)
		</p>
		<div class="sign">
			<p>
				<strong>자동 생성 정보</strong>
			</p>
			<table class="sign-table">
				<tr>
					<td><strong>고용주명</strong></td>
					<td>유한</td>
					<td><strong>연락처</strong></td>
					<td>010-1234-1234</td>
				</tr>
				<tr>
					<td><strong>주소</strong></td>
					<td>마포구</td>
					<td><strong>대표자</strong></td>
					<td>유한</td>
				</tr>
				<tr>
					<td><strong>근로자명</strong></td>
					<td>김주형</td>
					<td><strong>연락처</strong></td>
					<td>010-2345-6789</td>
				</tr>
				<tr>
					<td><strong>주소</strong></td>
					<td>마포구</td>
					<td><strong>상태</strong></td>
					<td>전자계약 완료</td>
				</tr>
			</table>
		</div>

		<p class="note">※ 본 계약서는 양측의 동의에 따라 자동으로 생성되었으며, 전자문서로서 법적 효력을
			가집니다.</p>
	</div>

</body>
</html>