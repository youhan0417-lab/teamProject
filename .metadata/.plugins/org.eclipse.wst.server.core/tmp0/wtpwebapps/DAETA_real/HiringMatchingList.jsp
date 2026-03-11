<%@ page contentType="text/html; charset=UTF-8"%>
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
    <title>구인 매칭 내역 - 대타</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Noto Sans KR', sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            background-color: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .header {
            margin-bottom: 30px;
            border-bottom: 2px solid #4a90e2;
            padding-bottom: 15px;
        }

        .header h1 {
            color: #333;
            font-size: 28px;
        }

        .filter-tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .filter-tabs button {
            padding: 10px 20px;
            border: 1px solid #ddd;
            background-color: white;
            cursor: pointer;
            border-radius: 5px;
            font-size: 14px;
            transition: all 0.3s;
        }

        .filter-tabs button:hover {
            background-color: #f0f0f0;
        }

        .filter-tabs button.active {
            background-color: #4a90e2;
            color: white;
            border-color: #4a90e2;
        }

        .matching-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .matching-table th {
            background-color: #f8f9fa;
            padding: 15px;
            text-align: center;
            border: 1px solid #ddd;
            font-weight: 600;
            color: #555;
            font-size: 14px;
        }

        .matching-table td {
            padding: 15px;
            text-align: center;
            border: 1px solid #ddd;
            font-size: 14px;
        }

        .matching-table tr:hover {
            background-color: #f9f9f9;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        .status-progress {
            background-color: #e3f2fd;
            color: #1976d2;
        }

        .status-complete {
            background-color: #e8f5e9;
            color: #388e3c;
        }

        .attendance-badge {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        .attendance-present {
            background-color: #e8f5e9;
            color: #2e7d32;
        }

        .attendance-late {
            background-color: #fff3e0;
            color: #f57c00;
        }

        .attendance-absent {
            background-color: #ffebee;
            color: #c62828;
        }

        .attendance-pending {
            background-color: #f5f5f5;
            color: #757575;
        }

        .detail-btn {
            padding: 8px 15px;
            background-color: #4a90e2;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 13px;
            transition: background-color 0.3s;
        }

        .detail-btn:hover {
            background-color: #357abd;
        }

        .expand-btn {
            background: none;
            border: none;
            cursor: pointer;
            font-size: 18px;
            color: #666;
            transition: transform 0.3s;
        }

        .expand-btn.expanded {
            transform: rotate(180deg);
        }

        .worker-list {
            display: none;
            background-color: #f8f9fa;
            padding: 15px;
        }

        .worker-list.show {
            display: block;
        }

        .worker-item {
            padding: 10px;
            margin: 5px 0;
            background-color: white;
            border-radius: 5px;
            border: 1px solid #e0e0e0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .worker-info {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .worker-name {
            font-weight: 600;
            color: #333;
        }

        .worker-contact {
            color: #666;
            font-size: 13px;
        }

        .view-profile-btn {
            padding: 6px 12px;
            background-color: #6c757d;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
        }

        .view-profile-btn:hover {
            background-color: #5a6268;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 16px;
        }

        .job-title {
            font-weight: 600;
            color: #333;
        }

        .store-name {
            color: #666;
            font-size: 13px;
        }
    </style>
<script type="text/javascript" src="http://code.jquery.com/jquery.min.js"></script>
<script type="text/javascript" src="<%=cp %>/js/jquery-ui.js"></script>
</head>
<body>

<div>
	<c:import url="TopMenu.jsp"></c:import>
</div>
    <div class="container">

        <div class="header">
            <h1>구인 매칭 내역</h1>
        </div>

        <div class="filter-tabs">
            <button class="active" onclick="filterMatching('all')">전체</button>
            <button onclick="filterMatching('progress')">진행중</button>
            <button onclick="filterMatching('complete')">마감</button>
        </div>

        <table class="matching-table">
            <thead>
                <tr>
                    <th style="width: 5%;">번호</th>
                    <th style="width: 15%;">공고명</th>
                    <th style="width: 10%;">매장명</th>
                    <th style="width: 8%;">근무일</th>
                    <th style="width: 8%;">근무시간</th>
                    <th style="width: 8%;">매칭인원</th>
                    <th style="width: 8%;">참석현황</th>
                    <th style="width: 8%;">상태</th>
                    <th style="width: 10%;">매칭일</th>
                    <th style="width: 10%;">인재목록</th>
                    <th style="width: 10%;">상세보기</th>
                </tr>
            </thead>
            <tbody id="matchingTableBody">
                <tr data-status="progress">
                    <td>1</td>
                    <td>
                        <div class="job-title">주말 홀 서빙 구합니다</div>
                        <div class="store-name">카페 달빛</div>
                    </td>
                    <td>강남구 역삼동</td>
                    <td>2025-11-10</td>
                    <td>10:00-18:00</td>
                    <td>2명</td>
                    <td>
                        <span class="attendance-badge attendance-pending">대기중</span>
                    </td>
                    <td>
                        <span class="status-badge status-progress">진행중</span>
                    </td>
                    <td>2025-11-04</td>
                    <td>
                        <button class="expand-btn" onclick="toggleWorkerList(this, 1)">▼</button>
                    </td>
                    <td>
                        <button class="detail-btn" onclick="viewDetail(1)">상세보기</button>
                    </td>
                </tr>
                <tr>
                    <td colspan="11" style="padding: 0;">
                        <div class="worker-list" id="workerList1">
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">김○○ (남, 28세)</span>
                                    <span class="worker-contact">010-1234-5678</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(1)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">이○○ (여, 25세)</span>
                                    <span class="worker-contact">010-2345-6789</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(2)">프로필 보기</button>
                            </div>
                        </div>
                    </td>
                </tr>

                <tr data-status="complete">
                    <td>2</td>
                    <td>
                        <div class="job-title">평일 저녁 주방 보조</div>
                        <div class="store-name">맛있는 한식당</div>
                    </td>
                    <td>서초구 서초동</td>
                    <td>2025-11-02</td>
                    <td>17:00-22:00</td>
                    <td>1명</td>
                    <td>
                        <span class="attendance-badge attendance-present">참석</span>
                    </td>
                    <td>
                        <span class="status-badge status-complete">마감</span>
                    </td>
                    <td>2025-10-30</td>
                    <td>
                        <button class="expand-btn" onclick="toggleWorkerList(this, 2)">▼</button>
                    </td>
                    <td>
                        <button class="detail-btn" onclick="viewDetail(2)">상세보기</button>
                    </td>
                </tr>
                <tr>
                    <td colspan="11" style="padding: 0;">
                        <div class="worker-list" id="workerList2">
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">박○○ (남, 32세)</span>
                                    <span class="worker-contact">010-3456-7890</span>
                                    <span class="attendance-badge attendance-present">참석</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(3)">프로필 보기</button>
                            </div>
                        </div>
                    </td>
                </tr>

                <tr data-status="complete">
                    <td>3</td>
                    <td>
                        <div class="job-title">편의점 야간 근무</div>
                        <div class="store-name">GS25 역삼점</div>
                    </td>
                    <td>강남구 역삼동</td>
                    <td>2025-10-28</td>
                    <td>22:00-06:00</td>
                    <td>1명</td>
                    <td>
                        <span class="attendance-badge attendance-late">지각</span>
                    </td>
                    <td>
                        <span class="status-badge status-complete">마감</span>
                    </td>
                    <td>2025-10-25</td>
                    <td>
                        <button class="expand-btn" onclick="toggleWorkerList(this, 3)">▼</button>
                    </td>
                    <td>
                        <button class="detail-btn" onclick="viewDetail(3)">상세보기</button>
                    </td>
                </tr>
                <tr>
                    <td colspan="11" style="padding: 0;">
                        <div class="worker-list" id="workerList3">
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">최○○ (여, 24세)</span>
                                    <span class="worker-contact">010-4567-8901</span>
                                    <span class="attendance-badge attendance-late">지각</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(4)">프로필 보기</button>
                            </div>
                        </div>
                    </td>
                </tr>

                <tr data-status="complete">
                    <td>4</td>
                    <td>
                        <div class="job-title">주말 매장 판매직</div>
                        <div class="store-name">패션스토어 A</div>
                    </td>
                    <td>송파구 잠실동</td>
                    <td>2025-10-26</td>
                    <td>11:00-20:00</td>
                    <td>3명</td>
                    <td>
                        <span class="attendance-badge attendance-present">참석 2</span>
                        <span class="attendance-badge attendance-absent">불참 1</span>
                    </td>
                    <td>
                        <span class="status-badge status-complete">마감</span>
                    </td>
                    <td>2025-10-22</td>
                    <td>
                        <button class="expand-btn" onclick="toggleWorkerList(this, 4)">▼</button>
                    </td>
                    <td>
                        <button class="detail-btn" onclick="viewDetail(4)">상세보기</button>
                    </td>
                </tr>
                <tr>
                    <td colspan="11" style="padding: 0;">
                        <div class="worker-list" id="workerList4">
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">정○○ (남, 27세)</span>
                                    <span class="worker-contact">010-5678-9012</span>
                                    <span class="attendance-badge attendance-present">참석</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(5)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">강○○ (여, 29세)</span>
                                    <span class="worker-contact">010-6789-0123</span>
                                    <span class="attendance-badge attendance-present">참석</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(6)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">윤○○ (남, 31세)</span>
                                    <span class="worker-contact">010-7890-1234</span>
                                    <span class="attendance-badge attendance-absent">불참</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(7)">프로필 보기</button>
                            </div>
                        </div>
                    </td>
                </tr>

                <tr data-status="progress">
                    <td>5</td>
                    <td>
                        <div class="job-title">행사장 스태프 모집</div>
                        <div class="store-name">이벤트홀 B</div>
                    </td>
                    <td>마포구 상암동</td>
                    <td>2025-11-15</td>
                    <td>09:00-18:00</td>
                    <td>5명</td>
                    <td>
                        <span class="attendance-badge attendance-pending">대기중</span>
                    </td>
                    <td>
                        <span class="status-badge status-progress">진행중</span>
                    </td>
                    <td>2025-11-03</td>
                    <td>
                        <button class="expand-btn" onclick="toggleWorkerList(this, 5)">▼</button>
                    </td>
                    <td>
                        <button class="detail-btn" onclick="viewDetail(5)">상세보기</button>
                    </td>
                </tr>
                <tr>
                    <td colspan="11" style="padding: 0;">
                        <div class="worker-list" id="workerList5">
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">서○○ (여, 23세)</span>
                                    <span class="worker-contact">010-8901-2345</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(8)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">한○○ (남, 26세)</span>
                                    <span class="worker-contact">010-9012-3456</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(9)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">오○○ (여, 30세)</span>
                                    <span class="worker-contact">010-0123-4567</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(10)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">임○○ (남, 28세)</span>
                                    <span class="worker-contact">010-1234-5670</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(11)">프로필 보기</button>
                            </div>
                            <div class="worker-item">
                                <div class="worker-info">
                                    <span class="worker-name">안○○ (여, 25세)</span>
                                    <span class="worker-contact">010-2345-6780</span>
                                    <span class="attendance-badge attendance-pending">대기중</span>
                                </div>
                                <button class="view-profile-btn" onclick="viewProfile(12)">프로필 보기</button>
                            </div>
                        </div>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>

    <script>
        function toggleWorkerList(btn, id) {
            const workerList = document.getElementById('workerList' + id);
            const isExpanded = workerList.classList.contains('show');
            
            if (isExpanded) {
                workerList.classList.remove('show');
                btn.classList.remove('expanded');
            } else {
                workerList.classList.add('show');
                btn.classList.add('expanded');
            }
        }

        function filterMatching(status) {
            const buttons = document.querySelectorAll('.filter-tabs button');
            buttons.forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');

            const rows = document.querySelectorAll('#matchingTableBody tr[data-status]');
            
            rows.forEach(row => {
                const nextRow = row.nextElementSibling;
                if (status === 'all') {
                    row.style.display = '';
                    if (nextRow && nextRow.querySelector('.worker-list')) {
                        nextRow.style.display = '';
                    }
                } else {
                    if (row.dataset.status === status) {
                        row.style.display = '';
                        if (nextRow && nextRow.querySelector('.worker-list')) {
                            nextRow.style.display = '';
                        }
                    } else {
                        row.style.display = 'none';
                        if (nextRow && nextRow.querySelector('.worker-list')) {
                            nextRow.style.display = 'none';
                        }
                    }
                }
            });
        }

        function viewDetail(id) {
            alert('공고 상세페이지로 이동합니다. (공고 ID: ' + id + ')');
        }

        function viewProfile(id) {
            alert('인재 프로필 페이지로 이동합니다. (인재 ID: ' + id + ')');
        }
    </script>
</body>
</html>