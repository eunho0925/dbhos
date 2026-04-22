<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>병원 목록</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />

    <style>
        th {
            color: #fff !important;
        }

        #hospitalId {
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 16px;
            margin-bottom: 10px;
        }

        }
    </style>

    <script>
        function updateOpenHours() {
            const select = document.getElementById("hospitalId");
            const selectedOption = select.options[select.selectedIndex];
            const openHours = selectedOption.getAttribute("data-hours");
            const infoBox = document.getElementById("openHoursInfoBox");
            const infoText = document.getElementById("openHoursInfo");

            if (openHours && openHours.trim() !== "") {
                infoBox.style.display = 'block';
                infoText.innerText = openHours;
            } else {
                infoBox.style.display = 'none';
                infoText.innerText = '';
            }
        }
    </script>
</head>
<body>

<div class="container">
    
  
        <a href="${pageContext.request.contextPath}/" class ="button next scrolly">
            main
        </a>
   
    
    <h2>협업 병원 목록</h2>

    <!-- 병원 선택 박스 -->
    <select id="hospitalId" name="hospitalId" onchange="updateOpenHours()">
        <option value="">병원을 선택하세요</option>
        <c:forEach var="hosp" items="${hospitalList}">
            <option value="${hosp.id}" data-hours="${hosp.openHours}">${hosp.name}</option>
        </c:forEach>
    </select>

    <!-- 선택한 병원의 운영시간 표시 -->
    <div id="openHoursInfoBox">
        운영시간: <span id="openHoursInfo"></span>
    </div>

    <!-- 병원 전체 목록 테이블 (원하면 여기에 추가 가능) -->
    <table>
        <thead>
        <tr>
            <th>병원 ID</th>
            <th>병원 이름</th>
            <th>운영시간</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="hosp" items="${hospitalList}">
            <tr>
                <td>${hosp.id}</td>
                <td>${hosp.name}</td>
                <td>${hosp.openHours}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
