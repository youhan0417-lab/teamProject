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
<title>StoreEnroll.jsp</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css">
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script type="text/javascript">

function searchAddress() {
    new daum.Postcode({
        oncomplete: function(data) {
        	
            document.getElementById("storeAddress").value = data.roadAddress;
            document.getElementById("zip_code").value = data.zonecode;
            
            document.getElementById("sido").value = data.sido;
            document.getElementById("sigungu").value = data.sigungu;
            
            document.getElementById("storeAddressDetail").focus();
        }
    }).open();
}

</script>
</head>
<body>
		 <jsp:include page="TopMenu.jsp" /> 
	<div class="container">

		 <jsp:include page="mypage_sidebar.jsp" /> 

		<div class="content">

			<div class="profile-edit-container">
				<h3>매장 등록</h3>

				<form action="storeenroll.do" method="post">

					<div class="form-grid">

						<div class="form-group">
							<label for="storeName">매장명<span class="required">*</span></label>
							<input type="text" id="storeName" name="storeName">
						</div>

						<div class="form-group">
							<label for="businessNumber">사업자등록번호<span class="required">*</span></label>
							<div class="input-with-btn">
								<input type="text" id="businessNumber" name="businessNumber" placeholder="123-45-67890">
								<!-- <button type="button" class="btn-purple">인증</button> -->
							</div>
						</div>

						<div class="form-group">
							<label for="storeType">매장유형<span class="required">*</span></label>
							<select id="storeType" name="storeType">
								<!-- <option value="">-- 선택 ▼ --</option>
								 <option value="카페">카페</option>
								<option value="음식점">음식점</option> -->
								<c:forEach var="s" items="${StoreTypeList}">
									<option value="${s.store_Tcode }"> ${s.store_Tname } </option>									
								</c:forEach>
							</select>
						</div>
						
						<%-- <div class="form-group span-2">
					    <label>매장분야<span class="required">*</span></label>
					    <div class="checkbox-group">
					       <!--  체크박스로 안 할거임
					       <label class="checkbox-label">
					            <input type="checkbox" name="storeField" value="서빙">
					            <span>서빙</span>
					        </label>
					        <label class="checkbox-label">
					            <input type="checkbox" name="storeField" value="설거지">
					            <span>설거지</span>
					        </label>
					        <label class="checkbox-label">
					            <input type="checkbox" name="storeField" value="주방보조">
					            <span>주방보조</span>
					        </label>
					        <label class="checkbox-label">
					            <input type="checkbox" name="storeField" value="카운터">
					            <span>카운터</span>
					        </label>
					        <label class="checkbox-label">
					            <input type="checkbox" name="storeField" value="배달">
					            <span>배달</span>
					        </label>
					         -->
					         <c:forEach var="f" items="${fieldList }">
						        <div class="checkbox-btn">
						            <input type="checkbox" id="${f.field_Code }" name="field" value="${f.field_Code }">
						            <label for="${f.field_Code }">${f.field_Name }</label>
						        </div>
						    </c:forEach>
					    </div>
						</div> --%>
						<div class="form-group span-2">
					    <label>매장분야<span class="required">*</span></label>
					    <div class="checkbox-group" style="gap: 8px; display: flex; flex-wrap: wrap;">
					         <c:forEach var="f" items="${fieldList }">
					            <div class="checkbox-btn" style="margin-right: 6px; margin-bottom: 8px;">
					                <input type="checkbox" id="${f.field_Code }" name="field" value="${f.field_Code }">
					                <label for="${f.field_Code }">${f.field_Name }</label>
					            </div>
					        </c:forEach>
					    </div>
					</div>			
						
						<div class="form-group">
						<label for="storeTel">매장 전화번호<span class="required">*</span></label>
						<input type="tel" id="storeTel" name="storeTel" placeholder="02-1234-5678">
						</div>
						
						<div class="form-group">
						    <label for="storeProfileImg">프로필사진</label>
						    <div class="file-upload-group">
						        <input type="text" id="storeFileName" placeholder="파일 불러오기" readonly="readonly">
						        <button type="button" class="btn-purple" onclick="document.getElementById('storeProfileImg').click();">
						            파일 불러오기
						        </button>
						       <!--  <input type="file" id="storeProfileImg" name="storeProfileImg" accept="image/*" style="display: none;"> -->
						    </div>
						</div>

						<div class="form-group span-2">
						    <label for="storeAddress">주소<span class="required">*</span></label>
						    
						    <div class="input-with-btn" style="margin-bottom: 8px;">
						        <input type="text" id="zip_code" name="zip_code" 
						            placeholder="우편번호" readonly="readonly">
						        <button type="button" class="btn-purple" onclick="searchAddress()">검색</button>
						    </div>
						
						    <input type="text" id="storeAddress" name="storeAddress"
						        placeholder="기본 주소 (검색 시 자동 입력)" readonly="readonly" style="margin-bottom: 8px;">
						
						    <input type="text" id="storeAddressDetail"
						        name="storeAddressDetail" placeholder="상세 주소">
						
						    <input type="hidden" id="sido" name="sido">
						    <input type="hidden" id="sigungu" name="sigungu">
						</div>


						<div class="form-group">
							<label for="ownerName">대표자명<span class="required">*</span></label>
							<input type="text" id="ownerName" name="ownerName">
						</div>

					</div>
					<div class="form-actions-full">
						<button type="submit" class="btn-purple-save btn-full-width">매장등록</button>
					</div>
				</form>
			</div>
		</div>
	</div>
</body>
</html>