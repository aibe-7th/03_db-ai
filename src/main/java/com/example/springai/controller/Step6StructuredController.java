package com.example.springai.controller;

import com.example.springai.dto.MovieRecommendation;
import com.example.springai.service.StructuredChatService;
import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ResponseEntity;
import org.springframework.ai.chat.metadata.Usage;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
public class Step6StructuredController {

    private final StructuredChatService structuredChatService;

    @GetMapping("/step6")
    public String form() {
        return "step6";
    }

    @PostMapping("/step6")
    public String recommend(@RequestParam String keyword, Model model) {
        ResponseEntity<ChatResponse, MovieRecommendation> result = structuredChatService.recommend(keyword);
        MovieRecommendation movie = result.entity();
        Usage usage = result.response().getMetadata().getUsage();

        model.addAttribute("keyword", keyword);
        model.addAttribute("movie", movie);
        model.addAttribute("promptTokens", usage.getPromptTokens());
        model.addAttribute("completionTokens", usage.getCompletionTokens());
        model.addAttribute("totalTokens", usage.getTotalTokens());
        return "step6";
    }

}
