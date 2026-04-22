<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시글 수정</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
    <style>
        /* 페이지 기본 스타일 */
        body {
            font-family: 'Arial', sans-serif;
            background: #242943; /* 남색 배경 */
            color: #fff; /* 기본 텍스트 색상 */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            padding: 20px;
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
            background-color: #ccc;
            color: #333;
            border: none;
            border-radius: 5px;
            padding: 12px 20px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            margin-top: 20px;
        }

        button:hover {
            background-color: #bbb;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>게시글 수정</h1>

        <!-- 로그인 여부 확인 -->
        <c:if test="${not empty sessionScope.loginUser}">
            <!-- 본인이 작성한 게시글만 수정할 수 있도록 조건 추가 -->
            <c:if test="${sessionScope.loginUser.id == board.writer}">
                <!-- 포스트잇 스타일로 수정 폼 -->
                <div class="rgyPostIt">
                    <form action="${pageContext.request.contextPath}/board/edit" method="post">
                        <input type="hidden" name="id" value="${board.id}"> <!-- 게시글 ID 전달 -->

                        <label for="title">제목</label>
                        <input type="text" id="title" name="title" value="${board.title}" required><br><br>

                        <label for="content">내용</label><br>
                        <textarea id="content" name="content" rows="10" cols="50" required>${board.content}</textarea><br><br>

                        <input type="submit" value="수정 완료">
                    </form>
                </div>
                <!-- 취소 버튼 -->
                <a href="${pageContext.request.contextPath}/board/view?id=${board.id}">
                    <button>취소</button>
                </a>
            </c:if>
            <c:if test="${sessionScope.loginUser.id != board.writer}">
                <h1>자신의 게시글만 수정할 수 있습니다.</h1>
                <a href="${pageContext.request.contextPath}/board/view?id=${board.id}">
                <button>back</button>
                </a>
            </c:if>
        </c:if>

        <!-- 로그인 하지 않은 경우 -->
        <c:if test="${empty sessionScope.loginUser}">
        	
            <h1>로그인 후 수정이 가능합니다.</h1>
             <a href="${pageContext.request.contextPath}/board/view?id=${board.id}">
                <button>back</button>
                </a>
        </c:if>
    </div>
</body>
</html>
