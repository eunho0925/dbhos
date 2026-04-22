<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>회원가입 - 대전 병원 포털</title>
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
            <a href="${pageContext.request.contextPath}/login">로그인</a>
        </nav>
    </header>

    <!-- Main -->
    <div id="main" class="alt">
        <section class="inner">
            <header class="major">
                <h2>회원가입</h2>
                <p>기본 정보를 입력하고 가입하세요.</p>
            </header>

            <c:if test="${not empty error}">
                <p style="color:red;">${error}</p>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/signup" class="form">
                <div class="fields">
                    <div class="field half">
                        <label for="id">아이디</label>
                        <input type="text" name="id" id="id" required />
                    </div>
                    <div class="field half">
                        <label for="password">비밀번호</label>
                        <input type="password" name="password" id="password" required />
                    </div>
                    <div class="field">
                        <label for="name">이름</label>
                        <input type="text" name="name" id="name" required />
                    </div>
                    <div class="field">
                        <label for="email">이메일</label>
                        <input type="email" name="email" id="email" />
                    </div>
                    <div class="field">
                        <label for="phone">전화번호</label>
                        <input type="text" name="phone" id="phone" />
                    </div>
                </div>
                <ul class="actions">
                    <li><input type="submit" value="가입하기" class="primary" /></li>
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
