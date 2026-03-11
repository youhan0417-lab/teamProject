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
<title>관리자 비밀번호 찾기 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .form-group {
        margin-bottom: 20px;
    }
    
    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: #333;
    }
    
    .form-group input {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 5px;
        font-size: 14px;
        box-sizing: border-box;
    }
    
    .form-group input:focus {
        outline: none;
        border-color: #7B68EE;
        box-shadow: 0 0 0 2px rgba(123, 104, 238, 0.2);
    }
    
    .success-message {
        background: #d4edda;
        color: #155724;
        padding: 15px;
        border-radius: 4px;
        margin: 20px 0;
        text-align: center;
        border: 1px solid #c3e6cb;
    }
    
    .error-message {
        background: #f8d7da;
        color: #721c24;
        padding: 15px;
        border-radius: 4px;
        margin: 20px 0;
        text-align: center;
        border: 1px solid #f5c6cb;
    }
    
    .admin-notice {
        background: #fff3cd;
        border: 1px solid #ffeaa7;
        border-radius: 5px;
        padding: 20px;
        margin-top: 30px;
    }
    
    .admin-notice h4 {
        color: #856404;
        margin: 0 0 15px;
        font-size: 16px;
    }
    
    .admin-notice ul {
        margin: 0;
        padding-left: 20px;
    }
    
    .admin-notice li {
        color: #856404;
        margin: 8px 0;
        line-height: 1.4;
    }
    
    .signup-section {
        text-align: center;
        margin-top: 30px;
    }
</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script>
    function checkAdminForPwdReset() 
    {
        var id = $('#id').val();
        var name = $('#name').val();
        
        if (!id || !name) 
        {
            alert('모든 항목을 입력해주세요.');
            return;
        }
        
        $.ajax(
            {
            url: '<%=cp%>/checkadminforpwdreset.do',
            type: 'POST',
            data: {
                id: id,
                name: name
            },
            success: function(result) 
            {
                if (result === 'SUCCESS') 
                {
                    showMessage('본인 확인이 완료되었습니다. 비밀번호 변경 페이지로 이동합니다.', 'success');
                    setTimeout(function() 
                    {
                        location.href = '<%=cp%>/changeadminpwdform.do';
                    }, 2000);
                } else 
                {
                    showMessage('입력하신 정보와 일치하는 관리자 계정을 찾을 수 없습니다.', 'error');
                }
            },
            error: function() 
            {
                alert('오류가 발생했습니다. 다시 시도해주세요.');
            }
        });
    }
    
    function showMessage(message, type) 
    {
        var messageClass = type === 'success' ? 'success-message' : 'error-message';
        $('#messageArea').html('<div class="' + messageClass + '">' + message + '</div>');
    }
</script>
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>관리자 비밀번호 찾기</h2>
		<p>관리자 계정의 비밀번호를 재설정하세요</p>
	</div>
	
	<div class="login-form">
		<form id="findAdminPwdForm">
			<div class="form-group">
				<label><span>관리자 아이디</span></label>
				<input type="text" id="id" name="id" placeholder="아이디를 입력하세요" required>
			</div>
			
			<div class="form-group">
				<label><span>관리자 이름</span></label>
				<input type="text" id="name" name="name" placeholder="이름을 입력하세요" required>
			</div>
			
			<button type="button" class="btn-purple" onclick="checkAdminForPwdReset()">본인 확인</button>
		</form>
		
		<div id="messageArea"></div>
	</div>
	
	<div class="admin-notice">
		<h4> 관리자 계정 보안 안내</h4>
		<ul>
			<li>비밀번호를 정기적으로 변경해주세요</li>
			<li>다른 사람과 계정 정보를 공유하지 마세요</li>
		</ul>
	</div>
	
	<div class="signup-section">
		<button class="btn-outline" onclick="location.href='<%=cp%>/loginadmin.do'">관리자 로그인으로 돌아가기</button>
	</div>
</div>

</body>
</html>