# Spring AI 기초 실습 가이드

이 문서는 강의 자료(Spring AI 기초)를 따라가며 Step 1 ~ Step 6 을 순서대로 실습하기 위한 상세 가이드다.

## 0. 사전 준비

- JDK 17
- IntelliJ IDEA
- API 키 발급 (둘 다 무료 티어 제공)
  - Groq: `https://console.groq.com`
  - Google AI Studio(Gemini): `https://aistudio.google.com/apikey`

> Step 2 ~ Step 4 는 **Groq 키만 있어도 실습 가능**하다. Gemini 키는 Step 5 부터 필요하다.

---

## Step 1 — 프로젝트 설정 (화면 없음)

### `pom.xml` 핵심 4가지

| 항목 | 왜 넣었나 |
|---|---|
| `spring-ai-bom` (2.0.0, `dependencyManagement`로 import) | Spring AI 관련 의존성 버전을 한 곳에서 관리한다. 이 덕분에 아래 스타터들에 `<version>` 을 적지 않아도 된다 |
| `spring-ai-starter-model-openai` | Groq(OpenAI 호환 API)를 호출하기 위한 스타터 |
| `spring-ai-starter-model-google-genai` | Gemini를 호출하기 위한 전용 스타터 |
| `tomcat-embed-jasper` (`provided`) | JSP를 서블릿으로 컴파일하는 데 필요. `provided` 스코프이므로 실행 시 별도 처리가 필요하다 (아래 IntelliJ 실행 방법 참고) |

### `.env` 설정

```bash
cp .env.example .env
```

이후 `.env` 파일을 열어 `GROQ_API_KEY`, `GEMINI_API_KEY` 값을 실제 키로 채운다. `.env` 는 `.gitignore` 에 등록되어 있어 커밋되지 않는다.

### `spring.config.import` 해석

```properties
spring.config.import=optional:file:.env[.properties]
```

- `optional:` — 이 설정 소스가 없어도(파일이 없어도) 기동 실패로 이어지지 않는다.
- `file:.env` — 프로젝트 루트의 `.env` 파일을 가리킨다.
- `[.properties]` — `.env` 파일을 `.properties` 포맷(= `key=value`)으로 해석하라는 지시.

### `.options.` 프로퍼티 deprecated

Spring AI 2.0부터 `.options.` 세그먼트가 붙은 프로퍼티는 deprecated 되었다. 실제 `application.properties` 에도 구문법이 주석으로 남아 있고 바로 아래에 신문법이 쓰여 있다.

| 구문법 (deprecated) | 신문법 |
|---|---|
| `spring.ai.openai.chat.options.model` | `spring.ai.openai.chat.model` |
| `spring.ai.openai.chat.options.temperature` | `spring.ai.openai.chat.temperature` |
| `spring.ai.openai.chat.options.max-tokens` | `spring.ai.openai.chat.max-completion-tokens` |
| `spring.ai.google.genai.chat.options.model` | `spring.ai.google.genai.chat.model` |
| `spring.ai.google.genai.chat.options.temperature` | `spring.ai.google.genai.chat.temperature` |

`max-tokens` 는 경로가 바뀌었을 뿐 아니라, OpenAI API 차원에서도 `max_tokens` 자체가 deprecated 되어 `max_completion_tokens` 로 대체되었다. 그래서 최종적으로는 `spring.ai.openai.chat.max-completion-tokens` 를 쓴다.

### IntelliJ 실행 방법

이 프로젝트를 IntelliJ에서 처음 실행할 때 막히는 지점이 몇 가지 있다. 순서대로 확인한다.

1. `SpringAiApplication` 클래스의 `main()` 메서드 옆 초록 삼각형을 눌러 **최초 1회 실행**한다. 이때 Run Configuration이 자동으로 생성된다.
2. **`Run/Debug Configurations` → 방금 생성된 구성 선택 → `Modify options` → `Add dependencies with "provided" scope to classpath` 를 반드시 체크한다.** `spring-boot-starter-tomcat` 과 `tomcat-embed-jasper` 가 모두 `provided` 스코프이기 때문에, 이 옵션을 켜지 않으면 Tomcat/JSP 관련 클래스를 찾지 못해 기동에 실패한다.
3. `Working directory` 는 프로젝트 루트여야 `file:.env` 경로가 정상적으로 해석된다. (기본값이면 대개 문제없다.)
4. 기동 후 `http://localhost:8080/` 로 접속한다.
5. 이 프로젝트는 Lombok을 사용하므로 `Settings → Build, Execution, Deployment → Compiler → Annotation Processors` 에서 **`Enable annotation processing`** 이 켜져 있어야 한다. 꺼져 있으면 `@RequiredArgsConstructor` 로 만들어지는 생성자가 생성되지 않아 컴파일 에러가 난다.

