<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>RequestCompleted.jsp</title>
<link rel="stylesheet" type = "text/css" href="<%=cp%>/css/main.css">
<style type="text/css">
    body {
        font-family: 'Malgun Gothic', Arial, sans-serif;
        background-color: #f4f7f6;
        color: #333;
        margin: 0;
        padding: 0;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        text-align: center;
    }
    
    .message-box {
        background-color: #fff;
        padding: 40px 60px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        border: 2px solid #8b4c9e;
    }
    
    h1 {
        color: #8b4c9e;
        font-size: 32px;
        margin-bottom: 30px;
    }

    .return-button {
        background-color: #8b4c9e;
        color: white;
        border: none;
        padding: 12px 25px;
        border-radius: 8px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        transition: all 0.2s;
        margin-top: 20px;
    }

    .return-button:hover {
        background-color: #6a3a79;
        transform: translateY(-2px);
    }
</style>
</head>
<body>

<div class="message-box">
    <h1>요청이 완료되었습니다</h1>

    <button class="return-button" type="button" onclick="location.href='talentlist.do'">
        목록으로 돌아가기
    </button>
</div>

</body>
</html>