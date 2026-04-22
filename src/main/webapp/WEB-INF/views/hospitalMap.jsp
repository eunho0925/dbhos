<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>병원 위치 지도</title>
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
    <script type="text/javascript"
            src="//dapi.kakao.com/v2/maps/sdk.js?appkey=e7fec7e68956b9e7dd7b062786c3e11c&libraries=services"></script>
     <!-- Header -->
    <header id="header" class="alt">
        <a href="${pageContext.request.contextPath}/" class="logo">
            <strong>home</strong>
        </a>
        <nav>
        
        </nav>
    </header>
    <style>
        body {
            font-family: 'Noto Sans KR', sans-serif;
            padding: 2rem;
            text-align: center;
        }

        h2 {
            font-weight: bold;
            margin-bottom: 20px;
        }

        #map {
            width: 1000px;
            height: 1000px;
            margin: 0 auto;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .infowindow-style {
            padding: 8px;
            font-size: 13px;
            font-family: 'Noto Sans KR', sans-serif;
            background-color: #fff;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            max-width: 200px;
        }

        .infowindow-style strong {
            color: #2e89ff;
            font-size: 14px;
        }
        .home-btn {
        margin-top: 40px; /* 원하는 만큼 떨어뜨리기 */
        padding: 10px 20px;
       background-color: white;
        font-size: 16px;
        border: none;
        color: white;
        cursor: pointer;
    }

    .home-btn a {
        color: black;
        text-decoration: none;
    }
    </style>
</head>
<body>
 <c:if test="${empty sessionScope.loginUser}">
<h2>병원 위치</h2>
</c:if>
 <c:if test="${not empty sessionScope.loginUser}">
<h2>📍 내가 예약한 병원 위치</h2>
</c:if>
<div id="map"></div>

<script>
    const mapContainer = document.getElementById('map');
    const mapOption = {
        center: new kakao.maps.LatLng(36.3504, 127.3845), // 대전 중심 좌표
        level: 5
    };

    const map = new kakao.maps.Map(mapContainer, mapOption);
    const geocoder = new kakao.maps.services.Geocoder();

    // 병원 목록: 서버에서 전달받은 hospitalList
    const hospitalList = [
        <c:forEach var="hosp" items="${hospitalList}">
            {
                name: "${hosp.name}",
                address: "${hosp.address}"
            }<c:if test="${!loop.last}">,</c:if>
        </c:forEach>
    ];

    let activeInfoWindow = null;

    hospitalList.forEach(hosp => {
        if (!hosp.address || hosp.address.trim() === "") return;

        geocoder.addressSearch(hosp.address, function(result, status) {
            if (status === kakao.maps.services.Status.OK) {
                const coords = new kakao.maps.LatLng(result[0].y, result[0].x);

                const marker = new kakao.maps.Marker({
                    map: map,
                    position: coords
                });

                const content = '<div class="infowindow-style"><strong>' + hosp.name + '</strong></div>';

                const infowindow = new kakao.maps.InfoWindow({
                    content: content
                });

                kakao.maps.event.addListener(marker, 'click', function () {
                    if (activeInfoWindow) {
                        activeInfoWindow.close();
                        if (activeInfoWindow === infowindow) {
                            activeInfoWindow = null;
                            return;
                        }
                    }

                    infowindow.open(map, marker);
                    activeInfoWindow = infowindow;
                });
            } else {
                console.log("주소를 찾을 수 없습니다:", hosp.address);
            }
        });
    });
</script>


</body>
</html>
