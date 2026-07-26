<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Step 5 - 다중 제공자 비교</title>
</head>
<body style="font-family: sans-serif; margin: 40px;">
<p>같은 질문을 Groq와 Gemini 두 제공자에 보내 결과를 비교</p>
<form method="post" action="<c:url value='/step5'/>">
    <textarea name="message" rows="4" cols="60"><c:out value="${message}"/></textarea><br/>
    <button type="submit">질문하기</button>
</form>
<c:if test="${not empty groqAnswer or not empty geminiAnswer}">
    <div style="display:flex; gap:16px; margin-top:16px;">
        <div style="flex:1;">
            <h3>Groq (qwen/qwen3.6-27b)</h3>
            <p><c:out value="${groqAnswer}"/></p>
        </div>
        <div style="flex:1;">
            <h3>Gemini (gemini-3.5-flash-lite)</h3>
            <p><c:out value="${geminiAnswer}"/></p>
        </div>
    </div>
</c:if>
<p><a href="<c:url value='/'/>">← 홈</a></p>
</body>
</html>
