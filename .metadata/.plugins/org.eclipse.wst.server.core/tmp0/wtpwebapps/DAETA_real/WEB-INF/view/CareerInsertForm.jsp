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
<title>경력 추가</title>
<link rel="stylesheet" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" href="<%=cp%>/css/myPage.css">
<script>
	
	function addCareerToParent() 
	{
	   // 회사명, 시작일, 종료일, 분야
	   var companyName = document.getElementById("company_name").value;
	   
	   // 분야 select
	   var fieldSelect = document.getElementById("field");
	   var fieldCode = fieldSelect.value;
	   var fieldName = fieldSelect.options[fieldSelect.selectedIndex].dataset.name;
	   
	   
	   var startAt = document.getElementById("start_at").value;
	   var endAt = document.getElementById("end_at").value;
	   
	   if(companyName === "" || startAt === "" || fieldCode === "")
	   {
		   alert("항목을 입력해 주세요.");
		   return;
		   
	   }
		
	   // 경력 기간
	   var period = getCareerPeriod(startAt, endAt);	
	   
	   // careerId 임시 추가(화면상에서만)
	   var tempId = "";
	   
	   // 부모창 추가
	   window.opener.addCareer(tempId,companyName,period,fieldName);
	   
	   // 팝업 닫기
	    window.close();
	  }
	
	function getCareerPeriod(startAt, endAt)
	{
		if(!startAt || !endAt)
			return "";
		
		startAt.replace(/-/g, "/");
		endAt.replace(/-/g, "/");
		
		var start = new Date(startAt);
		var end = new Date(endAt);
		
		var years = end.getFullYear() - start.getFullYear();
		var months = end.getMonth() - start.getMonth();
		
		if(months < 0)
		{
			years--;
			months += 12;
		}
		
		var result = "";
		if(years > 0)
			result += years + "년";
		if(months > 0)
			result += months + "개월";
								
		return result.trim();
		
	}

</script>
</head>
<body>
    <div class="profile-edit-container">
        <h3>경력 추가</h3>
            <div class="form-row">
                <label for="company_name">회사명</label>
                <div class="form-controls">
                    <input type="text" id="company_name" name="company_name" 
                           placeholder="예) 스타벅스" required>
                </div>
            </div> <div class="form-row">
                <label for="field">분야 선택</label>
                <div class="form-controls"> 
                    <select id="field" name="field_Code" class="w-100">
                        <c:forEach var="f" items="${fieldList}">
                            <option value="${f.field_Code}" data-name="${f.field_Name}">
                                ${f.field_Name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            
            <div class="form-row">
                <label for="start_at">시작일</label>
                <div class="form-controls">
                    <input type="date" id="start_at" name="start_at" required>
                </div>
            </div>

            <div class="form-row">
                <label for="end_at">종료일</label>
                <div class="form-controls">
                    <input type="date" id="end_at" name="end_at">
                </div>
            </div>

            <div class="form-actions">
                <button type="button" class="btn btn-purple" onclick="addCareerToParent()">추가</button>
                <button type="reset" class="btn btn-secondary">취소</button>
            </div>
    </div>
</body>
</html>