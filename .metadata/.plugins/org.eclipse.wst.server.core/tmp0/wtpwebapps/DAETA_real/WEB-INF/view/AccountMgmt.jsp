<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>계정 관리 - DAETA</title>
    <link rel="stylesheet" href="css/daeta.css">
    <link rel="stylesheet" href="css/menuStyle.css">
    <link rel="stylesheet" type="text/css" href="css/myPage.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script type="text/javascript">
    	
    	function checkAccountDelete()
		{
			alert("정말 탈퇴하시겠습니까?");
		}
    
    </script>
</head>
<body>
	<jsp:include page="TopMenu.jsp" /> 
	<div class="container">
		<jsp:include page="mypage_sidebar.jsp" />

        <!-- 메인 컨텐츠 -->
        <main class="content">
            <div class="profile-edit-container" style="max-width: 650px;">
                <!-- 나의 계정 상태 섹션 -->
                <section style="border: 2px solid var(--accent); border-radius: 12px; padding: 30px; margin-bottom: 40px;">
                    <h3 style="text-align: center; font-size: 20px; margin-top: 0; margin-bottom: 25px;">나의 계정 상태</h3>
                    
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                        <span style="font-size: 16px; font-weight: 600; color: #333;">현재 상태</span>
                        <span style="font-size: 18px; font-weight: 700; color: var(--accent);">이용중</span>
                    </div>
                    
                    <div style="display: flex; justify-content: space-between; align-items: center; padding-top: 15px; border-top: 1px solid rgba(75, 0, 130, 0.1);">
                        <span style="font-size: 16px; font-weight: 600; color: #333;">누적 신고 횟수</span>
                        <span style="font-size: 18px; font-weight: 700; color: var(--accent);">1회</span>
                    </div>
                </section>

                <!-- 회원탈퇴 섹션 -->
                <section style="border: 2px solid var(--accent); border-radius: 12px; padding: 30px;">
                    <h3 style="text-align: center; font-size: 20px; margin-top: 0; margin-bottom: 25px;">회원탈퇴</h3>
                    
                    <div style="background: #f9f7fb; padding: 20px; border-radius: 8px; margin-bottom: 25px;">
                        <ul style="list-style: disc; padding-left: 20px; margin: 0; color: #333; font-size: 14px; line-height: 1.8;">
                            <li>탈퇴 시, 진행중인 공고 또는 매칭이 있는 경우 탈퇴가 제한됩니다.</li>
                            <li>탈퇴 완료 시 계정 정보는 복구이 불가능하며, 재가입을 6개월 이후부터 가능합니다.</li>
                            <li>계약정보 이력이 있는 사용자는 재가입이 불가합니다.</li>
                            <li style="font-weight: 700; color: var(--accent);">현재 진행 중이 매칭이 없다면 바로 탈퇴할 수 있습니다.</li>
                        </ul>
                    </div>
                    
                    <div style="text-align: right;">
                        <button type="button" class="btn-purple" onclick="checkAccountDelete()">탈퇴하기</button>
                    </div>
                </section>
            </div>
        </main>
    </div>
</body>
</html>