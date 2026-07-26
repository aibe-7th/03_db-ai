package com.example.springai.service;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class MultiProviderChatService {

    private final ChatClient chatClient;

    @Qualifier("geminiChatClient")
    private final ChatClient geminiChatClient;

    public String askGroq(String q) {
        return chatClient.prompt().user(q).call().content();
    }

    public String askGemini(String q) {
        return geminiChatClient.prompt().user(q).call().content();
    }

}
