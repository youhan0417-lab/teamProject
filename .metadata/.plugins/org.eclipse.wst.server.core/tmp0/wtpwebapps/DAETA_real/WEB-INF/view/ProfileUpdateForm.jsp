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
<title>ProfileUpdateForm.jsp</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
	
	<jsp:include page="TopMenu.jsp" /> 
	
<div class="container">
    <jsp:include page="mypage_sidebar.jsp" />

    <!--  메인 콘텐츠 -->
    <div class="content">
        <div class="profile-edit-container">
            <h3>프로필 수정</h3>

            <form action="profileupdate.do" method="post">
                <div class="form-row">
			    <label>프로필 사진</label>
			    <div class="form-controls profile-photo-row">
			
			        <div class="profile-image-wrapper" id="profilePreview">
			           <i class="fa-solid fa-user"></i>
					</div>
			        
			        <input type="file" id="profilePic" name="profilePic" accept="image/*" onchange="previewProfile(event)" style="display:none;">
			
			        <button type="button" class="btn-purple" onclick="document.getElementById('profilePic').click();">
					 사진 변경</button>
					    </div>
					</div>


                <div class="form-row">
                    <label for="userId">아이디</label>
                    <div class="form-controls">
                        <input type="text" id="userId" name="userId" value="${profile.loginId }" readonly="readonly">
                        <span class="helper-text">※ 아이디는 변경할 수 없습니다.</span>
                    </div>
                </div>

                <div class="form-row">
                    <label for="userTel">전화번호</label>
                    <div class="form-controls">
                        <input type="text" id="userTel" name="userTel" value="${profile.userTel }">
                    </div>
                </div>

                <div class="form-row">
                    <label for="userEmail">이메일</label>
                    <div class="form-controls">
                        <input type="text" id="userEmail" name="userEmail" value="${profile.userEmail }">
                    </div>
                </div>
                <div class="form-row">
                    <label for="userPwOld">기존 비밀번호</label>
                    <div class="form-controls">
                        <input type="password" id="userPwOld" name="userPwOld">
                        <button type="button" class="btn-purple">확인</button>
                    </div>
                </div>

                <div class="form-row">
                    <label for="userPwNew">새 비밀번호</label>
                    <div class="form-controls">
                        <input type="password" id="userPwNew" name="userPwNew">
                        <span class="helper-text">※ 8자리 이상, 문자/숫자/기호 포함</span>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn-purple-save">변경 사항 저장</button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>