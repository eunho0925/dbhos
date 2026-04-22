<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
    <meta charset="UTF-8">
    
    <style>
        /* 포스트잇 스타일 */
        div.rgyPostIt {
            position: relative;
            display: block;
            padding: 40px 50px;
            margin: 50px auto;
            width: 70%;
            max-width: 900px;
            border: 1px solid #f8f861;
            border-left: 30px solid #f8f861;
            border-bottom-right-radius: 60px 10px;
            font-family: 'Nanum Pen Script', sans-serif;
            font-size: 22px;
            color: #555;
            background: #ffff88;
            background: -moz-linear-gradient(-45deg, #ffff88 81%, #ffff88 82%, #ffff88 82%, #ffffc6 100%);
            background: -webkit-linear-gradient(-45deg, #ffff88 81%, #ffff88 82%, #ffff88 82%, #ffffc6 100%);
            background: linear-gradient(135deg, #ffff88 81%, #ffff88 82%, #ffff88 82%, #ffffc6 100%);
            transition: all 0.2s;
            -webkit-transition: all 0.2s;
            max-height: 100%;
            height: auto;
            overflow: auto;
        }

        div.rgyPostIt::after {
            content: " ";
            position: absolute;
            z-index: -1;
            right: 0;
            bottom: 35px;
            width: 150px;
            height: 30px;
            background-color: rgba(0, 0, 0, 0);
            box-shadow: 2px 35px 5px rgba(0, 0, 0, 0.4);
            -webkit-box-shadow: 2px 35px 5px rgba(0, 0, 0, 0.4);
            transform: matrix(-1, -0.1, 0, 1, 0, 0);
        }

        div.rgyPostIt:hover {
            border-bottom-right-radius: 75px 30px;
        }

        div.rgyPostIt:hover::after {
            box-shadow: 2px 37px 7px rgba(0, 0, 0, 0.37);
        }

        /* 포스트잇 내용 스타일 */
        div.rgyPostIt > p {
            padding: 10px 0;
        }

        div.rgyPostIt > p > span {
            font-weight: bold;
            color: #333;
        }

        /* 제목 스타일 */
        div.rgyPostIt > p.title {
            font-size: 26px;
            margin-bottom: 15px;
        }

        /* 작성자와 작성일 한 줄에 표시 */
        div.rgyPostIt > p.writer-date {
            font-size: 18px;
            color: #777;
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        /* 내용 스타일 */
        div.rgyPostIt > p.content {
            font-size: 16px;
            color: #555;
            white-space: pre-wrap;
            word-wrap: break-word;
            max-width: 100%;
            line-height: 1.6;
        }

        /* 버튼 스타일 - 중앙 배치 */
        .button-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }

        .button-container a {
            text-decoration: none;
        }

        button {
            padding: 10px 20px;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    

    <!-- 포스트잇 스타일로 감싼 게시글 정보 -->
    <div class="rgyPostIt">
        <p class="title">${board.title}</p>
        
        <!-- 작성자와 작성일을 한 줄로 나열 -->
        <p class="writer-date">
            <span>작성자: ${board.writer}</span>
            <span>작성일: ${board.formattedRegdate}</span>
        </p>

        <!-- 내용 -->
        <p class="content">${board.content}</p>
    </div>

    <!-- 버튼들을 중앙에 배치 -->
    <div class="button-container">
        <!-- 수정 버튼 -->
        <a href="${pageContext.request.contextPath}/board/edit?id=${board.id}">
            <button>수정</button>
        </a>

        <!-- 삭제 버튼 -->
        <c:if test="${sessionScope.loginUser.id == board.writer}">
        <a href="${pageContext.request.contextPath}/board/delete?id=${board.id}">
            <button>삭제</button>
        </a>
		</c:if>
        <!-- 목록으로 돌아가기 버튼 -->
        <a href="${pageContext.request.contextPath}/board/list">
            <button>목록으로</button>
        </a>
    </div>
</body>
</html>
