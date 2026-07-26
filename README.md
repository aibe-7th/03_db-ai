# spring-ai

Spring AI 기초 실습 프로젝트. Spring Boot 4.0.2 / Java 17 / Spring AI 2.0.0 / JSP·JSTL / war 패키징.

## 빠른 시작 (IntelliJ)

1. `.env` 준비
   ```bash
   cp .env.example .env   # GROQ_API_KEY, GEMINI_API_KEY 입력
   ```
2. `SpringAiApplication` 의 `main()` 을 IntelliJ에서 실행 (최초 1회, Run Configuration 자동 생성)
3. **`Run/Debug Configurations` → `Modify options` → `Add dependencies with "provided" scope to classpath` 체크**
   (Tomcat, Jasper가 `provided` 스코프라 이 옵션 없이는 기동 실패)
4. `http://localhost:8080/` 접속

## Step 목록

| Step | URL | 배우는 내용 |
|---|---|---|
| 1 | (화면 없음) | `spring-ai-bom`, 제공자 스타터, `.env` 설정 |
| 2 | `/step2` | `ChatModel` 을 Controller에서 직접 호출 |
| 3 | `/step3` | `ChatClient` + Service 계층, `defaultSystem` |
| 4 | `/step4` | `ChatOptions` 로 temperature/maxTokens 런타임 오버라이드 |
| 5 | `/step5` | Groq vs Gemini, `@Primary`/`@Qualifier` 로 다중 빈 구분 |
| 6 | `/step6` | `.responseEntity()` 로 구조화 출력 + 토큰 사용량 |

상세한 실습 순서와 확인 질문은 [`EXERCISE.md`](./EXERCISE.md) 를 참고한다.

---

`.env` 에는 실제 API 키가 들어가므로 절대 커밋하지 않는다.
