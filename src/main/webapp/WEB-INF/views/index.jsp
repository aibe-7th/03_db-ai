<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Spring AI 예제</title>
</head>
<body style="font-family: sans-serif; margin: 40px;">
<h1>Spring AI 단계별 예제</h1>
<div style="display:flex; flex-direction:column; gap:12px;">
    <div style="border:1px solid #ccc; padding:8px;">
        <strong>Step 1 — 설정 (화면 없음)</strong>
        <p style="margin:4px 0 0 0;">
            spring-ai-bom으로 버전 일괄 관리<br/>
            제공자별 스타터(openai, google-genai) 추가<br/>
            .env.example을 .env로 복사해 키 입력 후 spring.config.import로 주입
        </p>
    </div>
    <div>
        <a href="<c:url value='/step2'/>">Step 2</a> — ChatModel을 Controller에서 직접 호출하는 저수준 예제
    </div>
    <div>
        <a href="<c:url value='/step3'/>">Step 3</a> — ChatClient를 Service 계층에 두고 Controller는 위임
    </div>
    <div>
        <a href="<c:url value='/step4'/>">Step 4</a> — ChatOptions로 temperature/maxTokens를 런타임에 오버라이드
    </div>
    <div>
        <a href="<c:url value='/step5'/>">Step 5</a> — Groq와 Gemini 두 제공자에 같은 질문을 보내 결과 비교
    </div>
    <div>
        <a href="<c:url value='/step6'/>">Step 6</a> — 구조화 출력(record)과 토큰 사용량 메타데이터 확인
    </div>
</div>
</body>
</html>
