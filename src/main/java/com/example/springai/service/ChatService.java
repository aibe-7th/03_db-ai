package com.example.springai.service;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.prompt.ChatOptions;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class ChatService {

    private final ChatClient chatClient;

    public String ask(String userInput) {
        return chatClient.prompt().user(userInput).call().content();
    }

    public String ask(String userInput, Double temperature, Integer maxTokens) {
        ChatOptions.Builder<?> options = ChatOptions.builder()
                .temperature(temperature)
                .maxTokens(maxTokens);
        return chatClient.prompt().user(userInput).options(options).call().content();
    }

}