---

## Step 2 — `ChatModel` 저수준 호출 (`/step2`)

### 무엇을 배우나
`ChatClient` 같은 편의 계층 없이, `ChatModel` 을 Controller에서 직접 호출해 가장 저수준의 사용법을 확인한다.

### 관련 파일
- `src/main/java/com/example/springai/controller/Step2ChatModelController.java`
- `src/main/webapp/WEB-INF/views/step2.jsp`

### 핵심 코드

```java
@Controller
@RequiredArgsConstructor
public class Step2ChatModelController {

    @Qualifier("openAiChatModel")
    private final ChatModel chatModel;

    @PostMapping("/step2")
    public String ask(@RequestParam String message, Model model) {
        String answer = chatModel.call(message);
        model.addAttribute("answer", answer);
        return "step2";
    }
}
```

### 실행해 보기
1. `http://localhost:8080/step2` 접속
2. `message` 입력창(textarea)에 `"스프링 부트가 뭐야?"` 같은 질문 입력 후 제출
3. 화면 하단에 Groq 모델의 답변이 그대로 출력된다

### 확인 질문
- 스타터를 2개(OpenAI, Google GenAI)를 넣었는데, `@Qualifier("openAiChatModel")` 없이 `ChatModel` 을 주입하면 왜 실패할까?
- `chatModel.call(message)` 는 문자열을 받아 문자열을 반환한다. 대화 히스토리나 시스템 프롬프트는 어떻게 다루면 좋을까? (Step 3에서 답을 확인한다)

---

## Step 3 — `ChatClient` + Service 계층 (`/step3`)

### 무엇을 배우나
`ChatClient` 를 Service 계층에 두고, Controller는 Service에 위임만 하는 계층 구조를 익힌다.

### 관련 파일
- `src/main/java/com/example/springai/config/ChatClientConfig.java`
- `src/main/java/com/example/springai/service/ChatService.java`
- `src/main/java/com/example/springai/controller/Step3ChatClientController.java`
- `src/main/webapp/WEB-INF/views/step3.jsp`

### 핵심 코드

```java
@Bean
@Primary
public ChatClient chatClient(@Qualifier("openAiChatModel") ChatModel chatModel) {
    return ChatClient.builder(chatModel)
            .defaultSystem("당신은 친절한 한국어 AI 도우미입니다.")
            .build();
}
```

```java
@Service
@RequiredArgsConstructor
public class ChatService {

    private final ChatClient chatClient;

    public String ask(String userInput) {
        return chatClient.prompt().user(userInput).call().content();
    }
}
```

### 실행해 보기
1. `http://localhost:8080/step3` 접속
2. `message` 에 아무 질문이나 입력
3. 답변 말투가 Step 2보다 더 친절하고 정중한지 비교해 본다 (`defaultSystem` 효과)

### 확인 질문
- `defaultSystem("당신은 친절한 한국어 AI 도우미입니다.")` 를 지우면 답변 말투가 어떻게 달라질까?
- Controller가 `ChatClient` 를 직접 쓰지 않고 `ChatService` 를 거치게 한 이유는 무엇일까?

---

## Step 4 — `ChatOptions` 런타임 오버라이드 (`/step4`)

### 무엇을 배우나
`application.properties` 에 설정된 기본 옵션(`temperature`, `max-completion-tokens`)을 요청마다 다른 값으로 덮어쓰는 방법을 익힌다.

### 관련 파일
- `src/main/java/com/example/springai/service/ChatService.java`
- `src/main/java/com/example/springai/controller/Step4OptionsController.java`
- `src/main/webapp/WEB-INF/views/step4.jsp`

### 핵심 코드

