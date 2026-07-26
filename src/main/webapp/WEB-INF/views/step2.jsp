<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Step 2 - ChatModel</title>
</head>
<body style="font-family: sans-serif; margin: 40px;">
<p>ChatModel을 Controller에서 직접 호출</p>
<form method="post" action="<c:url value='/step2'/>">
    <textarea name="message" rows="4" cols="60"></textarea><br/>
    <button type="submit">질문하기</button>
</form>
<c:if test="${not empty answer}">
    <h3>답변</h3>
    <p><c:out value="${answer}"/></p>
</c:if>
<p><a href="<c:url value='/'/>">← 홈</a></p>
</body>
</html>
