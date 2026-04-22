<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시글 작성</title>
    <style>
        /* 페이지 기본 스타일 */
        body {
            font-family: 'Arial', sans-serif;
            background: #242943; /* 남색 배경 */
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #fff; /* 기본 텍스트 색상 */
        }

        .container {
            width: 100%;
            max-width: 800px;
            padding: 30px;
            box-sizing: border-box;
        }

        h1 {
            color: #fff;
            font-size: 26px;
            margin-bottom: 20px;
            text-align: center;
        }

        /* 포스트잇 스타일 */
        .rgyPostIt {
            position: relative;
            display: block;
            padding: 30px;
            margin: 0 auto 20px; /* 중앙 정렬 */
            background-color: #ffff88; /* 포스트잇 노란색 */
            border-left: 20px solid #f8f861;
            border-bottom-right-radius: 60px 10px;
            font-family: 'Nanum Pen Script', sans-serif;
            font-size: 18px;
            color: #333;
            width: 100%;
            max-width: 700px; /* 최대 너비 설정 */
            box-shadow: 2px 3px 10px rgba(0, 0, 0, 0.2);
            text-align: left;
            line-height: 1.6;
            min-height: 300px; /* 최소 높이 설정 */
        }

        .rgyPostIt::after {
            content: " ";
            position: absolute;
            z-index: -1;
            right: 0;
            bottom: 35px;
            width: 150px;
            height: 30px;
            background-color: rgba(0, 0, 0, 0);
            box-shadow: 2px 35px 5px rgba(0, 0, 0, 0.4);
            transform: matrix(-1, -0.1, 0, 1, 0, 0);
        }

        .rgyPostIt:hover {
            border-bottom-right-radius: 75px 30px;
        }

        .rgyPostIt:hover::after {
            box-shadow: 2px 37px 7px rgba(0, 0, 0, 0.37);
        }

        /* 폼 스타일 */
        form {
            display: flex;
            flex-direction: column;
            gap: 20px; /* 폼 요소 간 간격 */
        }

        label {
            font-size: 16px;
            color: #333;
            margin-bottom: 8px;
        }

        input[type="text"], textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #bdc3c7;
            border-radius: 5px;
            font-size: 16px;
            background-color: #fff;
            box-sizing: border-box;
        }

        textarea {
            height: 150px;
            resize: vertical;
        }

        input[type="submit"] {
            background-color: #007bff; /* 남색 */
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            width: 100%;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

    button {
    background-color: #ccc; /* 배경색 */
    color: #333; /* 글자 색상 */
    border: none; /* 테두리 없애기 */
    border-radius: 5px; /* 둥근 모서리 */
    padding: 30px 30	px; /* 버튼 크기 조정 */
    font-size: 14px; /* 글자 크기 줄이기 */
    cursor: pointer; /* 클릭할 수 있는 손 모양 */
    width: auto; /* 버튼의 가로 길이 줄이기 */
    margin-bottom: 20px; /* 아래 여백 추가 */
    position: absolute; /* 절대 위치 */
    top: 20px; /* 상단 20px 간격 */
    left: 20px; /* 좌측 20px 간격 */
}

        button:hover {
            background-color: #bbb;
        }

        /* 목록으로 돌아가기 버튼 스타일 */
        .back-button {
            margin-bottom: 20px; /* 폼 위쪽에 위치 */
        }

        /* 로그인 필요 메시지 */
        .login-message {
            color: #fff;
            font-size: 18px;
            margin-top: 20px;
            text-align: center;
        }

    </style>
</head>
<body>
    <div class="container">
        <h1>게시글 작성</h1>

        <!-- 로그인 여부 확인 -->
        <c:if test="${not empty sessionScope.loginUser}">
            <!-- 포스트잇 스타일로 게시글 작성 폼 -->
            <div class="rgyPostIt">
                <form action="${pageContext.request.contextPath}/board/write" method="post">
                    <label for="title">제목:</label>
                    <input type="text" id="title" name="title" required>

                    <label for="content">내용:</label>
                    <textarea id="content" name="content" required></textarea>

                    <!-- 작성자는 자동으로 세션에서 가져옴 -->
                    <input type="hidden" name="writer" value="${sessionScope.user.username}" />

                    <input type="submit" value="등록">
                </form>
            </div>
        </c:if>

        <c:if test="${empty sessionScope.loginUser}">
            <div class="login-message">
                로그인 후 게시글을 작성할 수 있습니다. <a href="${pageContext.request.contextPath}/login">로그인</a> 해주세요.
            </div>
        </c:if>

        <!-- 게시글 목록으로 돌아가기 버튼 -->
        <div class="back-button">
            <a href="${pageContext.request.contextPath}/board/list">
                <button>board</button>
            </a>
        </div>
    </div>
</body>
</html>
