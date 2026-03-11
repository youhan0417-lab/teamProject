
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
<title>이력서 관리 - 마이페이지</title>
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/daeta.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/menuStyle.css">
<link rel="stylesheet" type="text/css" href="<%=cp%>/css/myPage.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script type="text/javascript">

	  // 자격증 팝업창
	  function InsertCertification()
	  {
			var cp = "<%=cp %>";  
		    var url = cp + "/certificationInsertForm.do";
		
		    // 팝업 창 가로/세로 크기
		    var w = 520, h = 600;
		    var left = (screen.availWidth - w) / 2;
		    var top  = (screen.availHeight - h) / 2;
			
		    // 새 창 오픈(팝업)
		    window.open
		    (
		      // 팝업창 url		
		      url,
		      // 팝업창 이름
		      'certPopup',
		      // 팝업창 크기, 크기조절 안됨 / 스크롤바 있음
		      'width=' + w + ',height=' + h + ',left=' + left + ',top=' + top + ',resizable=no,scrollbars=yes'
		    );
  		}
	  
	  // 자격증 추가
	  function addCertification(certCode, certName, acquiredAt)
	  {
		  var wrapper = document.getElementById("certification");
		    
		  //alert(wrapper);
		  //--> [object HTMLDivElement]
		    
		  //  중복 방지
		  if (wrapper.querySelector('span.tag[data-id="' + certCode + '"]')) 
		  {
		      alert("이미 추가된  자격증입니다.");
		      return;
		  }

		  // 태그 생성
		  var tag = document.createElement("span");
		  tag.classList.add("tag");
		  
		  // certCode 가 없으면 직접 입력으로 넣음
		  if(certCode === "" || certCode == null)
		  {
			  tag.setAttribute("data-id","custom_" + certName);
		  }else
		  {
			  tag.setAttribute("data-id",certCode);
		  }	  
			
		  tag.innerHTML = certName +'<button type="button" class="btn-delete-tag" title ="삭제" onclick="deleteUserCertification(this)">&times;</button>';
		    
		  wrapper.appendChild(tag);
		    
		  // hidden input 생성(저장)
		  var area = document.getElementById("CertificationArea");
		  var input = document.createElement("input");
		  input.type = "hidden";
		  input.name = "userCertifications";
		  input.value = certCode + "|" + certName + "|" + acquiredAt;

		  area.appendChild(input);
		
	  }
	  
	  // 자격증 삭제 (화면에서)
	  function deleteUserCertification(btn) 
	  {
		  btn.parentElement.remove();
	  }
  
	  // 경력 팝업창
	  function InsertCareer()
	  {
			var cp = "<%=cp %>";  
		    var url = cp + "/careerInsertForm.do";
		
		    // 팝업 창 가로/세로 크기
		    var w = 520, h = 600;
		    var left = (screen.availWidth - w) / 2;
		    var top  = (screen.availHeight - h) / 2;
			
		    // 새 창 오픈(팝업)
		    window.open
		    (
		      // 팝업창 url		
		      url,
		      // 팝업창 이름
		      'careerPopup',
		      // 팝업창 크기, 크기조절 안됨 / 스크롤바 있음
		      'width=' + w + ',height=' + h + ',left=' + left + ',top=' + top + ',resizable=no,scrollbars=yes'
		    );
	  }
	  
	// 사용자 경력 추가(화면에서)
	function addCareer(careerId, companyName, period,fieldName) 
	{
	    var wrapper = document.getElementById("career");
	    
	    //alert(wrapper);
	    //--> [object HTMLDivElement]
	    
	    /*
	    if (wrapper.querySelector('span.tag[data-id="' + careerId + '"]')) 
	    {
	        alert("이미 추가된 경력입니다.");
	        return;
	    }
	    */

	    // 태그 생성
	    var tag = document.createElement("span");
	    tag.classList.add("tag");
	    tag.setAttribute("data-id", careerId);

	    tag.innerHTML = companyName + "(" + period + ")" +'<button type="button" class="btn-delete-tag" title ="삭제" onclick="deleteUserCareer(this)">&times;</button>';
	    
	    wrapper.appendChild(tag);
	    
	    // hidden input 생성(저장)
	    var area = document.getElementById("CareerArea");
	    var input = document.createElement("input");
	    input.type = "hidden";
	    input.name = "careerCodes";
	    input.value = careerId;

	    area.appendChild(input);
		    
	}
	
	  // 사용자 경력 삭제(화면에서)
	  function deleteUserCareer(btn) 
	  {
		  btn.parentElement.remove();
	  }
	  
    
	  // 관심지역 팝업창
	  function InsertUserRegion()
	  {
			var cp = "<%=cp %>";  
		    var url = cp + "/userRegionInsertForm.do";
		
		    // 팝업 창 가로/세로 크기
		    var w = 520, h = 600;
		    var left = (screen.availWidth - w) / 2;
		    var top  = (screen.availHeight - h) / 2;
			
		    // 새 창 오픈(팝업)
		    window.open
		    (
		      // 팝업창 url		
		      url,
		      // 팝업창 이름
		      'userRegionPopup',
		      // 팝업창 크기, 크기조절 안됨 / 스크롤바 있음
		      'width=' + w + ',height=' + h + ',left=' + left + ',top=' + top + ',resizable=no,scrollbars=yes'
		    );
	  }
	  
	  // 관심지역 추가 (화면상)
	  function addUserRegion(regionCode,sidoName,sigunguName)
	  {
		  var wrapper = document.getElementById("region");
		  wrapper.innerHTML = "";
		  
		  // 태그 생성
		  var fullRegionName = sidoName + " " +sigunguName;
		  
		  var tag = document.createElement("span");
		  tag.classList.add("tag");
		  tag.setAttribute("data-id", regionCode);
		  
		  tag.innerHTML = fullRegionName + '<button type="button" class="btn-delete-tag" onclick="deleteUserRegion(this)">&times;</button>';
		  wrapper.appendChild(tag);
		  
		  document.getElementById("RegionArea").innerHTML =  '<input type="hidden" name="regionCode" value="' + regionCode + '">';
		  
	  }
	  
	  
	  // 관심지역 삭제 (화면상)
      function deleteUserRegion(btn) 
	  {
		  btn.parentElement.remove();
	  }
	  
	  // 관심분야 팝업창
	  function InsertUserField()
	  {
			var cp = "<%=cp %>";  
		    var url = cp + "/userFieldInsertForm.do";
		
		    // 팝업 창 가로/세로 크기
		    var w = 520, h = 600;
		    var left = (screen.availWidth - w) / 2;
		    var top  = (screen.availHeight - h) / 2;
			
		    // 새 창 오픈(팝업)
		    window.open
		    (
		      // 팝업창 url		
		      url,
		      // 팝업창 이름
		      'userFieldPopup',
		      // 팝업창 크기, 크기조절 안됨 / 스크롤바 있음
		      'width=' + w + ',height=' + h + ',left=' + left + ',top=' + top + ',resizable=no,scrollbars=yes'
		    );
	  }
  
	  // 관심분야 추가(화면에서)
	  function addField(fieldCode, fieldName) 
	  {
		    var wrapper = document.getElementById("field");
		    
		    //alert(wrapper);
		    //--> [object HTMLDivElement]
		    
		    //  중복 방지
		    if (wrapper.querySelector('span.tag[data-id="' + fieldCode + '"]')) 
		    {
		        alert("이미 추가된 분야입니다.");
		        return;
		    }

		    // 태그 생성
		    var tag = document.createElement("span");
		    tag.classList.add("tag");
		    tag.setAttribute("data-id", fieldCode);

		    tag.innerHTML = fieldName +'<button type="button" class="btn-delete-tag" title ="삭제" onclick="deleteUserField(this)">&times;</button>';
		    
		    wrapper.appendChild(tag);
		    
		    // hidden input 생성(저장)
		    var area = document.getElementById("FieldArea");
		    var input = document.createElement("input");
		    input.type = "hidden";
		    input.name = "fieldCodes";
		    input.value = fieldCode;

		    area.appendChild(input);
		    
		}
	
	  // 관심분야 삭제(화면에서)
	  function deleteUserField(btn) 
	  {
		  btn.parentElement.remove();
	  }

	 
