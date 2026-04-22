<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>대전시 병원</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no" />

    <!-- 웹폰트 -->
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap" rel="stylesheet" />

    <!-- 템플릿 CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/custom.css" />
    <noscript><link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/noscript.css" /></noscript>
</head>

<body class="is-preload">

<!-- Wrapper -->
<div id="wrapper">

    <!-- Header -->
    <header id="header" class="alt">
        <a href="${pageContext.request.contextPath}/" class="logo">
            <strong>대전시 병원</strong>
        </a>
        <nav>
            <a href="#menu">Menu</a>
        </nav>
    </header>

    <!-- Menu -->
    <nav id="menu">
        <ul class="links">
            <c:if test="${not empty sessionScope.loginUser}">
                <li style="margin-bottom: 0.5rem; font-size: 1.05rem; color: #ffffff;">
                    👋 ${sessionScope.loginUser.name}님 환영합니다!
                </li>
            </c:if>

            <li><a href="${pageContext.request.contextPath}/">홈</a></li>
            <li><a href="${pageContext.request.contextPath}/hospitals">병원 목록</a></li>
            <li><a href="${pageContext.request.contextPath}/board/list">게시판</a></li>

            <c:if test="${not empty sessionScope.loginUser}">
                <li><a href="${pageContext.request.contextPath}/logout">로그아웃</a></li>
            </c:if>
            <c:if test="${empty sessionScope.loginUser}">
                <li><a href="${pageContext.request.contextPath}/login">로그인</a></li>
                <li><a href="${pageContext.request.contextPath}/signup">회원가입</a></li>
            </c:if>
        </ul>
    </nav>

    <!-- Banner -->
    <section id="banner" class="major">
        <div class="inner">
            <header class="major" style="display: flex; align-items: center; gap: 10px;">
    <img src="${pageContext.request.contextPath}/resources/images/병원이미지.png" 
         alt="병원 로고" 
         style="height: 3.5em; vertical-align: middle;" />
    <h1 style="margin: 0;">당신의 병원을 찾아드립니다.</h1>
</header>
            <div class="content">
                <p>대전 지역 병원 정보를<br />쉽고 빠르게 확인하고 예약까지!</p>
                <ul class="actions">
                    <li><a href="#tiles" class="button next scrolly">병원 찾기</a></li>

                    <c:if test="${not empty sessionScope.loginUser}">
                        <li>
                            <form action="${pageContext.request.contextPath}/myReservations" method="get">
                                <button type="submit">📅 내 예약 보기</button>
                            </form>
                        </li>
                    </c:if>
                </ul>
            </div>
        </div>
    </section>

    <!-- 타일 블록 -->
    <section id="tiles" class="tiles">
        <article style="background-image: url('${pageContext.request.contextPath}/resources/images/pic01.jpg')">
            <header class="major">
                <h3><a href="${pageContext.request.contextPath}/hospitals" class="link">병원 목록</a></h3>
                <p>대전시 병원 정보 확인</p>
            </header>
        </article>
        <article style="background-image: url('${pageContext.request.contextPath}/resources/images/pic02.jpg')">
            <header class="major">
                <h3><a href="${pageContext.request.contextPath}/new" class="link">진료 예약</a></h3>
                <p>원하는 병원에 예약 신청</p>
            </header>
        </article>
        <article style="background-image: url('${pageContext.request.contextPath}/resources/images/pic03.jpg')">
            <header class="major">
                <h3><a href="${pageContext.request.contextPath}/hospitalMap" class="link">병원 위치</a></h3>
                <p>병원위치 / 운영시간 등 확인</p>
            </header>
        </article>
    </section>

    <!-- ✅ GPT 진료과 추천 영역 -->
    <section id="recommendation" class="wrapper style3" style="padding: 2rem 0;">
        <div class="inner">
            <header class="major">
                <h2> 증상을 입력해보세요!</h2>
            </header>

            <form id="symptomForm" style="text-align: center;">
                <input type="text" id="symptom" name="symptom" placeholder="예: 열이 나고 기침이 심해요" required
                       style="width: 60%; padding: 0.6rem; font-size: 1rem;" />
                <button type="submit" class="button primary small">진료과 추천</button>
            </form>

            <div id="recommendationResult" style="margin-top: 1.5rem; font-size: 1.1rem;"></div>

            <c:if test="${not empty lastSymptom}">
                <div class="box" style="margin-top: 2rem;">
                    <strong>이전 증상:</strong> ${lastSymptom}<br/>
                    <strong>추천 진료과:</strong> ${lastRecommendation}
                </div>
            </c:if>
        </div>
    </section>

    <!-- 날씨 정보 박스 -->
    <div style="
        position: fixed;
        top: 50px;
        right: 50px;
        background: rgba(230,230,230,0.9);
        padding: 1rem 1.2rem;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        z-index: 999;
        font-family: 'Noto Sans KR', sans-serif;
        text-align: center;">
        <h4 style="margin: 0;">대전 날씨</h4>
        <img src="https://openweathermap.org/img/w/${weatherIcon}.png" alt="날씨 아이콘" style="width: 40px; height: 40px;" />
        <p style="margin: 0;">${serverTime}</p>
        <p style="margin: 0.2rem 0 0 0;">오늘날씨 : ${weatherDescription}</p>
        <p style="margin: 0;">${weatherTemp}°C</p>
    </div>

    <!-- Footer -->
    <footer id="footer">
        <div class="inner">
            <ul class="icons">
                <li><a href="${pageContext.request.contextPath}/resources/images/감사합니다.png" class="icon brands alt fa-twitter"><span class="label">Twitter</span></a></li>
                <li><a href="#" class="icon brands alt fa-facebook-f"><span class="label">Facebook</span></a></li>
                <li><a href="https://www.instagram.com/" class="icon brands alt fa-instagram"><span class="label">Instagram</span></a></li>
                <li><a href="#" class="icon brands alt fa-github"><span class="label">GitHub</span></a></li>
            </ul>
            <ul class="copyright">
                <li>&copy; 2025 대전 병원 포털</li>
                
            </ul>
        </div>
    </footer>

</div>

<!-- Scripts -->
<script src="${pageContext.request.contextPath}/resources/assets/js/jquery.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/jquery.scrolly.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/jquery.scrollex.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/browser.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/breakpoints.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/util.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/main.js"></script>

<!-- GPT AJAX 요청 -->
<script>
    $("#symptomForm").submit(function (e) {
        e.preventDefault();
        const symptom = $("#symptom").val();

        $.ajax({
            url: "${pageContext.request.contextPath}/getDepartment",
            type: "POST",
            data: { symptom: symptom },
            contentType: "application/x-www-form-urlencoded; charset=UTF-8", // ✅ 인코딩 명시
            success: function(data) {
                $("#recommendationResult").html("<strong>추천 진료과:</strong> " + data);
            }
        });
    });
</script>
</body>
</html>
