<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>로그인 - 대전 병원 포털</title>
    <meta charset="UTF-8" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
</head>
<body class="is-preload">

<!-- Wrapper -->
<div id="wrapper">

    <!-- Header -->
    <header id="header">
        <a href="${pageContext.request.contextPath}/" class="logo"><strong>대전 병원 포털</strong></a>
        <nav>
            <a href="${pageContext.request.contextPath}/signup">회원가입</a>
        </nav>
    </header>

    <!-- Main -->
    <div id="main" class="alt">
        <section class="inner">
            <header class="major">
                <h2>로그인</h2>
                <p>아이디와 비밀번호를 입력해주세요.</p>
            </header>

            <c:if test="${not empty error}">
                <p style="color:red;">${error}</p>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/login" class="form">
                <div class="fields">
                    <div class="field">
                        <label for="id">아이디</label>
                        <input type="text" name="id" id="id" required />
                    </div>
                    <div class="field">
                        <label for="password">비밀번호</label>
                        <input type="password" name="password" id="password" required />
                    </div>
                </div>
                <ul class="actions">
                    <li><input type="submit" value="로그인" class="primary" /></li>
                    <li><a href="${pageContext.request.contextPath}/" class="button">취소</a></li>
                </ul>
            </form>
        </section>
    </div>

    <!-- Footer -->
    <footer id="footer">
        <div class="inner">
            <p>© 2025 대전 병원 포털</p>
        </div>
    </footer>
</div>

<!-- Scripts -->
<script src="${pageContext.request.contextPath}/resources/assets/js/jquery.min.js"></script>
<script src="${pageContext.request.contextPath}/resources/assets/js/main.js"></script>
</body>
</html>
