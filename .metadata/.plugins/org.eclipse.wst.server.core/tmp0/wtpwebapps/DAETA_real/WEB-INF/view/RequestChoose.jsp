<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>의뢰 등록 - 대타</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Pretendard', -apple-system, BlinkMacSystemFont, system-ui,
		Roboto, sans-serif;
	background-color: #f8f9fa;
	color: #333;
	line-height: 1.6;
	min-height: 100vh;
}

.container {
	max-width: 700px;
	width: 100%;
	padding: 20px;
	margin: 0 auto; /* 수평 중앙 */
}

/* 페이지 헤더 */
.page-header {
	text-align: center;
	margin-bottom: 40px;
}

.page-header h1 {
	font-size: 32px;
	font-weight: 700;
	margin-bottom: 12px;
	color: #1a1a1a;
}

.page-header p {
	color: #666;
	font-size: 16px;
}

/* 메인 카드 */
.main-card {
	background: white;
	border-radius: 20px;
	padding: 40px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

/* 섹션 타이틀 */
.section-title {
	font-size: 20px;
	font-weight: 700;
	color: #1a1a1a;
	margin-bottom: 24px;
	display: flex;
	align-items: center;
	gap: 10px;
}

.section-title .icon {
	font-size: 24px;
}

/* 공고 유형 선택 */
.type-selector {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 20px;
	margin-bottom: 40px;
}

.type-option {
	padding: 40px 30px;
	border: 3px solid #e1e8ed;
	border-radius: 16px;
	text-align: center;
	cursor: pointer;
	transition: all 0.3s;
	background: white;
	position: relative;
}

.type-option:hover {
	border-color: #4a90e2;
	background: #f8fbff;
	transform: translateY(-4px);
	box-shadow: 0 8px 20px rgba(74, 144, 226, 0.15);
}

.type-option.active {
	border-color: #4a90e2;
	background: #e7f5ff;
	box-shadow: 0 8px 20px rgba(74, 144, 226, 0.2);
}

.type-option .icon {
	font-size: 56px;
	margin-bottom: 16px;
	display: block;
}

.type-option .label {
	font-size: 20px;
	font-weight: 700;
	color: #1a1a1a;
	margin-bottom: 8px;
}

.type-option .description {
	font-size: 14px;
	color: #666;
	line-height: 1.5;
}

.type-option .check-icon {
	position: absolute;
	top: 16px;
	right: 16px;
	width: 28px;
	height: 28px;
	background: #4a90e2;
	border-radius: 50%;
	display: none;
	align-items: center;
	justify-content: center;
	color: white;
	font-size: 16px;
}

.type-option.active .check-icon {
	display: flex;
}

/* 매장 선택 섹션 */
.store-section {
	display: none;
}

.store-section.active {
	display: block;
}

.store-list {
	display: grid;
	gap: 16px;
	margin-bottom: 24px;
	max-height: 400px;
	overflow-y: auto;
	padding: 4px;
}

.store-list::-webkit-scrollbar {
	width: 8px;
}

.store-list::-webkit-scrollbar-track {
	background: #f1f3f5;
	border-radius: 4px;
}

.store-list::-webkit-scrollbar-thumb {
	background: #ced4da;
	border-radius: 4px;
}

.store-item {
	padding: 20px;
	border: 3px solid #e1e8ed;
	border-radius: 12px;
	cursor: pointer;
	transition: all 0.3s;
	display: flex;
	align-items: center;
	gap: 16px;
	background: white;
}

.store-item:hover {
	border-color: #4a90e2;
	background: #f8fbff;
	transform: translateX(4px);
}

.store-item.active {
	border-color: #4a90e2;
	background: #e7f5ff;
	box-shadow: 0 4px 12px rgba(74, 144, 226, 0.15);
}

.store-item .radio {
	width: 24px;
	height: 24px;
	border: 3px solid #dee2e6;
	border-radius: 50%;
	position: relative;
	flex-shrink: 0;
	transition: all 0.3s;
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
	width: 12px;
	height: 12px;
	background: #4a90e2;
	border-radius: 50%;
}

.store-profile {
	width: 60px;
	height: 60px;
	border-radius: 10px;
	object-fit: cover;
	background: #e9ecef;
	flex-shrink: 0;
}

.store-info {
	flex: 1;
}

.store-name {
	font-size: 18px;
	font-weight: 700;
	color: #1a1a1a;
	margin-bottom: 6px;
}

.store-detail {
	font-size: 14px;
	color: #868e96;
	display: flex;
	gap: 12px;
	flex-wrap: wrap;
}

.store-detail-item {
	display: flex;
	align-items: center;
	gap: 4px;
}

/* 매장 추가 버튼 */
.add-store-btn {
	width: 100%;
	padding: 20px;
	border: 3px dashed #dee2e6;
	background: white;
	border-radius: 12px;
	color: #4a90e2;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	transition: all 0.3s;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
}

.add-store-btn:hover {
	border-color: #4a90e2;
	background: #f8fbff;
}

.add-store-btn .icon {
	font-size: 24px;
}

/* 다음 버튼 */
.next-button {
	width: 100%;
	padding: 18px;
	background: #4a90e2;
	color: white;
	border: none;
	border-radius: 12px;
	font-size: 18px;
	font-weight: 700;
	cursor: pointer;
	transition: all 0.3s;
	margin-top: 32px;
}

.next-button
:hover
:not
 
(
:disabled
 
)
{
background
:
 
#357abd
;

	
transform
:
 
translateY
(-2px);

	
box-shadow
:
 
0
8
px
 
20
px
 
rgba
(74
,
144,
226,
0
.3
);


}
.next-button:disabled {
	background: #adb5bd;
	cursor: not-allowed;
}

/* 뒤로가기 버튼 */
.back-btn {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	padding: 10px 20px;
	background: white;
	border: 2px solid #e1e8ed;
	border-radius: 8px;
	font-size: 14px;
	font-weight: 600;
	color: #495057;
	cursor: pointer;
	transition: all 0.3s;
	margin-bottom: 20px;
	text-decoration: none;
}

.back-btn:hover {
	border-color: #4a90e2;
	color: #4a90e2;
}

/* 빈 상태 */
.empty-state {
	padding: 60px 20px;
	text-align: center;
	background: #f8f9fa;
	border-radius: 12px;
	margin-bottom: 20px;
}

.empty-state .icon {
	font-size: 64px;
	margin-bottom: 16px;
	opacity: 0.5;
}

.empty-state h3 {
	font-size: 18px;
	color: #495057;
	margin-bottom: 8px;
}

.empty-state p {
	font-size: 14px;
	color: #868e96;
}

/* 반응형 */
@media ( max-width : 768px) {
	body {
		align-items: flex-start;
		padding-top: 20px;
	}
	.container {
		padding: 15px;
	}
	.page-header h1 {
		font-size: 28px;
	}
	.main-card {
		padding: 24px;
	}
	.type-selector {
		grid-template-columns: 1fr;
		gap: 16px;
	}
	.type-option {
		padding: 30px 20px;
	}
	.type-option .icon {
		font-size: 48px;
	}
	.store-item {
		flex-direction: column;
		text-align: center;
	}
	.store-detail {
		justify-content: center;
	}
}
</style>


<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
let selectedType = null;
let selectedStoreId = null;

// 공고 유형 선택
function selectType(type) {
    selectedType = type;
    $('.type-option').removeClass('active');

    if (type === 'store') {
        $('#storeType').addClass('active');
        $('#storeSection').addClass('active');
        $('#storeNext').prop('disabled', true); // 매장 선택 후 활성화
        $('#personalForm').hide();
        $('#storeForm').show();
    } else if (type === 'personal') {
        $('#personalType').addClass('active');
        $('#storeSection').removeClass('active');
        selectedStoreId = null;
        $('#storeForm').hide();
        $('#personalForm').show();
    }
}

// 매장 선택
function selectStore(storeId) {
    selectedStoreId = storeId;
    $('#storeId').val(storeId);
    $('.store-item').removeClass('active');
    $('.store-item[store-id="' + storeId + '"]').addClass('active');

    if (selectedStoreId) {
        $('#storeNext').prop('disabled', false);
    }
}

// 페이지 로드 시 개인 form 숨기기
$(document).ready(function() {
    $('#personalForm').hide();
});
</script>
</head>
<body>
<div>
    <c:import url="TopMenu.jsp"></c:import>
</div>

<div class="container">
    <a href="/job/search" class="back-btn"> ← 뒤로가기 </a>

    <div class="page-header">
        <h1>공고 등록</h1>
        <p>공고 유형을 선택해주세요</p>
    </div>

    <div class="main-card">
        <div class="section-title">
            <span class="icon">🏪</span> 공고 유형 선택
        </div>

        <div class="type-selector">
            <div class="type-option" id="storeType" onclick="selectType('store')">
                <div class="check-icon">✓</div>
                <span class="icon">🏪</span>
                <div class="label">매장</div>
                <div class="description">등록된 매장 정보로<br>공고를 작성합니다</div>
            </div>
            <div class="type-option" id="personalType" onclick="selectType('personal')">
                <div class="check-icon">✓</div>
                <span class="icon">👤</span>
                <div class="label">개인</div>
                <div class="description">개인 정보로<br>공고를 작성합니다</div>
            </div>
        </div>

        <!-- 매장 선택 섹션 -->
        <div class="store-section" id="storeSection">
            <div class="section-title">
                <span class="icon">🏬</span> 매장 선택
            </div>

            <c:choose>
                <c:when test="${not empty requestChoose}">
                    <div class="store-list">
                        <c:forEach items="${requestChoose}" var="rc">
                            <div class="store-item" store-id="${rc.store_id}" onclick="selectStore('${rc.store_id}')">
                                <div class="radio"></div>
                                <img alt="매장 프로필" class="store-profile">
                                <div class="store-info">
                                    <div class="store-name">${rc.store_name}</div>
                                    <div class="store-detail">
                                        <div class="store-detail-item"><span>🏪</span> <span>${rc.store_tname}</span></div>
                                        <div class="store-detail-item"><span>📍</span> <span>${rc.parent_region_name}${rc.child_region_name}</span></div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="icon">🏪</div>
                        <h3>등록된 매장이 없습니다</h3>
                        <p>매장을 먼저 등록해주세요</p>
                    </div>
                </c:otherwise>
            </c:choose>

            <button type="button" class="add-store-btn" onclick="location.href='/store/register'">
                <span class="icon">➕</span> <span>새 매장 추가하기</span>
            </button>
        </div>

        <!-- 매장용 form -->
        <form id="storeForm" method="get" action="requeststoreinsertform.do">
            <input type="hidden" name="storeId" id="storeId">
            <input type="hidden" name="type" value="store">
            <button type="submit" class="next-button" id="storeNext" disabled>다음 단계</button>
        </form>

        <!-- 개인용 form -->
        <form id="personalForm" method="get" action="requestpersoninsertform.do">
   
            <button type="submit" class="next-button" id="personalNext">다음 단계</button>
        </form>

    </div>
</div>
</body>
</html>
