<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Step 4 - ChatOptions</title>
</head>
<body style="font-family: sans-serif; margin: 40px;">
<p>같은 질문을 temperature 0.0 / 1.5 로 각각 보내 결과 차이를 비교해 보세요.</p>
<form method="post" action="<c:url value='/step4'/>">
    <textarea name="message" rows="4" cols="60"><c:out value="${message}"/></textarea><br/>
    <div style="display:flex; flex-direction:row; gap:16px; margin-top:8px;">
        <label>temperature
            <input type="number" step="0.1" min="0" max="2" name="temperature"
                   value="${empty temperature ? 0.7 : temperature}"/>
        </label>
        <label>maxTokens
            <input type="number" name="maxTokens" value="${empty maxTokens ? 512 : maxTokens}"/>
        </label>
    </div>
    <button type="submit" style="margin-top:8px;">질문하기</button>
</form>
<c:if test="${not empty answer}">
    <h3>답변</h3>
    <p><c:out value="${answer}"/></p>
</c:if>
<p><a href="<c:url value='/'/>">← 홈</a></p>
</body>
</html>
