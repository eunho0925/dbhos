<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
    <title>내 예약 목록</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/main.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/custom.css" />
    <noscript><link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/noscript.css" /></noscript>

    <style>
		       body {
		    font-family: 'Noto Sans KR', sans-serif;
		    padding: 2rem;
		    color: #fff; /* ✅ 전체 기본 텍스트를 흰색으로 */
		    background-color: #1d2140; /* 배경이 어두우면 가독성 ↑ */
		}
		
		h2, p {
		    color: #fff; /* ✅ 상단 제목과 시간도 흰색으로 */
		}
		
		table {
		    width: 100%;
		    border-collapse: collapse;
		    background-color: #fff;
		    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
		    border-radius: 10px;
		    overflow: hidden;
		    color: #000; /* ✅ 표 내부 텍스트는 검정색으로 */
		}
		
		th, td {
		    padding: 14px;
		    text-align: center;
		    vertical-align: middle; /* ✅ 수직 가운데 정렬 */
		    border-bottom: 1px solid #ddd;
		}
		
		th {
		    background-color: #2e89ff;
		    color: white;
		}

        

        tr:hover {
            background-color: #f5f5f5;
        }

        form {
            margin: 0;
        }

        select, button {
            padding: 6px 10px;
            font-size: 14px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        select {
            color: #000;
        }

        button {
            background-color: #2e89ff;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #1c6ed2;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #e0e0e0;
            border-radius: 6px;
            text-decoration: none;
            color: #000;
        }

        a:hover {
            background-color: #ccc;
        }
    </style>
</head>
<body>

<h2>📅 내 예약 목록</h2>
<p>현재 시간: ${serverTime}</p>

<c:if test="${empty reservations}">
    <p>등록된 예약이 없습니다.</p>
</c:if>

<c:if test="${not empty reservations}">
    <table>
        <thead>
        <tr>
            <th>예약 ID</th>
            <th>병원 이름</th>
            <th>예약 날짜</th>
            <th>예약 시간</th>
            <th>상태 관리</th>
            <th>등록일</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="res" items="${reservations}">
            <tr>
                <td>${res.id}</td>
                <td>${res.hospitalName}</td>
                <td><fmt:formatDate value="${res.reservationDate}" pattern="yyyy-MM-dd" /></td>
                <td>${res.reservationTime}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/reservation/updateStatus" method="post" style="display:inline-block; margin-bottom: 5px;">
                        <input type="hidden" name="id" value="${res.id}" />
                        <select name="status">
                            <option value="예약완료" ${res.status == '예약완료' ? 'selected' : ''}>예약완료</option>
                            <option value="진료완료" ${res.status == '진료완료' ? 'selected' : ''}>진료완료</option>
                            <option value="취소됨" ${res.status == '취소됨' ? 'selected' : ''}>취소됨</option>
                        </select>
                        <button type="submit">변경</button>
                    </form>
                    <form action="${pageContext.request.contextPath}/reservation/delete" method="post" style="display:inline-block;">
                        <input type="hidden" name="id" value="${res.id}" />
                        <button type="submit" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</button>
                    </form>
                </td>
                <td><fmt:formatDate value="${res.createdAt}" pattern="yyyy-MM-dd HH:mm" /></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>

<a href="${pageContext.request.contextPath}/">🏠 홈으로</a>

</body>
</html>
