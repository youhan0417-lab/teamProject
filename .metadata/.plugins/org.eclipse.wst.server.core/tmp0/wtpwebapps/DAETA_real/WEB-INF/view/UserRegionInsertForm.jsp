<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%request.setCharacterEncoding("UTF-8");
String cp = request.getContextPath();%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관심지역 추가</title>
<link rel="stylesheet" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" href="<%=cp%>/css/myPage.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script type="text/javascript">

	function changeRegion()
	{
		document.getElementById("regionForm").submit();
	}
	
	// 부모창으로 값 넘기기
	function addRegionToParent()
	{
		var regionCode = $("#region1").val();
		var sidoName = $("#region0 option:selected").text();
		var sigunguName = $("#region1 option:selected").text();
		
		//alert(sidoName + "|" +sigunguName);
		//alert(regionCode + "|" + regionName);
		
		if(!regionCode)
		{
			alert("시/군/구를 선택해주세요.");
			return;
		}	
		
		// 부모창 호출
		window.opener.addUserRegion(regionCode,sidoName,sigunguName);
		
		// 팝업 닫기
		window.close();
	}

</script>
</head>
<body>
  <div class="profile-edit-container">
    <h3>관심 지역 추가</h3>

    <form id="regionForm" method="get" action="userRegionInsertForm.do">

      <!-- 시/도 -->
      <div class="form-row">
        <label>지역 선택</label>
        <div class="form-controls">
          <select id="region0" name="region0" class="w-100" onchange="changeRegion()">
            <option value="">시/도를 선택하세요</option>
            <c:forEach var="r0" items="${regionLevel0List}">
              <option value="${r0.region_Code}"
                <c:if test="${r0.region_Code == selectedRegion0Code}">selected</c:if>>
                ${r0.region_Name}
              </option>
            </c:forEach>
          </select>
        </div>
      </div>

      <!-- 시/군/구 -->
      <div class="form-row">
        <label>시/군/구 선택</label>
        <div class="form-controls">
          <select id="region1" name="region1" class="w-100">
            <option value="">시/군/구를 선택하세요</option>
            <c:forEach var="r1" items="${regionLevel1List}">
              <option value="${r1.region_Code}">${r1.region_Name}</option>
            </c:forEach>
          </select>
        </div>
      </div>

      <div class="form-actions">
        <button type="button" class="btn btn-purple" onclick="addRegionToParent()">추가</button>
        <button type="reset" class="btn btn-secondary">취소</button>
      </div>

    </form>
  </div>
</body>
</html>