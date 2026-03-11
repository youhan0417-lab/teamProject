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
<title>비밀번호 변경 - DAETA</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .disabled-input {
        background-color: #f5f5f5;
        color: #666;
        cursor: not-allowed;
    }
    
    .password-requirements {
        margin-top: 5px;
    }
    
    .password-requirements small {
        display: block;
        color: #666;
        font-size: 12px;
    }
    
    .password-requirements .strength-good {
        color: #28a745;
    }
    
    .password-requirements .strength-weak {
        color: #dc3545;
    }
    
    .password-match {
        margin-top: 5px;
        font-size: 12px;
    }
    
    .match-success {
        color: #28a745;
    }
    
    .match-error {
        color: #dc3545;
    }
    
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
    
    small {
        display: block;
        color: #666;
        font-size: 12px;
        margin-top: 5px;
    }
</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script>
    // 실시간 비밀번호 확인
    $(document).ready(function() 
    {
        $('#confirmPassword').on('keyup', function() 
        {
            var password = $('#newPassword').val();
            var confirmPassword = $(this).val();
            var matchDiv = $('#passwordMatch');
            
            if (confirmPassword === '') 
            {
                matchDiv.html('');
                return;
            }
            
            if (password === confirmPassword) 
            {
                matchDiv.html('<span class="match-success">✓ 비밀번호가 일치합니다</span>');
            } else {
                matchDiv.html('<span class="match-error">✗ 비밀번호가 일치하지 않습니다</span>');
            }
        });
        
        $('#newPassword').on('keyup', function() 
        {
            validatePasswordStrength($(this).val());
            $('#confirmPassword').trigger('keyup');
        });
    });
    
    function validatePasswordStrength(password) 
    {
        var requirements = $('.password-requirements');
        var isValid = true;
        var messages = [];
        
        if (password.length < 8) 
        {
            messages.push('8자 이상');
            isValid = false;
        }
        
        if (!/[a-zA-Z]/.test(password)) 
        {
            messages.push('영문자 포함');
            isValid = false;
        }
        
        if (!/[0-9]/.test(password)) 
        {
            messages.push('숫자 포함');
            isValid = false;
        }
        
        if (!/[!@#$%^&*(),.?":{}|<>]/.test(password)) 
        {
            messages.push('특수문자 포함');
            isValid = false;
        }
        
        if (password === '') 
        {
            requirements.html('<small>비밀번호는 8자 이상, 영문자, 숫자, 특수문자를 포함해야 합니다.</small>');
        } else if (isValid) 
        {
            requirements.html('<small class="strength-good">✓ 안전한 비밀번호입니다</small>');
        } else 
        {
            requirements.html('<small class="strength-weak">필요: ' + messages.join(', ') + '</small>');
        }
    }
    
    function validatePassword() 
    {
        var password = $('#newPassword').val();
        var confirmPassword = $('#confirmPassword').val();
        
        // 비밀번호 강도 검증
        if (password.length < 8) 
        {
            alert('비밀번호는 8자 이상이어야 합니다.');
            return false;
        }
        
        if (!/[a-zA-Z]/.test(password)) 
        {
            alert('비밀번호에 영문자를 포함해야 합니다.');
            return false;
        }
        
        if (!/[0-9]/.test(password)) 
        {
            alert('비밀번호에 숫자를 포함해야 합니다.');
            return false;
        }
        
        if (!/[!@#$%^&*(),.?":{}|<>]/.test(password)) 
        {
            alert('비밀번호에 특수문자를 포함해야 합니다.');
            return false;
        }
        
        // 비밀번호 일치 검증
        if (password !== confirmPassword) 
        {
            alert('비밀번호가 일치하지 않습니다.');
            return false;
        }
        
        return true;
    }
</script>
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>새 비밀번호 설정</h2>
		<p>새로운 비밀번호를 입력해주세요</p>
	</div>
	
	<div class="login-form">
		<form action="<%=cp%>/changeuserpwd.do" method="post" onsubmit="return validatePassword()">
			<input type="hidden" name="id" value="${userId}">
			
			<div class="form-group">
				<label><span>아이디</span></label>
				<input type="text" value="${userId}" disabled class="disabled-input">
				<small>변경할 계정의 아이디입니다.</small>
			</div>
			
			<div class="form-group">
				<label><span>새 비밀번호</span></label>
				<input type="password" id="newPassword" name="newPassword" placeholder="새 비밀번호를 입력하세요" required>
				<div class="password-requirements">
					<small>비밀번호는 8자 이상, 영문자, 숫자, 특수문자를 포함해야 합니다.</small>
				</div>
			</div>
			
			<div class="form-group">
				<label><span>새 비밀번호 확인</span></label>
				<input type="password" id="confirmPassword" placeholder="새 비밀번호를 다시 입력하세요" required>
				<div id="passwordMatch" class="password-match"></div>
			</div>
			
			<button type="submit" class="btn-purple">비밀번호 변경</button>
			
			<c:if test="${not empty error}">
				<div class="error-message">${error}</div>
			</c:if>
		</form>
	</div>
	
	<div class="signup-section">
		<button class="btn-outline" onclick="location.href='<%=cp%>/loginuser.do'">로그인 페이지로</button>
	</div>
</div>

</body>
</html>