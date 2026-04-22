<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>게시판 목록</title>
    <style>
        /* 페이지 기본 스타일 */
        body {
            font-family: 'Arial', sans-serif;
            background: #242943; /* 남색 배경 */
            margin: 0;
            padding: 20px;
            color: #fff; /* 기본 텍스트 색상 */
        }

        h1 {
            color: #ffffff; /* 제목은 흰색 */
            font-size: 26px;
            margin-bottom: 20px;
            text-align: center;
        }

        /* 글쓰기 버튼 스타일 */
        .button.primary {
            padding: 10px 20px;
            background-color: #007bff; /* 남색 버튼 */
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
        }

        .button.primary:hover {
            background-color: #0056b3;
        }

        /* 포스트잇 스타일 */
        .rgyPostIt {
            position: relative;
            display: block;
            padding: 20px;
            margin: 15px;
            width: 30%;
            border: 1px solid #f8f861;
            border-left: 30px solid #f8f861;
            border-bottom-right-radius: 60px 10px;
            font-family: 'Nanum Pen Script', sans-serif;
            font-size: 16px;
            color: #555;
            background: #ffff88;
            background: -moz-linear-gradient(-45deg, #ffff88 81%, #ffff88 82%, #ffff88 82%, #ffffc6 100%);
            background: -webkit-linear-gradient(-45deg, #ffff88 81%, #ffff88 82%, #ffff88 82%, #ffffc6 100%);
            background: linear-gradient(135deg, #ffff88 81%, #ffff88 82%, #ffff88 82%, #ffffc6 100%);
            transition: all 0.2s;
            -webkit-transition: all 0.2s;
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

        /* 게시글 정보 스타일 */
        .post-info {
            margin-bottom: 10px;
        }

        .post-info span {
            font-weight: bold;
        }

        .post-info .detail-btn {
            display: inline-block;
            margin-top: 10px;
            text-align: center;
        }

        /* 게시글 목록 스타일 */
        .post-list {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around; /* 3개씩 가로로 배치 */
            margin-top: 20px;
        }

        .post-list .rgyPostIt {
            width: 30%; /* 각 포스트잇의 너비 설정 */
        }

        /* 페이지네이션 스타일 */
        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 40px;
            gap: 10px;
            list-style: none;
            padding: 0;
        }

        .pagination .page,
        .pagination .button {
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            padding: 8px 14px;
            border-radius: 5px;
            border: 1px solid #ccc;
            background-color: #f9f9f9;
            color: #007bff;
            text-decoration: none;
            cursor: pointer;
        }

        .pagination .page.active {
            background-color: #007bff;
            color: white;
            font-weight: bold;
        }

        .pagination .button.disabled {
            background-color: #ddd;
            color: #999;
            cursor: not-allowed;
        }

        .pagination .button:hover:not(.disabled),
        .pagination .page:hover {
            background-color: #0056b3;
            color: white;
        }

        /* 버튼 크기 조정 */
        .button.primary.small {
            padding: 5px 10px;
            font-size: 14px;
        }

        .pagination .button.small {
            font-size: 14px;
        }
    </style>
</head>
<body>
    <h1>게시판 목록</h1>

    <!-- 글쓰기 버튼 -->
    <div style="text-align: center;">
        <a href="${pageContext.request.contextPath}/board/write"><button class="button primary">글쓰기</button></a>
    </div>

    <!-- 포스트잇 스타일로 게시글 목록 -->
    <div class="post-list">
        <c:forEach var="board" items="${boards}">
            <div class="rgyPostIt">
                <div class="post-info">
                    <p><span>번호:</span> ${board.id}</p>
                    <p><span>제목:</span> ${board.title}</p>
                    <p><span>작성자:</span> ${board.writer}</p>
                    <p><span>작성일:</span> ${board.formattedRegdate}</p>
                </div>
                <div class="post-info detail-btn">
                    <a href="${pageContext.request.contextPath}/board/view?id=${board.id}">
                        <button class="button primary small">상세보기</button>
                    </a>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- 홈 버튼 -->
    <div style="text-align: center; margin-top: 20px;">
        <a href="${pageContext.request.contextPath}/"><button class="button primary" type="button">홈</button></a>
    </div>

   <!-- 페이지네이션 -->
<ul class="pagination">

    <!-- 이전 블럭으로 이동 -->
    <c:if test="${startPage > 1}">
        <li>
            <a href="${pageContext.request.contextPath}/board/list?page=${startPage - 1}" class="button small">이전</a>
        </li>
    </c:if>

    <!-- 페이지 번호 리스트 -->
    <c:forEach var="i" begin="${startPage}" end="${endPage}">
        <li>
            <a href="${pageContext.request.contextPath}/board/list?page=${i}" class="page ${i == currentPage ? 'active' : ''}">
                ${i}
            </a>
        </li>
    </c:forEach>

    <!-- 다음 블럭으로 이동 -->
    <c:if test="${endPage < totalPages}">
        <li>
            <a href="${pageContext.request.contextPath}/board/list?page=${endPage + 1}" class="button small">다음</a>
        </li>
    </c:if>

</ul>
</body>
</html>
