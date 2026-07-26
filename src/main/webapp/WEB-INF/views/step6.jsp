<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Step 6 - 구조화 출력</title>
</head>
<body style="font-family: sans-serif; margin: 40px;">
<p>한 번의 호출로 자바 객체 매핑 결과와 토큰 사용량을 함께 받아옵니다.</p>
<form method="post" action="<c:url value='/step6'/>">
    <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="예: 우주, 첫사랑, 복수"/>
    <button type="submit">추천받기</button>
</form>
<c:if test="${not empty movie}">
    <h3>추천 영화</h3>
    <table border="1" cellpadding="6" cellspacing="0">
        <tr><th>제목</th><td><c:out value="${movie.title}"/></td></tr>
        <tr><th>연도</th><td><c:out value="${movie.year}"/></td></tr>
        <tr><th>장르</th><td><c:out value="${movie.genre}"/></td></tr>
        <tr><th>추천 이유</th><td><c:out value="${movie.reason}"/></td></tr>
    </table>
    <h3>토큰 사용량</h3>
    <ul>
        <li>prompt tokens: <c:out value="${promptTokens}"/></li>
        <li>completion tokens: <c:out value="${completionTokens}"/></li>
        <li>total tokens: <c:out value="${totalTokens}"/></li>
    </ul>
</c:if>
<p><a href="<c:url value='/'/>">← 홈</a></p>
</body>
</html>
