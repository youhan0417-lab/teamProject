<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>공고 등록 - 대타</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Pretendard', -apple-system, BlinkMacSystemFont, system-ui, Roboto, sans-serif;
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }

        /* 진행 단계 표시 */
        .progress-bar {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .progress-steps {
            display: flex;
            justify-content: space-between;
            position: relative;
        }

        .progress-steps::before {
            content: '';
            position: absolute;
            top: 20px;
            left: 0;
            right: 0;
            height: 4px;
            background: #e9ecef;
            z-index: 0;
        }

        .progress-line {
            position: absolute;
            top: 20px;
            left: 0;
            height: 4px;
            background: #4a90e2;
            z-index: 1;
            transition: width 0.3s;
        }

        .step {
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
            z-index: 2;
        }

        .step-number {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #e9ecef;
            color: #868e96;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            margin-bottom: 8px;
            transition: all 0.3s;
        }

        .step.active .step-number {
            background: #4a90e2;
            color: white;
        }

        .step.completed .step-number {
            background: #51cf66;
            color: white;
        }

        .step-label {
            font-size: 14px;
            color: #868e96;
            font-weight: 600;
        }

        .step.active .step-label {
            color: #4a90e2;
        }

        /* 페이지 헤더 */
        .page-header {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .page-header h1 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            color: #1a1a1a;
        }

        .page-header p {
            color: #666;
            font-size: 15px;
        }

        /* 폼 카드 */
        .form-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }

        .form-section {
            margin-bottom: 32px;
        }

        .form-section:last-child {
            margin-bottom: 0;
        }

        .section-title {
            font-size: 18px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title .icon {
            font-size: 22px;
        }

        /* 매장/개인 선택 */
        .type-selector {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 30px;
        }

        .type-option {
            padding: 20px;
            border: 3px solid #e1e8ed;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            background: white;
        }

        .type-option:hover {
            border-color: #4a90e2;
            background: #f8f9fa;
        }

        .type-option.active {
            border-color: #4a90e2;
            background: #e7f5ff;
        }

        .type-option .icon {
            font-size: 40px;
            margin-bottom: 10px;
        }

        .type-option .label {
            font-size: 16px;
            font-weight: 600;
            color: #1a1a1a;
        }

        /* 매장 선택 */
        .store-list {
            display: grid;
            gap: 12px;
        }

        .store-item {
            padding: 16px;
            border: 2px solid #e1e8ed;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .store-item:hover {
            border-color: #4a90e2;
            background: #f8f9fa;
        }

        .store-item.active {
            border-color: #4a90e2;
            background: #e7f5ff;
        }

        .store-item .radio {
            width: 20px;
            height: 20px;
            border: 2px solid #dee2e6;
            border-radius: 50%;
            position: relative;
        }

        .store-item.active .radio {
            border-color: #4a90e2;
        }

        .store-item.active .radio::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 10px;
            height: 10px;
            background: #4a90e2;
            border-radius: 50%;
        }

        .store-info {
            flex: 1;
        }

        .store-name {
            font-size: 16px;
            font-weight: 600;
            color: #1a1a1a;
            margin-bottom: 4px;
        }

        .store-detail {
            font-size: 13px;
            color: #868e96;
        }

        .add-store-btn {
            width: 100%;
            padding: 16px;
            border: 2px dashed #dee2e6;
            background: white;
            border-radius: 10px;
            color: #4a90e2;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .add-store-btn:hover {
            border-color: #4a90e2;
            background: #f8f9fa;
        }

        /* 폼 그룹 */
        .form-group {
            margin-bottom: 24px;
        }

        .form-label {
            display: block;
            font-size: 15px;
            font-weight: 600;
            color: #495057;
            margin-bottom: 10px;
        }

        .form-label .required {
            color: #ff6b6b;
            margin-left: 4px;
        }

        .form-input,
        .form-textarea,
        .form-select {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
            font-family: inherit;
        }

        .form-input:focus,
        .form-textarea:focus,
        .form-select:focus {
            outline: none;
            border-color: #4a90e2;
            box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
        }

        .form-textarea {
            resize: vertical;
            min-height: 120px;
        }

        .form-hint {
            font-size: 13px;
            color: #868e96;
            margin-top: 6px;
        }

        .form-error {
            font-size: 13px;
            color: #ff6b6b;
            margin-top: 6px;
            display: none;
        }

        .form-group.error .form-error {
            display: block;
        }

        .form-group.error .form-input,
        .form-group.error .form-textarea,
        .form-group.error .form-select {
            border-color: #ff6b6b;
        }

        /* 날짜/시간 입력 */
        .datetime-group {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 12px;
        }

        /* 이미지 업로드 */
        .image-upload {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .image-preview {
            position: relative;
            width: 120px;
            height: 120px;
            border-radius: 10px;
            overflow: hidden;
            border: 2px solid #e1e8ed;
        }

        .image-preview img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .image-remove {
            position: absolute;
            top: 5px;
            right: 5px;
            width: 28px;
            height: 28px;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            border: none;
            border-radius: 50%;
            cursor: pointer;
            font-size: 16px;
        }

        .image-add-btn {
            width: 120px;
            height: 120px;
            border: 2px dashed #dee2e6;
            border-radius: 10px;
            background: white;
            cursor: pointer;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
        }

        .image-add-btn:hover {
            border-color: #4a90e2;
            background: #f8f9fa;
        }

        .image-add-btn .icon {
            font-size: 32px;
            color: #adb5bd;
            margin-bottom: 8px;
        }

        .image-add-btn .text {
            font-size: 13px;
            color: #868e96;
        }

        /* 급여 입력 */
        .salary-input-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .salary-input {
            flex: 1;
        }

        .salary-unit {
            font-size: 15px;
            font-weight: 600;
            color: #495057;
        }

        .min-wage-info {
            padding: 12px 16px;
            background: #fff3bf;
            border-radius: 8px;
            font-size: 14px;
            color: #f08c00;
            margin-top: 10px;
        }

        /* 액션 버튼 */
        .action-buttons {
            position: sticky;
            bottom: 0;
            background: white;
            padding: 20px 30px;
            border-top: 1px solid #e9ecef;
            display: flex;
            gap: 12px;
            margin: -30px -30px 0;
            border-radius: 0 0 12px 12px;
        }

        .btn {
            flex: 1;
            padding: 16px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-secondary {
            background: #f8f9fa;
            color: #495057;
            border: 2px solid #e1e8ed;
        }

        .btn-secondary:hover {
            background: #e9ecef;
        }

        .btn-primary {
            background: #4a90e2;
            color: white;
        }

        .btn-primary:hover {
            background: #357abd;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.3);
        }

        .btn-primary:disabled {
            background: #adb5bd;
            cursor: not-allowed;
            transform: none;
        }

        /* 반응형 */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .progress-steps {
                font-size: 12px;
            }

            .step-number {
                width: 32px;
                height: 32px;
                font-size: 14px;
            }

            .page-header {
                padding: 20px;
            }

            .page-header h1 {
                font-size: 24px;
            }

            .form-card {
                padding: 20px;
            }

            .type-selector {
                grid-template-columns: 1fr;
            }

            .datetime-group {
                grid-template-columns: 1fr;
            }

            .action-buttons {
                flex-direction: column;
                margin: -20px -20px 0;
            }
        }
    </style>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script type="text/javascript" src="http://code.jquery.com/jquery.min.js"></script>
<script type="text/javascript" src="<%=cp %>/js/jquery-ui.js"></script>
<script>
function searchAddress() {
    new daum.Postcode({
        oncomplete: function(data) {
            document.getElementById('roadAddress').value = data.roadAddress;
            document.getElementById('postcode').value = data.zonecode;
        }
    }).open();
}

function toggleSalaryType() {
    const payType = document.querySelector('input[name="payType"]:checked').value;
    const hourly = document.getElementById('hourlySection');
    const perTask = document.getElementById('perTaskSection');
    const hourlyInput = document.querySelector('input[name="salary"]');
    const perTaskInput = document.querySelector('input[name="taskPay"]');

    if (payType === 'hourly') {
        hourly.style.display = 'block';
        perTask.style.display = 'none';
        hourlyInput.required = true;
        perTaskInput.required = false;
    } else {
        hourly.style.display = 'none';
        perTask.style.display = 'block';
        hourlyInput.required = false;
        perTaskInput.required = true;
    }
}
</script>

</head>
<body>
<div>
	<c:import url="TopMenu.jsp"></c:import>
</div>
    <div class="container">


        <!-- 페이지 헤더 -->
        <div class="page-header">
            <h1>개인 공고 등록</h1>
            <p>대체 인력이 필요한 공고를 등록해주세요</p>
        </div>

        <!-- 폼 -->
        <form id="jobRegisterForm" action="/job/register" method="post" enctype="multipart/form-data">
            
            <!-- 1단계: 기본 정보 -->
            <div class="form-card" id="formStep1">
                


                <!-- 공고 제목 -->
                <div class="form-section">
                    <div class="form-group">
                        <label class="form-label">
                            공고 제목<span class="required">*</span>
                        </label>
                        <input type="text" name="title" class="form-input" 
                               placeholder="예: 주말 카페 바리스타 급구합니다" required>
                        <div class="form-hint">구체적이고 명확한 제목을 입력해주세요</div>
                        <div class="form-error">제목을 입력해주세요</div>
                    </div>
                </div>
                

                <!-- 업무 내용 -->
                <div class="form-section">
                    <div class="form-group">
                        <label class="form-label">
                            업무 내용 및 필수사항<span class="required">*</span>
                        </label>
                        <textarea name="description" class="form-textarea" 
                                  placeholder="담당하실 업무에 대해 상세히 작성해주세요" required></textarea>
                        <div class="form-hint">업무 내용, 근무 환경 등을 자세히 작성하면 지원율이 높아집니다</div>
                        <div class="form-error">업무 내용을 입력해주세요</div>
                    </div>
                </div>

                <!-- 근무 정보 -->
                <div class="form-section">
                    <div class="section-title">
                        <span class="icon">📅</span>
                        근무 정보
                    </div>

                    <!-- 주소 -->
               
                  <div id="addressSection" >
                  <div class="form-group">
                     <label class="form-label">주소 검색</label>
                     <div class="address-search-wrapper">
                        <input type="text" class="form-input" id="roadAddress"
                           name="roadAddress" placeholder="주소 검색 버튼을 눌러주세요" readonly>
                        <button type="button" class="btn-search"
                           onclick="searchAddress()">🔍 주소 검색</button>
                     </div>
                  </div>

                  <div class="form-group">
                     <label class="form-label">우편번호</label> <input type="text"
                        class="form-input" id="postcode" name="postcode" readonly>
                  </div>
                  
                 <div class="form-group">
                     <label class="form-label">상세주소</label> <input type="text"
                        class="form-input" id="postcode" name="postcode" readonly>
                  </div>
               </div>

                    <!-- 날짜 및 시간 -->
                    <div class="form-group">
                        <label class="form-label">
                            근무 날짜 및 시간<span class="required">*</span>
                        </label>
                        <div class="datetime-group">
                            <input type="date" name="workDate" class="form-input"  required>
                            <input type="time" name="startTime" class="form-input"  step="1800" required>
                            <input type="time" name="endTime" class="form-input" step="1800" required>
                        </div>
                        <div class="form-hint">공고는 업무일 기준 최대 3일 전부터 등록 가능합니다</div>
                        <div class="form-error">날짜와 시간을 모두 입력해주세요</div>
                    </div>

                    <!-- 모집 인원 -->
                    <div class="form-group">
                        <label class="form-label">
                            모집 인원<span class="required">*</span>
                        </label>
                        <input type="number" name="recruitCount" class="form-input" 
                               min="1" value="1" required>
                        <div class="form-error">모집 인원을 입력해주세요</div>
                    </div>
                </div>

					<!-- 💰 급여 정보 -->
					<div class="form-section">
						<div class="section-title">
							<span class="icon">💰</span> 급여 정보
						</div>

						<!-- 급여 형태 선택 -->
						<div class="form-group">
							<label class="form-label"> 급여 형태<span class="required">*</span>
							</label>
							<div style="display: flex; gap: 20px;">
								<label><input type="radio" name="payType" value="hourly"
									checked onchange="toggleSalaryType()"> 시급</label> <label><input
									type="radio" name="payType" value="perTask"
									onchange="toggleSalaryType()"> 건당</label>
							</div>
						</div>

						<!-- 시급 입력 영역 -->
						<div id="hourlySection">
							<div class="form-group">
								<label class="form-label"> 시급<span class="required">*</span>
								</label>
								<div class="salary-input-group">
									<input type="number" name="salary"
										class="form-input salary-input" min="10030" step="10"
										placeholder="10,030" required> <span
										class="salary-unit">원</span>
								</div>
								<div class="min-wage-info">ℹ️ 2025년 최저시급: 10,030원</div>
								<div class="form-error">급여를 입력해주세요</div>
							</div>
						</div>

						<!-- 건당 입력 영역 -->
						<div id="perTaskSection" style="display: none;">
							<div class="form-group">
								<label class="form-label"> 건당 금액<span class="required">*</span>
								</label>
								<div class="salary-input-group">
									<input type="number" name="taskPay"
										class="form-input salary-input" min="0" step="100"
										placeholder="예: 5,000"> <span class="salary-unit">원
										/ 건</span>
								</div>
								<div class="form-hint">예: 배달 1건당, 판매 1건당 등</div>
							</div>
						</div>
					</div>

					<!-- 연락처 -->
                <div class="form-section">
                    <div class="form-group">
                        <label class="form-label">
                            연락처<span class="required">*</span>
                        </label>
                        <c:forEach items="${tel }" var="tel">
                        <input type="tel" name="phone" class="form-input" 
                               placeholder="010-1234-5678" pattern="[0-9]{3}-[0-9]{4}-[0-9]{4}" required value="${tel.tel }" readonly>
                        </c:forEach>
                        <div class="form-hint">매칭 후 공개됩니다</div>
                        <div class="form-error">올바른 연락처를 입력해주세요</div>
                    </div>
                </div>


                <!-- 액션 버튼 -->
                <div class="action-buttons">
                    <button type="button" class="btn btn-secondary" onclick="history.back()">
                        취소
                    </button>
                    <button type="button" class="btn btn-primary" onclick="goToStep2()">
                        등록 완료
                    </button>
                </div>
            </div>

		</div>
        </form>
    </div>

