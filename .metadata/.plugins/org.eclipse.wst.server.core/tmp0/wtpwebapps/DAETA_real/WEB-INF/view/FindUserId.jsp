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
<title>아이디 찾기</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/Login.css">
<style>
    .tab-menu {
        display: flex;
        margin-bottom: 20px;
    }
    
    .tab-btn {
        flex: 1;
        padding: 10px;
        border: 1px solid #ddd;
        background: #f5f5f5;
        cursor: pointer;
        border-radius: 5px 5px 0 0;
    }
    
    .tab-btn.active {
        background: #fff;
        border-bottom: 1px solid #fff;
        font-weight: bold;
    }
    
    .tab-content {
        display: none;
    }
    
    .tab-content.active {
        display: block;
    }
    
    #resultArea {
        text-align: center;
    }
    
    #resultMessage h3 {
        color: #7B68EE;
        margin-bottom: 15px;
    }
    
    #resultMessage p {
        margin: 10px 0;
    }
    
    #resultMessage strong {
        color: #333;
        font-size: 18px;
    }
</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script>
    // 탭 전환
    function showTab(tabName) 
    {
        // 버튼 비활성화
        $('.tab-btn').removeClass('active');
        $('.tab-content').removeClass('active');
        
        // 활성화
        if (tabName === 'email') 
        {
            $('.tab-btn').eq(0).addClass('active');
            $('#emailTab').addClass('active');
        } else 
        {
            $('.tab-btn').eq(1).addClass('active');
            $('#telTab').addClass('active');
        }
        
        // 숨기기
        $('#resultArea').hide();
    }
    
    // 이메일로 아이디 찾기
    function findIdByEmail() 
    {
        var name = $('#emailName').val();
        var email = $('#emailAddress').val();
        
        if (!name || !email) 
        {
            alert('모든 항목을 입력해주세요.');
            return;
        }
        
        $.ajax(
            {
            url: '<%=cp%>/findidbyemail.do',
            type: 'POST',
            data: 
            {
                name: name,
                email: email
            },
            success: function(result) 
            {
                if (result === 'SUCCESS') 
                {
                    $('#resultMessage').html(
                        '<h3>아이디 찾기 완료</h3>' +
                        '<p>입력하신 이메일 주소로 아이디 정보를 발송했습니다.</p>' +
                        '<p>메일을 확인해주세요.</p>'
                    );
                    $('#resultArea').show();
                    $('#emailTab').hide();
                    $('.tab-menu').hide();
                } else 
                {
                    alert('입력하신 정보와 일치하는 아이디를 찾을 수 없습니다.');
                }
            },
            error: function() 
            {
                alert('오류가 발생했습니다. 다시 시도해주세요.');
            }
        });
    }
    
    // 전화번호로 아이디 찾기
    function findIdByTel() 
    {
        var name = $('#telName').val();
        var tel = $('#telNumber').val();
        
        if (!name || !tel) 
        {
            alert('모든 항목을 입력해주세요.');
            return;
        }
        
        $.ajax(
            {
            url: '<%=cp%>/findidbytel.do',
            type: 'POST',
            data: 
            {
                name: name,
                tel: tel
            },
            success: function(result) 
            {
                if (result !== 'FAIL') 
                {
                    $('#resultMessage').html(
                        '<h3>아이디 찾기 완료</h3>' +
                        '<p>찾은 아이디: <strong>' + result + '</strong></p>' +
                        '<p>아이디를 확인하신 후 로그인해주세요.</p>'
                    );
                    $('#resultArea').show();
                    $('#telTab').hide();
                    $('.tab-menu').hide();
                } else 
                {
                    alert('입력하신 정보와 일치하는 아이디를 찾을 수 없습니다.');
                }
            },
            error: function() 
            {
                alert('오류가 발생했습니다. 다시 시도해주세요.');
            }
        });
    }
</script>
</head>
<body>

<div class="login-wrapper">
	<div class="login-header">
		<h2>아이디 찾기</h2>
		<p>가입시 입력한 정보로 아이디를 찾으세요</p>
	</div>
	
	<!-- 메뉴 바 -->
	<div class="tab-menu">
		<button class="tab-btn active" onclick="showTab('email')">이메일로 찾기</button>
		<button class="tab-btn" onclick="showTab('tel')">전화번호로 찾기</button>
	</div>
	
	<!-- 이메일로 아이디 찾기 -->
	<div id="emailTab" class="tab-content active">
		<div class="login-form">
			<form id="emailForm">
				<div class="form-group">
					<label><span>이름</span></label>
					<input type="text" id="emailName" name="name" placeholder="이름을 입력하세요" required>
				</div>
				
				<div class="form-group">
					<label><span>이메일</span></label>
					<input type="email" id="emailAddress" name="email" placeholder="이메일을 입력하세요" required>
				</div>
				
				<button type="button" class="btn-purple" onclick="findIdByEmail()">이메일로 아이디 찾기</button>
			</form>
		</div>
	</div>
	
	<!-- 전화번호로 아이디 찾기 -->
	<div id="telTab" class="tab-content">
		<div class="login-form">
			<form id="telForm">
				<div class="form-group">
					<label><span>이름</span></label>
					<input type="text" id="telName" name="name" placeholder="이름을 입력하세요" required>
				</div>
				
				<div class="form-group">
					<label><span>전화번호</span></label>
					<input type="tel" id="telNumber" name="tel" placeholder="전화번호를 입력하세요 (010-1234-5678)" required>
				</div>
				
				<button type="button" class="btn-purple" onclick="findIdByTel()">전화번호로 아이디 찾기</button>
			</form>
		</div>
	</div>
	
	<!-- 결과 -->
	<div id="resultArea" style="display:none;">
		<div class="login-form">
			<div id="resultMessage"></div>
			<button class="btn-outline" onclick="location.href='<%=cp%>/loginuser.do'">로그인하기</button>
		</div>
	</div>
	
	<div class="signup-section">
		<button class="btn-outline" onclick="location.href='<%=cp%>/loginuser.do'">로그인 페이지로 돌아가기</button>
	</div>
</div>

</body>
</html>