```java
public String ask(String userInput, Double temperature, Integer maxTokens) {
    ChatOptions.Builder<?> options = ChatOptions.builder()
            .temperature(temperature)
            .maxTokens(maxTokens);
    return chatClient.prompt().user(userInput).options(options).call().content();
}
```

```java
@PostMapping("/step4")
public String ask(@RequestParam String message,
                   @RequestParam(defaultValue = "0.7") Double temperature,
                   @RequestParam(defaultValue = "512") Integer maxTokens,
                   Model model) {
    ...
}
```

### 실행해 보기
1. `http://localhost:8080/step4` 접속
2. `message` 에 `"오늘 저녁 메뉴를 추천해줘"` 같은 개방형 질문 입력
3. **같은 질문을 `temperature` 를 0.0 으로 두고 두 번 제출**해 답변이 거의 동일하게 나오는지 확인
4. **같은 질문을 `temperature` 를 1.5 로 두고 두 번 제출**해 답변이 매번 다르게 나오는지 확인
5. `maxTokens` 값을 작게(예: 50) 줄여 답변이 중간에 끊기는지도 확인해 본다

### 확인 질문
- temperature가 낮을 때와 높을 때 답변의 일관성/창의성 차이는 어떻게 나타났나?
- `maxTokens` 를 너무 작게 주면 어떤 문제가 생기는가?

---

## Step 5 — Groq vs Gemini 동시 비교 (`/step5`)

### 무엇을 배우나
같은 타입(`ChatModel`, `ChatClient`)의 빈이 여러 개 있을 때 `@Primary` 와 `@Qualifier` 로 구분해 동시에 사용하는 방법을 익힌다.

### 관련 파일
- `src/main/java/com/example/springai/config/ChatClientConfig.java`
- `src/main/java/com/example/springai/service/MultiProviderChatService.java`
- `src/main/java/com/example/springai/controller/Step5MultiProviderController.java`
- `src/main/webapp/WEB-INF/views/step5.jsp`

### 핵심 코드

```java
@Bean
@Primary
public ChatClient chatClient(@Qualifier("openAiChatModel") ChatModel chatModel) { ... }  // Groq

@Bean
public ChatClient geminiChatClient(@Qualifier("googleGenAiChatModel") ChatModel chatModel) {
    return ChatClient.builder(chatModel).build();
}
```

```java
@Service
@RequiredArgsConstructor
public class MultiProviderChatService {

    private final ChatClient chatClient;               // @Primary = Groq

    @Qualifier("geminiChatClient")
    private final ChatClient geminiChatClient;

    public String askGroq(String q) { return chatClient.prompt().user(q).call().content(); }
    public String askGemini(String q) { return geminiChatClient.prompt().user(q).call().content(); }
}
```

### 실행해 보기
1. `http://localhost:8080/step5` 접속 (Groq, Gemini 키가 모두 필요)
2. `message` 에 같은 질문(예: `"인공지능의 미래를 한 문단으로 설명해줘"`) 입력
3. 화면 좌우로 Groq(`qwen/qwen3.6-27b`)와 Gemini(`gemini-3.5-flash-lite`)의 답변이 나란히 출력된다

### 확인 질문
- `MultiProviderChatService` 의 `chatClient` 필드에는 왜 `@Qualifier` 가 없어도 동작할까? (`@Primary` 의 역할)
- `geminiChatClient` 필드의 `@Qualifier` 를 지우면 어떤 예외가 발생할까?

---

## Step 6 — 구조화 출력 + 토큰 사용량 (`/step6`)

### 무엇을 배우나
`.responseEntity()` 로 한 번의 호출에서 자바 레코드로 매핑된 결과와 `ChatResponse`(토큰 사용량 포함)를 함께 받는 방법을 익힌다.

### 관련 파일
- `src/main/java/com/example/springai/dto/MovieRecommendation.java`
- `src/main/java/com/example/springai/service/StructuredChatService.java`
- `src/main/java/com/example/springai/controller/Step6StructuredController.java`
- `src/main/webapp/WEB-INF/views/step6.jsp`

### 핵심 코드

```java
@Builder
public record MovieRecommendation(String title, int year, String genre, String reason) {}
```

```java
public ResponseEntity<ChatResponse, MovieRecommendation> recommend(String keyword) {
    return chatClient.prompt()
            .user("다음 키워드에 어울리는 영화 한 편을 추천해줘: " + keyword)
            .call()
            .responseEntity(MovieRecommendation.class);
}
```

