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
<title>이메일 인증 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .verification-info {
        background: #f8f9fa;
        padding: 15px;
        border-radius: 5px;
        margin: 15px 0;
        text-align: center;
    }
    
    .verification-info p {
        margin: 0 0 10px 0;
        color: #666;
    }
    
    .btn-resend {
        background: transparent;
        border: 1px solid #7B68EE;
        color: #7B68EE;
        padding: 8px 16px;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
    }
    
    .btn-resend:hover {
        background: #7B68EE;
        color: white;
    }
    
    .success-message {
        background: #d4edda;
        color: #155724;
        padding: 10px;
        border-radius: 4px;
        margin: 15px 0;
        text-align: center;
    }
    
    .error-message {
        background: #f8d7da;
        color: #721c24;
        padding: 10px;
        border-radius: 4px;
        margin: 15px 0;
        text-align: center;
    }
    
    small {
        display: block;
        color: #666;
        font-size: 12px;
        margin-top: 5px;
    }
</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script>
    var currentEmail = '';
    
    // 인증번호 전송
    function sendVerificationCode() 
    {
        var email = $('#email').val();
        
        if (!email) 
        {
            alert('이메일 주소를 입력해주세요.');
            return;
        }
        
        // 이메일 형식 검증
        // var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        // if (!emailRegex.test(email)) 
        // {
        //     alert('올바른 이메일 형식을 입력해주세요.');
        //     return;
        // }
        
        $.ajax(
            {
            url: '<%=cp%>/sendverificationcode.do',
            type: 'POST',
            data: { email: email },
            success: function(result) 
            {
                if (result === 'SUCCESS') 
                {
                    currentEmail = email;
                    $('#sentEmail').text(email);
                    $('#emailStep').hide();
                    $('#verificationStep').show();
                    
                    showMessage('인증번호가 전송되었습니다. 이메일을 확인해주세요.', 'success');
                } else 
                {
                    alert('인증번호 전송에 실패했습니다. 다시 시도해주세요.');
                }
            },
            error: function() 
            {
                alert('오류가 발생했습니다. 다시 시도해주세요.');
            }
        });
    }
    
    // 인증번호 재전송
    function resendCode() 
    {
        if (!currentEmail) 
        {
            alert('이메일 주소를 다시 입력해주세요.');
            $('#emailStep').show();
            $('#verificationStep').hide();
            return;
        }
        
        $.ajax(
            {
            url: '<%=cp%>/sendverificationcode.do',
            type: 'POST',
            data: { email: currentEmail },
            success: function(result) 
            {
                if (result === 'SUCCESS') 
                {
                    showMessage('인증번호가 재전송되었습니다.', 'success');
                } else 
                {
                    alert('인증번호 재전송에 실패했습니다.');
                }
            },
            error: function() 
            {
                alert('오류가 발생했습니다. 다시 시도해주세요.');
            }
        });
    }
    
    // 인증번호 확인
    function verifyCode() 
    {
        var code = $('#verificationCode').val();
        
        if (!code || code.length !== 6) 
        {
            alert('6자리 인증번호를 입력해주세요.');
            return;
        }
        
        $.ajax(
            {
            url: '<%=cp%>/verifyemail.do',
            type: 'POST',
            data: 
            { 
                email: currentEmail,
                code: code
            },
            success: function(result) 
            {
                if (result === 'SUCCESS') 
                {
                    showMessage('이메일 인증이 완료되었습니다.', 'success');
                    setTimeout(function() 
                    {
                        location.href = '<%=cp%>/changeuserpwdform.do';
                    }, 2000);
                } else 
                {
                    alert('인증번호가 올바르지 않습니다. 다시 입력해주세요.');
                    $('#verificationCode').val('').focus();
                }
            },
            error: function() 
            {
                alert('오류가 발생했습니다. 다시 시도해주세요.');
            }
        });
    }
    
    // 메시지 표시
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
		<h2>이메일 인증</h2>
		<p>비밀번호 재설정을 위해 이메일 인증을 진행해주세요</p>
	</div>
	
	<div class="login-form">
		<div id="emailStep">
			<div class="form-group">
				<label><span>이메일 주소</span></label>
				<input type="email" id="email" placeholder="이메일 주소를 입력하세요" required>
			</div>
			<button type="button" class="btn-purple" onclick="sendVerificationCode()">인증번호 전송</button>
		</div>
		
		<!-- 인증번호 입력 -->
		<div id="verificationStep" style="display:none;">
			<div class="form-group">
				<label><span>인증번호</span></label>
				<input type="text" id="verificationCode" placeholder="6자리 인증번호를 입력하세요" maxlength="6" required>
				<small>입력하신 이메일로 전송된 6자리 인증번호를 입력해주세요.</small>
			</div>
			
			<div class="verification-info">
				<p>인증번호가 전송되었습니다: <span id="sentEmail"></span></p>
				<button type="button" class="btn-resend" onclick="resendCode()">인증번호 재전송</button>
			</div>
			
			<button type="button" class="btn-purple" onclick="verifyCode()">인증 확인</button>
		</div>
		
		<!-- 결과 -->
		<div id="messageArea"></div>
	</div>
	
	<div class="signup-section">
		<button class="btn-outline" onclick="location.href='<%=cp%>/finduserpwd.do'">이전 단계로</button>
	</div>
</div>

</body>
</html>