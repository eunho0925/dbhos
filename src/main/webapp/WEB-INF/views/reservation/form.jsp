<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>예약 등록</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Noto+Sans+KR">
   <style>
  .form-wrapper {
      max-width: 500px;
      margin: 80px auto;
    
  }

  .button-group {
      display: flex;
      justify-content: center; /* 버튼들 중앙으로 */
      gap: 15px;
      margin-top: 25px;
  }

  .button-group button,
  .button-group a {
      min-width: 120px;
      padding: 12px 24px;
      border: none;
      border-radius: 2rem;
      font-weight: bold;
      font-size: 16px;
      cursor: pointer;
      transition: background-color 0.3s;

      /* ✅ 글자 가운데 정렬 */
      display: flex;
      align-items: center;
      justify-content: center;
  }

  .button-group button {
      background-color: #2e89ff;
      color: white;
  }

  .button-group button:hover {
      background-color: #1c6ed1;
  }

  .button-group a {
      background-color: #2e89ff;
      color: white;
      text-decoration: none;
  }

  .button-group a:hover {
      background-color: #1c6ed1;
  }
</style>
<style>

  #reservationDate,
  #reservationTime {
      color: #000;                 /* 글자색: 검정 */
      background-color: #fff;      /* 배경색: 흰색 */
      border: 1px solid #ccc;      /* 테두리 */
      border-radius: 6px;
      padding: 8px;
      width: 100%;
      box-sizing: border-box;
  }
</style>
		<style>
		  #hospitalId {
		      color: #000;                /* 글자색 검정 */
		      background-color: #fff;     /* 배경 흰색 */
		      border: 1px solid #ccc;
		      border-radius: 6px;
		      padding: 8px;
		      width: 100%;
		      box-sizing: border-box;
		  }
		</style>
		<style>
			
		  #memberId { 
		      color: #000;                /* 글자색 검정 */
		      background-color: #fff;     /* 배경 흰색 */
		      border: 1px solid #ccc;
		      border-radius: 6px;
		      padding: 8px;
		      width: 100%;
		      box-sizing: border-box;
		  }
		</style>
		<style>
			
		  #status { 
		      color: #000;                /* 글자색 검정 */
		      background-color: #fff;     /* 배경 흰색 */
		      border: 1px solid #ccc;
		      border-radius: 6px;
		      padding: 8px;
		      width: 100%;
		      box-sizing: border-box;
		  }
		</style>



</head>
<body>

<div class="form-wrapper">
    <h2>📝 예약 신청</h2>

    <c:if test="${not empty error}">
        <div class="error-message">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/new" method="post">
        <div class="field">
            <label for="memberId">회원 ID</label>
           <input type="text" id="memberId" name="memberId"
       value="${memberId}" 
       <c:if test="${not empty memberId}">readonly</c:if>
       required />
        </div>

        <div class="field">
            <label for="hospitalId">병원 선택</label>
            <select id="hospitalId" name="hospitalId" required>
                <option value="">병원을 선택하세요</option>
                <c:forEach var="hosp" items="${hospitalList}">
                    <option value="${hosp.id}">${hosp.name}</option>
                </c:forEach>
            </select>
        </div>

        <div class="field">
            <label for="reservationDate">예약 날짜</label>
            <input type="date" id="reservationDate" name="reservationDate" required />
        </div>

        <div class="field">
            <label for="reservationTime">예약 시간</label>
            <input type="time" id="reservationTime" name="reservationTime" required />
        </div>

        <div class="field">
            <label for="status">상태</label>
            <select id="status" name="status">
                <option value="예약완료">예약완료</option>
                <option value="진료완료">진료완료</option>
                <option value="취소됨">취소됨</option>
            </select>
        </div>

        <!-- 버튼 그룹 -->
        <div class="button-group">
            <button type="submit">예약 등록</button>
            <a href="${pageContext.request.contextPath}/">취소</a>
        </div>
    </form>
</div>

</body>
</html>
