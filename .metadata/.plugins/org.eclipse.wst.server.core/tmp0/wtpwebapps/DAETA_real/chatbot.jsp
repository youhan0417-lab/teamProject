<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>사내 규정 AI 챗봇</title>
    <style>
        body { font-family: 'Malgun Gothic', sans-serif; background: #f4f7f6; display: flex; justify-content: center; padding-top: 50px; }
        .container { width: 600px; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; }
        
        /* 채팅창 스타일 */
        .chat-box { border: 1px solid #ddd; padding: 15px; min-height: 300px; max-height: 500px; overflow-y: auto; background: #fafafa; margin-bottom: 20px; border-radius: 5px; display: flex; flex-direction: column; gap: 10px;}
        .message { padding: 10px 15px; border-radius: 5px; max-width: 80%; line-height: 1.5; }
        .user { background: #dcf8c6; margin-left: auto; text-align: right; }
        .ai { background: #e8e8e8; margin-right: auto; }
        
        .input-group { display: flex; gap: 10px; }
        input[type="text"] { flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        button { padding: 10px 20px; background: #007bff; color: white; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #0056b3; }

        /* [추가됨] 로딩 애니메이션 스타일 */
        .loading-container { display: none; /* 기본적으로 숨김 */ margin-right: auto; background: #e8e8e8; padding: 10px; border-radius: 5px; width: fit-content; }
        .loading-dots { display: flex; gap: 5px; }
        .dot { width: 8px; height: 8px; background: #555; border-radius: 50%; animation: blink 1.4s infinite both; }
        .dot:nth-child(1) { animation-delay: -0.32s; }
        .dot:nth-child(2) { animation-delay: -0.16s; }
        
        @keyframes blink {
            0%, 80%, 100% { transform: scale(0); }
            40% { transform: scale(1); }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>DAETA Q&A 챗봇</h2>
    
    <div class="chat-box" id="chatBox">
        <%-- 답변이 있을 때만 표시 --%>
        <% 
            String q = (String) request.getAttribute("userQuestion");
            String a = (String) request.getAttribute("aiAnswer");
            
            if (q != null) { 
        %>
            <div class="message user">
                <strong>나:</strong> <%= q %>
            </div>
            <div class="message ai">
                <strong>AI:</strong> <%= a %>
            </div>
        <% 
            } else { 
        %>
            <div style="text-align:center; color: #888; margin-top: 100px;">
                궁금한 것들을 물어보세요!<br>
                (예: 회원가입 하는 법 알려줘)
            </div>
        <% 
            } 
        %>

        <div class="loading-container" id="loadingSpinner">
            <div class="loading-dots">
                <div class="dot"></div>
                <div class="dot"></div>
                <div class="dot"></div>
            </div>
        </div>
    </div>

    <form action="chat" method="post" class="input-group" onsubmit="showLoading()">
        <input type="text" name="question" placeholder="질문을 입력하세요..." required>
        <button type="submit" id="sendBtn">전송</button>
    </form>
</div>

<script>
    function showLoading() {
        // 1. 로딩바를 보여줍니다.
        const loadingDiv = document.getElementById("loadingSpinner");
        loadingDiv.style.display = "block";

        // 2. 채팅창 스크롤을 맨 아래로 내립니다 (로딩바가 보이게)
        const chatBox = document.getElementById("chatBox");
        chatBox.scrollTop = chatBox.scrollHeight;

        // 3. 버튼을 비활성화하여 중복 전송 방지 (선택사항)
        document.getElementById("sendBtn").disabled = true;
        document.getElementById("sendBtn").innerText = "...";
        
        // 이후 form이 submit 되면서 서버 처리가 끝나면 페이지가 새로고침 됩니다.
    }
</script>

</body>
</html>