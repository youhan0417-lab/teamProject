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
<title>자격증 추가</title>
<link rel="stylesheet" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" href="<%=cp%>/css/myPage.css">
<script type="text/javascript" src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
	
	// 모드 전환 함수
	$(function() 
	{
	  $('input[name="mode"]').change(function() {
	    if ($(this).val() === 'list') 
	    {
	      $('#list').show();
	      $('#custom').hide();
	    } 
	    else 
	    {
	      $('#list').hide();
	      $('#custom').show();
	    }
	    
	  });
	  
	});
	
	// 부모창으로 값 전달
	function addCertToParent(certCode, certName, acquiredAt)
	{
		var mode = $('input[name="mode"]:checked').val();
			
		if(mode === "list")	
			acquiredAt = $("#acqDate").val();
		else
			acquiredAt = $("#acqAt").val();
		
		//alert(acquiredAt);
		
		if(!acquiredAt)
		{
			alert("취득일을 입력해주세요.");
			return;
		}
		
		if(mode === "list")
		{
			var opt = $("#cert option:selected");
			certCode = opt.val();
			certName = opt.data("name");
		}
		else
		{
			certName = $("#certName").val();
			if(certName === "")
			{
				alert("자격증명을 입력하세요.");
				return;
			}
			
			// 직접입력은 자격증 코드가 없음
			certCode = "";
		}	
		
		// 부모창 호출
		window.opener.addCertification(certCode,certName,acquiredAt);
		
		// 팝업 닫기
		window.close();
		
	}
</script>
</head>
<body>
  <div class="profile-edit-container">
    <h3>자격증 추가</h3>
	    <!-- 모드 전환 -->
	    <div class="form-row">
	      <div class="form-controls">
	        <label><input type="radio" name="mode" value="list" checked="checked"> 선택 </label>
	        <label><input type="radio" name="mode" value="custom"> 직접 입력</label>
	      </div>
	    </div>

	    <!-- 리스트 -->
	    <div id="list">
	      <div class="form-row">
	        <label>자격증 선택</label>
	        <div class="form-controls">
	          <select id="cert" name="cert_Code" class="w-100">
	            <c:forEach var="c" items="${certList}">
	              <option value="${c.certificate_code}" data-name="${c.certificate_name}">
	                ${c.certificate_name}
	              </option>
	            </c:forEach>
	          </select>
	        </div>
	      </div>
	      <div class="form-row">
	        <label>취득일</label>
	        <div class="form-controls">
	          <input type="date" id="acqDate" name="acqu_At" class="w-100">
	        </div>
	      </div>
	    </div>
	
	    <!-- 직접 입력 -->
	    <div id="custom" class="hidden">
	      <div class="form-row">
	        <label>자격증명</label>
	        <div class="form-controls">
	          <input type="text" id="certName" name="cert_Name" placeholder="예) 정보처리기사" class="w-100">
	        </div>
	      </div>
	      <div class="form-row">
	        <label>취득일</label>
	        <div class="form-controls">
	          <input type="date" id="acqAt" name="acqu_At" class="w-100">
	        </div>
	      </div>
	    </div>
	
	    <div class="form-actions">
	      <button type="button" class="btn btn-purple" onclick="addCertToParent()">추가</button>
	      <button type="reset" class="btn btn-secondary">취소</button>
	    </div>
	  </div>
</body>
</html>