</script>
</head>
<body> 
		 <jsp:include page="TopMenu.jsp" /> 
<div class="container">
	
	 <jsp:include page="mypage_sidebar.jsp" /> 
	
	<div class="content">
		<div class="profile-edit-container">
		<h4>이력서 정보</h4>

			<form action="insertresume.do" method="post" enctype="multipart/form-data">
				
				<!-- 기본 정보 -->
				<div class="form-row">
					<label for="userName">이름</label>
					<div class="form-controls">
						<input type="text" id="userName" value="${resume.name }" readonly="readonly">
					</div>
				</div>
				
				<div class="form-row">
					<label for="userAge">나이</label>
					<div class="form-controls">
						<input type="text" id="userAge" value="${resume.age }" readonly="readonly">
					</div>
				</div>
				
				<div class="form-row">
					<label for="userGender">성별</label>
					<div class="form-controls">
						<input type="text" id="userGender" value="${resume.gender }" readonly="readonly">
					</div>
				</div>
				
				<div class="form-row">
					<label for="userTel">전화번호</label>
					<div class="form-controls">
						<input type="text" id="userTel" value="${resume.tel }" readonly="readonly">
					</div>
				</div>

				<div class="form-row">
					<label for="userEmail">이메일</label>
					<div class="form-controls">
						<input type="text" id="userEmail" value="${resume.email }" readonly="readonly">
					</div>
				</div>
				
				<!-- 관심지역 -->
				<div class="form-row">
					<label for="userLocation">관심지역</label>
					<div class="form-controls">
						<div class="tag-row">
							<div class="tag-list-wrapper" id="region">
								<!-- <span class="tag" data-id="101">
									서울 마포구
									<button type="button" class="btn-delete-tag" title="삭제">&times;</button>
								</span>
								<span class="tag" data-id="102">
									서울 강남구
									<button type="button" class="btn-delete-tag" title="삭제">&times;</button>
								</span> -->
								<%-- <span class="tag" data-id="${지역코드 }">
									${지역명 }
									<button type="button" class="btn-delete-tag" title="삭제">&times;</button>
								</span> --%>
								<span class="tag" data-id="${resume.region_Code }">
									${resume.region_Name }
									<button type="button" class="btn-delete-tag" onclick="deleteUserRegion(this)">&times;</button>
								</span>								
							</div>
							<div id="RegionArea"></div>
							<!-- <button type="button" class="btn-purple btn-add-tag" id="addLocationBtn" onclick="InsertUserRegion()"> 변경</button> -->
						    <button type="button" class="btn-purple btn-add-tag" onclick="InsertUserRegion()">변경</button>
						</div>
					</div>
				</div>
				
				<!-- 관심분야 -->
				<div class="form-row">
					<label for="userInterests">관심분야</label>
					<div class="form-controls">
						<div class="tag-row">
							<div class="tag-list-wrapper" id="field">
								<!-- <span class="tag" data-id="201">
									서빙
									<button type="button" class="btn-delete-tag" title="삭제">&times;</button>
								</span> -->
								<c:forEach var="f" items="${fieldList }">
									<span class="tag" data-id="${f.field_Code}">
										${f.field_Name}
										<button type="button" class="btn-delete-tag" title="삭제" onclick="deleteUserField(this)">&times;</button>
									</span>								
								</c:forEach>
							</div>
							<div id="FieldArea"></div>
							<button type="button" class="btn-purple btn-add-tag" id="addInterestsBtn" onclick="InsertUserField()">+ 추가</button>
						</div>
					</div>
				</div>
				
				<!-- 경력 -->
				<div class="form-row">
					<label for="userCareer">경력</label>
					<div class="form-controls">
						<div class="tag-row">
							<div class="tag-list-wrapper" id="career">
								<!-- <span class="tag" data-id="301">
									스타벅스 (2년)
									<button type="button" class="btn-delete-tag" title="삭제">&times;</button>
								</span> -->
								<c:forEach var="c" items="${careerList }">
									<span class="tag" data-id="${c.career_id }">
										${c.company_name } 
										(${c.career_period })
										<button type="button" class="btn-delete-tag" title="삭제" onclick="deleteUserCareer(this)">&times;</button>
									</span>
								</c:forEach>
							</div>
							<div id="CareerArea"></div>
							<button type="button" class="btn-purple btn-add-tag" id="addCareerBtn" onclick="InsertCareer()">+ 추가</button>
						</div>
					</div>
				</div>
				
				<!-- 자격증 -->
				<div class="form-row">
					<label for="userCertificate">자격증</label>
					<div class="form-controls">
						<div class="tag-row">
							<div class="tag-list-wrapper" id="certification">
								<!-- <span class="tag" data-id="401">
									정보처리기사
									<button type="button" class="btn-delete-tag" title="삭제">&times;</button>
								</span> --> 
								<c:forEach var="c" items="${certList }">
									<span class="tag" data-id="${c.cert_Code }">
										${c.cert_Name }
										<button type="button" class="btn-delete-tag" title="삭제" onclick="deleteUserCertification(this)">&times;</button>
									</span>
								</c:forEach>
							</div>
							<div id="CertificationArea"></div>
							<button type="button" class="btn-purple btn-add-tag" id="addCertificateBtn" onclick="InsertCertification()">+ 추가</button>
						</div>
					
					</div>
				</div>
				
				<!-- 학력 -->
				<div class="form-row">
					<label for="userEducation">학력</label>
					<div class="form-controls">
						<select id="userEducation" name="userEducation">
							<!-- <option value="0">해당 사항 없음</option>
							<option value="1">고등학교</option>
							<option value="2">2·3년제 대학</option>
							<option value="3">4년제 대학</option>
							<option value="4">대학원</option> -->
							<c:forEach var="edu" items="${eduList }">
								<option value="${edu.educationCode }"
									<c:if test="${edu.educationCode eq resume.educationCode }">
										selected
									</c:if>	
								>
									${edu.educationName }
								</option>
							</c:forEach>
						</select>
					</div>
				</div>
				
				<!-- 가능요일 -->
				<div class="form-row">
				    <label>가능요일</label>
				    <div class="form-controls">
				         <div class="checkbox-btn-group compact"> 
				            <!-- <div class="checkbox-btn">
				                <input type="checkbox" id="day_mon" name="availableDay" value="월">
				                <label for="day_mon">월</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="day_tue" name="availableDay" value="화">
				                <label for="day_tue">화</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="day_wed" name="availableDay" value="수">
				                <label for="day_wed">수</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="day_thu" name="availableDay" value="목">
				                <label for="day_thu">목</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="day_fri" name="availableDay" value="금">
				                <label for="day_fri">금</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="day_sat" name="availableDay" value="토">
				                <label for="day_sat">토</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="day_sun" name="availableDay" value="일">
				                <label for="day_sun">일</label>
				            </div> -->
				        <c:forEach var="d" items="${dayList}">
				            <div class="checkbox-btn compact">
				            <input type="checkbox" id="${d.dayCode }" name="day" value="${d.dayName }"
					            <c:forEach var="u" items="${userDays }">
					           		 <c:if test="${u == d.dayName }">checked</c:if>
					            </c:forEach>
				            >
				            <label for="${d.dayCode }">${d.dayName }</label>
				            </div>
			            </c:forEach>
				        </div>
				    </div>
				</div>

				<!-- 가능시간 -->
				<div class="form-row">
				    <label>가능시간</label>
				    <div class="form-controls">
				       <div class="checkbox-btn-group compact"> 
				            <!-- <div class="checkbox-btn">
				                <input type="checkbox" id="time_morning" name="availableTime" value="새벽">
				                <label for="time_morning">새벽</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="time_day" name="availableTime" value="오전">
				                <label for="time_day">오전</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="time_afternoon" name="availableTime" value="오후">
				                <label for="time_afternoon">오후</label>
				            </div>
				            <div class="checkbox-btn">
				                <input type="checkbox" id="time_night" name="availableTime" value="밤">
				                <label for="time_night">밤</label>
				            </div> -->
				            <c:forEach var="c" items="${timesList}">
				            	<div class="checkbox-btn compact">
				            		<input type="checkbox" id="${c.timeCode }" name="time" value="${c.timeName }"
				            			<c:forEach var="t" items="${timeList}">
											<c:if test="${t == c.timeName}">checked</c:if>				            				
				            			</c:forEach>
				            		>
				            		<label for="${c.timeCode }">${c.timeName }</label>
				            	</div>
				            </c:forEach>
				        </div>
				    </div>
				</div>
				
				<!-- 한 줄 소개 -->
				<div class="form-row">
					<label for="userIntroduce">한 줄 소개</label>
					<div class="form-controls">
						<input type="text" id="userIntroduce" name="userIntroduce" class="full-width" value="${resume.introduction }">
					</div>
				</div>
				<!-- 정산 정보 섹션 -->
				<h4>정산 정보</h4>
				<!-- 계좌정보 -->
				<div class="form-row">
					<label for="userBank">계좌정보</label>
					<div class="form-controls">
						<div class="account-info-group">
							<select id="userBank" name="userBank">
								<!-- <option value="">은행 선택</option>
								<option value="신한은행">신한은행</option>
								<option value="하나은행">하나은행</option>
								<option value="국민은행">국민은행</option> -->
								<c:forEach var="bank" items="${bankList }">
									<option value="${bank.bankCode }"
										<c:if test="${bank.bankCode eq resume.bankCode }">selected</c:if>>
										${bank.bankName }
									</option>
								</c:forEach>
							</select>
							<input type="text" id="userAccountNum" name="userAccountNum" placeholder="계좌번호를 입력하세요 ('-' 제외)" value="${resume.account_num }">
						</div>
					</div>
				</div>
				<!-- 통장사본 -->
				<div class="form-row">
					<label for="userBankPhotoInput">통장사본</label>
					<div class="form-controls">
						<div class="file-upload-group">
							<input type="text" id="fileName" placeholder="파일을 선택하세요" readonly="readonly" value="${resume.copy_bankbook }">
							<label for="userBankPhotoInput" class="btn-purple">파일 불러오기</label>
							<input type="file" id="userBankPhotoInput" name="userBankPhoto" accept="image/*, application/pdf">
						</div>
					</div>
				</div>
				<!-- 저장 버튼 -->
				<div class="form-actions">
					<button type="submit" class="btn-purple-save">변경사항 저장</button>
				</div>
			</form>
		</div>
	</div>		
</div>
</body>
</html>