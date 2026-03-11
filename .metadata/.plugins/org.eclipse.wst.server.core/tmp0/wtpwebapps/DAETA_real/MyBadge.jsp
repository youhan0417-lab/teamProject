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
<title>마이페이지 - 나의 뱃지</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css">
<style>
/* 뱃지 페이지 전용 스타일 */
.badge-page-container {
	width: 100%;
	max-width: 1000px;
	background: #fff;
	padding: 50px 60px;
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
	border: 1px solid rgba(75, 0, 130, 0.1);
	box-sizing: border-box;
}

.badge-header {
	margin-bottom: 35px;
	padding-bottom: 20px;
	border-bottom: 2px solid rgba(75, 0, 130, 0.1);
}

.badge-header h2 {
	font-size: 22px;
	font-weight: 700;
	color: var(--accent);
	margin: 0;
}

.badge-list {
	display: flex;
	flex-direction: column;
	gap: 25px;
}

.badge-item {
	display: flex;
	align-items: center;
	gap: 25px;
	padding: 25px;
	border: 2px solid rgba(75, 0, 130, 0.1);
	border-radius: 12px;
	transition: all 0.2s;
	background: #fafafa;
}

.badge-item:hover {
	border-color: rgba(75, 0, 130, 0.3);
	background: #fff;
	box-shadow: 0 2px 8px rgba(75, 0, 130, 0.1);
}

.badge-icon-wrapper {
	flex-shrink: 0;
	width: 90px;
	height: 90px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 45px;
	position: relative;
	background: #fff;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.badge-icon-wrapper.gold {
	background: linear-gradient(135deg, #ffd700 0%, #ffed4e 100%);
}

.badge-icon-wrapper.silver {
	background: linear-gradient(135deg, #c0c0c0 0%, #e8e8e8 100%);
}

.badge-icon-wrapper.bronze {
	background: linear-gradient(135deg, #cd7f32 0%, #e6a857 100%);
}

.badge-info {
	flex: 1;
	display: flex;
	flex-direction: column;
	gap: 10px;
}

.badge-name {
	font-size: 18px;
	font-weight: 700;
	color: #333;
	margin: 0;
}

.badge-description {
	font-size: 14px;
	color: #666;
	margin: 0;
	line-height: 1.5;
}

.badge-progress-wrapper {
	margin-top: 5px;
}

.badge-progress-bar {
	width: 100%;
	height: 14px;
	background: #e9e9e9;
	border-radius: 7px;
	overflow: hidden;
	position: relative;
}

.badge-progress-fill {
	height: 100%;
	background: linear-gradient(90deg, #4b0082 0%, #6730a8 100%);
	border-radius: 7px;
	transition: width 0.3s ease;
	position: relative;
}

.badge-progress-fill::after {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	bottom: 0;
	background: linear-gradient(90deg, 
		transparent 0%, 
		rgba(255,255,255,0.3) 50%, 
		transparent 100%);
	animation: shimmer 2s infinite;
}

@keyframes shimmer {
	0% { transform: translateX(-100%); }
	100% { transform: translateX(100%); }
}

.badge-progress-text {
	font-size: 12px;
	color: #999;
	margin-top: 5px;
}
</style>
</head>
<body>
	<%-- <jsp:include page="TestMenu.jsp" /> --%>
	<div class="container">
		
		<%-- <jsp:include page="mypage_sidebar.jsp" /> --%>
		
		<div class="content">
			<div class="badge-page-container">
				<div class="badge-header">
					<h2>나의 뱃지 관리</h2>
				</div>
				
				<div class="badge-list">
					<!-- 뱃지 1: 황금 뱃지 -->
					<div class="badge-item">
						<div class="badge-icon-wrapper gold">
							🥇
						</div>
						<div class="badge-info">
							<h3 class="badge-name">황금 뱃지</h3>
							<p class="badge-description"> 대타를 37회 이용하였습니다. 다음 레벨까지 몇 회 남았습니다.</p>
							<div class="badge-progress-wrapper">
								<div class="badge-progress-bar">
									<div class="badge-progress-fill" style="width: 74%;"></div>
								</div>
							</div>
						</div>
					</div>
					
					<!-- 뱃지 2: 출석 뱃지 -->
					<div class="badge-item">
						<div class="badge-icon-wrapper silver">
							💎
						</div>
						<div class="badge-info">
							<h3 class="badge-name">출석 뱃지</h3>
							<p class="badge-description"> 어플출석 47회 하였습니다. 다음 레벨까지 몇 회 남았습니다.</p>
							<div class="badge-progress-wrapper">
								<div class="badge-progress-bar">
									<div class="badge-progress-fill" style="width: 94%;"></div>
								</div>
							</div>
						</div>
					</div>
					
					<!-- 뱃지 3: 좋아요 뱃지 -->
					<div class="badge-item">
						<div class="badge-icon-wrapper bronze">
							🔶
						</div>
						<div class="badge-info">
							<h3 class="badge-name">좋아요 뱃지</h3>
							<p class="badge-description">14번의 좋아요를 받았습니다. 다음 레벨까지 몇 번 남았습니다.</p>
							<div class="badge-progress-wrapper">
								<div class="badge-progress-bar">
									<div class="badge-progress-fill" style="width: 35%;"></div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>