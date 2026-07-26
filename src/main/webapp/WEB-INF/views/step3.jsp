<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Step 3 - ChatClient</title>
</head>
<body style="font-family: sans-serif; margin: 40px;">
<p>ChatClient를 Service 계층에 두고 Controller는 위임</p>
<form method="post" action="<c:url value='/step3'/>">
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