```java
ResponseEntity<ChatResponse, MovieRecommendation> result = structuredChatService.recommend(keyword);
MovieRecommendation movie = result.entity();
Usage usage = result.response().getMetadata().getUsage();
```

### 실행해 보기
1. `http://localhost:8080/step6` 접속
2. `keyword` 에 `"우주"`, `"첫사랑"`, `"복수"` 등을 입력해 추천받기
3. 제목/연도/장르/추천 이유가 표로 나오고, 그 아래에 prompt/completion/total 토큰 수가 함께 표시되는지 확인

### 확인 질문
- 코드 어디에도 "JSON으로 답해줘" 라는 프롬프트를 직접 쓰지 않았는데, 어떻게 `MovieRecommendation` 객체로 매핑될까? (Spring AI가 `MovieRecommendation` 의 필드 스키마를 자동으로 프롬프트에 주입하기 때문이다)
- `askWithMetadata` 를 따로 호출하지 않고 `responseEntity()` 하나로 합친 이유는 무엇일까? (API 호출 횟수와 관련이 있다)

---

## 부록 A — Lombok 주의사항

이 프로젝트는 생성자를 직접 쓰는 대신 Lombok의 `@RequiredArgsConstructor` 를 사용한다. 그런데 `@RequiredArgsConstructor` 가 만드는 생성자 파라미터에는 **필드에 붙은 `@Qualifier` 가 기본적으로 복사되지 않는다.** 이 프로젝트는 `ChatModel`, `ChatClient` 빈이 각각 2개씩 존재하므로, `@Qualifier` 가 생성자까지 전달되지 않으면 `NoUniqueBeanDefinitionException` 으로 기동이 실패한다.

루트의 `lombok.config` 가 이 문제를 해결한다.

```
lombok.copyableAnnotations += org.springframework.beans.factory.annotation.Qualifier
```

이 설정 덕분에 아래처럼 필드에 붙인 `@Qualifier` 가 생성자 파라미터까지 그대로 복사된다.

```java
@Qualifier("openAiChatModel")
private final ChatModel chatModel;
```

---

## 부록 B — 자주 겪는 오류

| 증상 | 원인 | 해결 |
|---|---|---|
| 기동 시 `ClassNotFoundException` / Tomcat 관련 실패 | `provided` 스코프 의존성(Tomcat, Jasper)이 실행 classpath에 포함되지 않음 | IntelliJ Run Configuration에서 `Add dependencies with "provided" scope to classpath` 체크 |
| 404 Not Found | JSP 경로 또는 `spring.mvc.view.prefix`/`suffix` 설정 문제 | `application.properties` 의 `spring.mvc.view.prefix=/WEB-INF/views/`, `spring.mvc.view.suffix=.jsp` 와 실제 JSP 위치(`src/main/webapp/WEB-INF/views/`) 확인 |
| 401 / 403 | `.env` 에 키를 입력하지 않음 | 키가 없어도 애플리케이션은 정상 기동되도록 `${GROQ_API_KEY:}` 처럼 빈 기본값을 두었다. 실제 호출 시점에만 인증 오류가 난다. `.env` 에 키를 채워 넣는다 |
| `NoUniqueBeanDefinitionException` | `@Qualifier` 누락 또는 `lombok.config` 누락/미적용 | 필드에 `@Qualifier` 가 붙어 있는지, IntelliJ의 annotation processing이 켜져 있는지 확인 |
| JSP에서 한글이 깨짐 | 페이지 인코딩 설정 누락 | JSP 첫 줄의 `<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>` 확인 |

---

## 부록 C — 더 해보기

- `application.properties` 의 모델 ID(`spring.ai.openai.chat.model`, `spring.ai.google.genai.chat.model`)를 각 제공자 콘솔에서 확인한 다른 모델로 바꿔 보기
- `spring.ai.openai.base-url` 을 NVIDIA NIM 주소로 바꿔서, OpenAI 호환 규격 덕분에 코드 변경 없이 제공자만 바뀌는 것을 체감해 보기
- `chatClient.prompt().user(...).stream().content()` 로 스트리밍 응답을 만들어 보기
