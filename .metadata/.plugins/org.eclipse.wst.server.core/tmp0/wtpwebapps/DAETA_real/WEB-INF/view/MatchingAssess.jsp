<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
	String worker = request.getParameter("worker");
	String matchingId = request.getParameter("matchingId");
	
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>출석/평가 모달</title>
<style>
/* * {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  background: #f5f5f5;
  padding: 40px;
}
 */
/* 모달 오버레이 */
.modal-overlay {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5);
  z-index: 1000;
  justify-content: center;
  align-items: center;
}

.modal-overlay.active {
  display: flex;
}

/* 모달 컨테이너 */
.modal {
  background: white;
  border-radius: 16px;
  padding: 40px;
  min-width: 400px;
  max-width: 500px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
  animation: modalSlideUp 0.3s ease;
}

@keyframes modalSlideUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 모달 헤더 */
.modal-header {
  text-align: center;
  margin-bottom: 30px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #2c3e50;
}

.user-name {
  color: #6b46c1;
}

/* 섹션 */
.modal-section {
  margin-bottom: 30px;
}

.modal-section:last-child {
  margin-bottom: 0;
}

.section-label {
  font-size: 14px;
  font-weight: 600;
  color: #495057;
  margin-bottom: 15px;
  display: block;
}

/* 버튼 그룹 */
.button-group {
  display: flex;
  gap: 15px;
  justify-content: center;
}

/* 선택 버튼 */
.option-btn {
  flex: 1;
  padding: 20px;
  background: #f8f9fa;
  border: 3px solid #dee2e6;
  border-radius: 16px;
  cursor: pointer;
  transition: all 0.2s;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
}

.option-btn:hover {
  border-color: #adb5bd;
  background: #fff;
  transform: translateY(-2px);
}

.option-btn.selected {
  border-color: #6b46c1;
  background: #f8f9ff;
}

/* 아이콘 */
.option-icon {
  font-size: 48px;
  line-height: 1;
}

.option-text {
  font-size: 13px;
  font-weight: 600;
  color: #495057;
}

/* 출석 아이콘 색상 */
.option-btn[data-value="AT001"] .option-icon {
  color: #52c41a;
}

.option-btn[data-value="AT002"] .option-icon {
  color: #faad14;
}

.option-btn[data-value="AT003"] .option-icon {
  color: #ff4d4f;
}

/* 평가 아이콘 색상 */
.option-btn[data-value="0"] .option-icon {
  color: #1890ff;
}

.option-btn[data-value="1"] .option-icon {
  color: #8c8c8c;
}

/* 액션 버튼 */
.modal-actions {
  display: flex;
  gap: 10px;
  margin-top: 30px;
}

.action-btn {
  flex: 1;
  padding: 12px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s;
}

.btn-submit {
  background: #6b46c1;
  color: white;
}

.btn-submit:hover {
  background: #5a3aa8;
}

.btn-cancel {
  background: #f8f9fa;
  color: #495057;
}

.btn-cancel:hover {
  background: #e9ecef;
}

/* 데모 버튼 */
.demo-btn {
  padding: 15px 30px;
  background: #6b46c1;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s;
}

.demo-btn:hover {
  background: #5a3aa8;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(107, 70, 193, 0.3);
}

.demo-area {
  text-align: center;
}

/* 반응형 */
@media (max-width: 768px) {
  .modal {
    min-width: 90%;
    padding: 30px 20px;
  }

  .button-group {
    gap: 10px;
  }

  .option-btn {
    padding: 15px;
  }

  .option-icon {
    font-size: 36px;
  }

  .option-text {
    font-size: 12px;
  }
}
</style>
</head>
<body>

<div class="demo-area">
  <button class="demo-btn" onclick="openModal('<%=worker%>')">출석/평가 입력</button>
</div>

