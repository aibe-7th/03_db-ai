package com.example.springai.service;

import com.example.springai.dto.MovieRecommendation;
import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.client.ResponseEntity;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class StructuredChatService {

    private final ChatClient chatClient;

    public ResponseEntity<ChatResponse, MovieRecommendation> recommend(String keyword) {
        return chatClient.prompt()
                .user("다음 키워드에 어울리는 영화 한 편을 추천해줘: " + keyword)
                .call()
                .responseEntity(MovieRecommendation.class);
    }

}
