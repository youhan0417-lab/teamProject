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
<title>비밀번호 찾기 - DAETA</title>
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
    
    .signup-section {
        text-align: center;
        margin-top: 30px;
    }
    
    .signup-section h3 {
        color: #666;
        margin-bottom: 15px;
        font-size: 16px;
    }
</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script>
    function checkUserForPwdReset() 
    {
        var id = $('#id').val();
        var name = $('#name').val();
        var email = $('#email').val();
        
        if (!id || !name || !email) 
        {
            alert('모든 항목을 입력해주세요.');
            return;
        }
        
        // 이메일 형식 검증
        // var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        // if (!emailRegex.test(email)) {
        //     alert('올바른 이메일 형식을 입력해주세요.');
        //     return;
        // }
        
        $.ajax(
            {
            url: '<%=cp%>/checkuserforpwdreset.do',
            type: 'POST',
            data: 
            {
                id: id,
                name: name,
                email: email
            },
            success: function(result) 
            {
                if (result === 'SUCCESS') 
                {
                    showMessage('본인 확인이 완료되었습니다. 이메일 인증을 진행해주세요.', 'success');
                    setTimeout(function() 
                    {
                        location.href = '<%=cp%>/certificateemail.do';
                    }, 2000);
                } else 
                {
                    showMessage('입력하신 정보와 일치하는 계정을 찾을 수 없습니다.', 'error');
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
		<h2>비밀번호 찾기</h2>
		<p>가입 시 입력한 정보로 비밀번호를 재설정하세요</p>
	</div>
	
	<div class="login-form">
		<form id="findPwdForm">
			<div class="form-group">
				<label><span>아이디</span></label>
				<input type="text" id="id" name="id" placeholder="아이디를 입력하세요" required>
			</div>
			
			<div class="form-group">
				<label><span>이름</span></label>
				<input type="text" id="name" name="name" placeholder="이름을 입력하세요" required>
			</div>
			
			<div class="form-group">
				<label><span>이메일</span></label>
				<input type="email" id="email" name="email" placeholder="가입 시 입력한 이메일을 입력하세요" required>
			</div>
			
			<button type="button" class="btn-purple" onclick="checkUserForPwdReset()">본인 확인</button>
		</form>
		
		<div id="messageArea"></div>
	</div>
	
	<div class="signup-section">
		<h3>다른 방법으로 찾기</h3>
		<button class="btn-outline" onclick="location.href='<%=cp%>/finduserid.do'">아이디 찾기</button>
	</div>
	
	<div class="signup-section">
		<button class="btn-outline" onclick="location.href='<%=cp%>/loginuser.do'">로그인 페이지로 돌아가기</button>
	</div>
</div>

</body>
</html>