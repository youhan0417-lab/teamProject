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
<title>관심분야 추가</title>
<link rel="stylesheet" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" href="<%=cp%>/css/myPage.css">
<script>

	  function addFieldToParent() 
	  {
	    var select = document.getElementById("field");
	    var fieldCode = select.value;
	    var fieldName = select.options[select.selectedIndex].dataset.name;
	
	    // 부모창 함수 호출 
	    window.opener.addField(fieldCode, fieldName);
	
	    // 팝업 닫기
	    window.close();
	  }
	  
</script>
</head>

<body>
  <div class="profile-edit-container">
    <h3>관심분야 추가</h3>

    <div id="mode-list">
      <div class="form-row">
        <label>관심분야 선택</label>
        <div class="form-controls">
          <select id="field" class="w-100">
            <c:forEach var="f" items="${fieldList}">
              <option value="${f.field_Code}" data-name="${f.field_Name}">
                ${f.field_Name}
              </option>
            </c:forEach>
          </select>
        </div>
      </div>
    </div>

    <div class="form-actions">
      <button type="button" class="btn btn-purple" onclick="addFieldToParent()">추가</button>
      <button type="reset" class="btn btn-secondary">취소</button>
    </div>
  </div>
</body>
</html>
