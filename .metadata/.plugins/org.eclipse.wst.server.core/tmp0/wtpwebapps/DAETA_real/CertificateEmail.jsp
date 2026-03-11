<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>이메일 인증 - DAETA</title>
    <link rel="stylesheet" href="css/Login.css">
    <style>
        .container {
            max-width: 500px;
            margin: 50px auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            background: #f9f9f9;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }
        
        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 16px;
        }
        
        .btn {
            padding: 12px 25px;
            margin: 8px 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }
        
        .btn-primary {
            background: #007bff;
            color: white;
        }
        
        .btn-primary:hover {
            background: #0056b3;
        }
        
        .btn-success {
            background: #28a745;
            color: white;
        }
        
        .btn-success:hover {
            background: #1e7e34;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #545b62;
        }
        
        .btn:disabled {
            background: #ccc;
            cursor: not-allowed;
        }
        
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
            font-weight: bold;
        }
        
        .alert-success {
            background: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
        }
        
        .alert-danger {
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            color: #721c24;
        }
        
        .alert-info {
            background: #d1ecf1;
            border: 1px solid #bee5eb;
            color: #0c5460;
        }
        
        .timer {
            font-size: 14px;
            color: #dc3545;
            margin-top: 5px;
        }
        
        .email-info {
            background: #e9ecef;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        
        .steps {
            margin-bottom: 30px;
        }
        
        .step {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
            padding: 10px;
            background: white;
            border-radius: 5px;
        }
        
        .step-number {
            width: 25px;
            height: 25px;
            border-radius: 50%;
            background: #007bff;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-weight: bold;
        }
        
        .step-completed .step-number {
            background: #28a745;
        }
        
        .verification-section {
            display: none;
            margin-top: 20px;
            padding: 20px;
            background: white;
            border-radius: 5px;
            border: 2px solid #007bff;
        }
        
        .verification-section.active {
            display: block;
        }
</style>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    let timerInterval;
    let timeLeft = 300; // 5분 = 300초
    let currentEmail = '';
    let currentName = '';
    
    // 이메일 인증번호 발송
    $('#emailForm').on('submit', function(e) {
        e.preventDefault();
        
        const email = $('#userEmail').val();
        const name = $('#userName').val();
        
        currentEmail = email;
        currentName = name;
        
        $('#sendEmailBtn').prop('disabled', true).text('발송 중...');
        
        $.ajax({
            url: 'sendVerificationCode',
            type: 'POST',
            data: {
                email: email,
                name: name
            },
            success: function(response) {
                $('#sendEmailBtn').prop('disabled', false).text('인증번호 발송');
                
                if(response === 'SUCCESS') {
                    showVerificationSection();
                    startTimer();
                    markStepCompleted(1);
                    markStepCompleted(2);
                } else if(response === 'USER_NOT_FOUND') {
                    showAlert('danger', '입력하신 정보와 일치하는 사용자가 없습니다.');
                } else if(response === 'EMAIL_SEND_FAILED') {
                    showAlert('danger', '이메일 발송에 실패했습니다. 네트워크 연결을 확인하고 다시 시도해주세요.');
                } else {
                    showAlert('danger', '오류가 발생했습니다. 다시 시도해주세요.');
                }
            },
            error: function() {
                $('#sendEmailBtn').prop('disabled', false).text('인증번호 발송');
                showAlert('danger', '서버 오류가 발생했습니다. 잠시 후 다시 시도해주세요.');
            }
        });
    });
    
    // 인증번호 확인
    $('#verificationForm').on('submit', function(e) {
        e.preventDefault();
        
        const code = $('#verificationCode').val();
        
        if(code.length !== 6) {
            showAlert('danger', '인증번호는 6자리입니다.');
            return;
        }
        
        $('#verifyBtn').prop('disabled', true).text('확인 중...');
        
        $.ajax({
            url: 'verifyEmailCode',
            type: 'POST',
            data: {
                email: currentEmail,
                name: currentName,
                verificationCode: code
            },
            success: function(response) {
                $('#verifyBtn').prop('disabled', false).text('인증 확인');
                
                if(response.success) {
                    clearInterval(timerInterval);
                    markStepCompleted(3);
                    showAlert('success', '✅ 이메일 인증이 완료되었습니다!');
                    
                    // 성공 후 처리 (예: 다음 페이지로 이동)
                    setTimeout(() => {
                        window.location.href = 'LoginUser.jsp';
                    }, 2000);
                    
                } else {
                    showAlert('danger', response.message || '인증번호가 올바르지 않습니다.');
                }
            },
            error: function() {
                $('#verifyBtn').prop('disabled', false).text('인증 확인');
                showAlert('danger', '인증 확인 중 오류가 발생했습니다.');
            }
        });
    });
    
    // 인증번호 재발송
    $('#resendBtn').on('click', function() {
        $(this).prop('disabled', true).text('발송 중...');
        
        $.ajax({
            url: 'sendVerificationCode',
            type: 'POST',
            data: {
                email: currentEmail,
                name: currentName
            },
            success: function(response) {
                $('#resendBtn').prop('disabled', false).text('재발송');
                
                if(response === 'SUCCESS') {
                    showAlert('success', '인증번호가 재발송되었습니다.');
                    timeLeft = 300; // 타이머 리셋
                    startTimer();
                } else {
                    showAlert('danger', '재발송에 실패했습니다. 다시 시도해주세요.');
                }
            },
            error: function() {
                $('#resendBtn').prop('disabled', false).text('재발송');
                showAlert('danger', '재발송 중 오류가 발생했습니다.');
            }
        });
        
        // 3초간 버튼 비활성화
        setTimeout(() => {
            $('#resendBtn').prop('disabled', false);
        }, 3000);
    });
    
    // 인증번호 입력 시 자동 형식화
    $('#verificationCode').on('input', function() {
        let value = $(this).val().replace(/\D/g, ''); // 숫자만 남기기
        if(value.length > 6) value = value.substr(0, 6);
        $(this).val(value);
    });
    
    function showVerificationSection() {
        $('#verificationSection').addClass('active');
        $('#sentEmailAddress').text(currentEmail);
        $('html, body').animate({
            scrollTop: $('#verificationSection').offset().top - 50
        }, 500);
    }
    
    function startTimer() {
        clearInterval(timerInterval);
        timeLeft = 300;
        
        timerInterval = setInterval(() => {
            timeLeft--;
            const minutes = Math.floor(timeLeft / 60);
            const seconds = timeLeft % 60;
            
            $('#timer').text(`유효시간: ${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`);
            
            if(timeLeft <= 0) {
                clearInterval(timerInterval);
                $('#timer').text('인증번호가 만료되었습니다. 재발송해주세요.');
                $('#verifyBtn').prop('disabled', true);
            }
        }, 1000);
    }
    
    function markStepCompleted(stepNumber) {
        $(`#step${stepNumber}`).addClass('step-completed');
    }
    
    function showAlert(type, message) {
        const alertHtml = `<div class="alert alert-${type}">${message}</div>`;
        $('#resultMessage').html(alertHtml);
        
        $('html, body').animate({
            scrollTop: $('#resultMessage').offset().top - 50
        }, 300);
        
        // 5초 후 알림 제거 (성공 메시지 제외)
        if(type !== 'success') {
            setTimeout(() => {
                $('#resultMessage').fadeOut();
            }, 5000);
        }
    }
    
    // 페이지 언로드 시 타이머 정리
    $(window).on('beforeunload', function() {
        clearInterval(timerInterval);
    });
</script>
</head>
<body>
    <div class="container">
        <h2 style="text-align: center; color: #333; margin-bottom: 30px;">이메일 인증</h2>
        
        <div class="steps">
            <div class="step" id="step1">
                <div class="step-number">1</div>
                <div>이메일 주소 입력</div>
            </div>
            <div class="step" id="step2">
                <div class="step-number">2</div>
                <div>인증번호 발송</div>
            </div>
            <div class="step" id="step3">
                <div class="step-number">3</div>
                <div>인증번호 입력 및 확인</div>
            </div>
        </div>
        
        <!-- 이메일 입력 섹션 -->
        <div id="emailSection">
            <form id="emailForm">
                <div class="form-group">
                    <label for="userEmail">이메일 주소:</label>
                    <input type="email" id="userEmail" name="email" placeholder="example@email.com" required>
                </div>
                <div class="form-group">
                    <label for="userName">이름:</label>
                    <input type="text" id="userName" name="name" placeholder="홍길동" required>
                </div>
                <button type="submit" id="sendEmailBtn" class="btn btn-primary">인증번호 발송</button>
            </form>
        </div>
        
        <!-- 인증번호 입력 섹션 -->
        <div class="verification-section" id="verificationSection">
            <div class="email-info">
                <strong>📧 인증번호 발송됨</strong><br>
                <span id="sentEmailAddress"></span>으로 인증번호가 발송되었습니다.<br>
                <small>인증번호가 오지 않았다면 스팸함을 확인해보세요.</small>
            </div>
            
            <div class="alert alert-info">
                <strong>안내:</strong> 인증번호는 5분간 유효합니다.
                <div class="timer" id="timer">유효시간: 05:00</div>
            </div>
            
            <form id="verificationForm">
                <div class="form-group">
                    <label for="verificationCode">인증번호 (6자리):</label>
                    <input type="text" id="verificationCode" name="verificationCode" 
                           placeholder="123456" maxlength="6" required>
                </div>
                
                <div style="text-align: center;">
                    <button type="submit" id="verifyBtn" class="btn btn-success">인증 확인</button>
                    <button type="button" id="resendBtn" class="btn btn-secondary">재발송</button>
                </div>
            </form>
        </div>
        
        <!-- 결과 메시지 -->
        <div id="resultMessage"></div>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="LoginUser.jsp">로그인으로 돌아가기</a>
        </div>
    </div>

</body>
</html>