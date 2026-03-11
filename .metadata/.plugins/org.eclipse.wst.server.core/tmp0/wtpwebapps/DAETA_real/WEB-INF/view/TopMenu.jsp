<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
%>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">

<header class="header">
    <div class="logo">
        <a href="<%=cp%>/homepage.do"><img src="<%=cp%>/images/daeta.png" width="150" height="75"></a>
    </div>

    <nav class="nav">
        <div class="nav-item" data-menu="공고"><a class="nav-link">의뢰</a></div>
        <div class="nav-item" data-menu="인재"><a class="nav-link">인재</a></div>
        <div class="nav-item" data-menu="매칭"><a class="nav-link">매칭</a></div>
        <div class="nav-item" data-menu="마이페이지"><a class="nav-link">마이페이지</a></div>
        <div class="nav-item" data-menu="고객센터"><a class="nav-link">고객센터</a></div>

        <!-- 전체 메가 메뉴 -->
        <div class="mega-menu-container">
            <div class="mega-menu-content">

                <div class="mega-menu-column" data-column="의뢰">
                    <div class="mega-menu-title">의뢰</div>
                    <a class="mega-menu-item" href="requestlist.do">의뢰찾기</a>
                    <a class="mega-menu-item" href="requestchoose.do">의뢰등록</a>
                    <a class="mega-menu-item" href="requestenrolllist.do">의뢰내역</a>
                </div>

                <div class="mega-menu-column" data-column="인재">
                    <div class="mega-menu-title">인재</div>
                    <a class="mega-menu-item" href="talentlist.do">인재찾기</a>
                    <a class="mega-menu-item">제안확인</a>
                </div>

                <div class="mega-menu-column" data-column="매칭">
                    <div class="mega-menu-title">매칭</div>
                    <a class="mega-menu-item" href="matchinglistperson.do">구인 매칭</a>
                    <a class="mega-menu-item" href="matchinglistworker.do">구직 매칭</a>
                </div>

                <div class="mega-menu-column" data-column="마이페이지">
                    <div class="mega-menu-title">마이페이지</div>
                    <a class="mega-menu-item" href="myprofile.do">프로필 관리</a>
                    <a class="mega-menu-item" href="profileupdateform.do">프로필 수정</a>
                    <a class="mega-menu-item" href="myresume.do">이력서 관리</a>
                    <a class="mega-menu-item" href="contractlist.do">계약서 관리</a>
                    <a class="mega-menu-item" href="storemgmt.do">매장 관리</a>
                </div>

                <div class="mega-menu-column" data-column="고객센터">
                    <div class="mega-menu-title">고객센터</div>
                    <a class="mega-menu-item" href="noticelistuser.do">공지사항</a>
                    <a class="mega-menu-item" href="reportwriteform.do">신고</a>
                    <a class="mega-menu-item" href="inquirylist.do">문의</a>
                    <a class="mega-menu-item" href="faqlist.do">FAQ</a>
                </div>

            </div>
        </div>
    </nav>
</header>

<script>
document.addEventListener("DOMContentLoaded", function() {

    const navItems = document.querySelectorAll('.nav-item');
    const columns = document.querySelectorAll('.mega-menu-column');
    
    navItems.forEach(item => {
        item.addEventListener('mouseenter', function() {
            const menuName = this.getAttribute('data-menu');
            
            columns.forEach(col => {
                if (col.getAttribute('data-column') === menuName) {
                    col.classList.remove('dimmed');
                } else {
                    col.classList.add('dimmed');
                }
            });
        });
    });

    columns.forEach(col => {
        col.addEventListener('mouseenter', function() {
            columns.forEach(c => c.classList.add('dimmed'));
            this.classList.remove('dimmed');
        });
    });
});
</script>