<!-- 모달 -->
<div class="modal-overlay" id="modalOverlay">
  <div class="modal">
    <div class="modal-header">
      <h2 class="modal-title">
        <span class="user-name" id="userName">사용자</span> 님은 어떠셨나요?
      </h2>
    </div>

    <!-- 출석 섹션 -->
    <div class="modal-section">
      <label class="section-label">출석</label>
      <div class="button-group">
        <button class="option-btn" data-type="attendance" data-value="AT001" onclick="selectOption(this)">
          <div class="option-icon">✓</div>
          <div class="option-text">출석</div>
        </button>
        <button class="option-btn" data-type="attendance" data-value="AT002" onclick="selectOption(this)">
          <div class="option-icon">△</div>
          <div class="option-text">지각</div>
        </button>
        <button class="option-btn" data-type="attendance" data-value="AT003" onclick="selectOption(this)">
          <div class="option-icon">✕</div>
          <div class="option-text">결석</div>
        </button>
      </div>
    </div>

    <!-- 평가 섹션 -->
    <div class="modal-section">
      <label class="section-label">평가</label>
      <div class="button-group">
        <button class="option-btn" data-type="evaluation" data-value="0" onclick="selectOption(this)">
          <div class="option-icon">👍</div>
          <div class="option-text">좋아요</div>
        </button>
        <button class="option-btn" data-type="evaluation" data-value="1" onclick="selectOption(this)">
          <div class="option-icon">👎</div>
          <div class="option-text">싫어요</div>
        </button>
      </div>
    </div>

    <!-- 액션 버튼 -->
    <div class="modal-actions">
      <button class="action-btn btn-cancel" onclick="closeModal()">취소</button>
      <button class="action-btn btn-submit" onclick="submitModal()">확인</button>
    </div>
  </div>
</div>

<form id="attendanceForm" action="<%=cp%>/matchingassesswrite.do" method="get">
  <input type="hidden" name="att" id="attendanceInput">
  <input type="hidden" name="review" id="evaluationInput">
  <input type="hidden" name="matchingId" id="matchingIdInput">
</form>

<script>
let selectedData = {
  attendance: null,
  evaluation: null,
  userName: null
};

function openModal(userName, matchingId) {
  selectedData.userName = userName;
  document.getElementById('userName').textContent = userName;
  document.getElementById('modalOverlay').classList.add('active');
  
  // 초기화
  document.querySelectorAll('.option-btn').forEach(btn => {
    btn.classList.remove('selected');
  });
  selectedData.attendance = null;
  selectedData.evaluation = null;

}

function closeModal() {
  document.getElementById('modalOverlay').classList.remove('active');
}

function selectOption(button) {
	  const type = button.dataset.type;
	  const value = button.dataset.value;
	  
	  console.log('선택됨:', type, value);
	  
	  // 이미 선택된 버튼을 다시 클릭하면 선택 해제
	  if (button.classList.contains('selected')) {
	    button.classList.remove('selected');
	    selectedData[type] = null;
	    console.log('선택 해제됨');
	    return;
	  }
	  
	  // 같은 타입의 모든 버튼 찾기 - 더 명확한 방법
	  const allButtons = document.querySelectorAll('.option-btn');
	  allButtons.forEach(btn => {
	    // 같은 타입이면 selected 제거
	    if (btn.dataset.type === type) {
	      btn.classList.remove('selected');
	      console.log('제거:', btn.dataset.value); // 디버깅용
	    }
	  });
	  
	  // 현재 버튼 선택
	  button.classList.add('selected');
	  selectedData[type] = value;
	  console.log('현재 선택:', selectedData);
	}
function submitModal() {
  if (!selectedData.attendance || !selectedData.evaluation) {
    alert('출석과 평가를 모두 선택해주세요.');
    return;
  }
  
  // 선택된 값 출력 (실제로는 서버로 전송)
  document.getElementById('attendanceInput').value = selectedData.attendance;
  document.getElementById('evaluationInput').value = selectedData.evaluation;
  document.getElementById('matchingIdInput').value = '<%=matchingId%>';

  document.getElementById('attendanceForm').submit();
  
  closeModal();
}

function getKoreanText(value) {
  const textMap = {
    present: '출석',
    late: '지각',
    absent: '결석',
    like: '좋아요',
    dislike: '싫어요'
  };
  return textMap[value] || value;
}

// 오버레이 클릭시 모달 닫기
document.getElementById('modalOverlay').addEventListener('click', function(e) {
  if (e.target === this) {
    closeModal();
  }
});

// ESC 키로 모달 닫기
document.addEventListener('keydown', function(e) {
  if (e.key === 'Escape') {
    closeModal();
  }
});
</script>

</body>
</html>