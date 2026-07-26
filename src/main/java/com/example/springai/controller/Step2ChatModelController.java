package com.example.springai.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
public class Step2ChatModelController {

    @Qualifier("openAiChatModel")
    private final ChatModel chatModel;

    @GetMapping("/step2")
    public String form() {
        return "step2";
    }

    @PostMapping("/step2")
    public String ask(@RequestParam String message, Model model) {
        String answer = chatModel.call(message);
        model.addAttribute("answer", answer);
        return "step2";
    }

}
