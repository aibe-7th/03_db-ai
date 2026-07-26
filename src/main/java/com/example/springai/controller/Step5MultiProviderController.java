package com.example.springai.controller;

import com.example.springai.service.MultiProviderChatService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
public class Step5MultiProviderController {

    private final MultiProviderChatService multiProviderChatService;

    @GetMapping("/step5")
    public String form() {
        return "step5";
    }

    @PostMapping("/step5")
    public String ask(@RequestParam String message, Model model) {
        String groqAnswer = multiProviderChatService.askGroq(message);
        String geminiAnswer = multiProviderChatService.askGemini(message);
        model.addAttribute("groqAnswer", groqAnswer);
        model.addAttribute("geminiAnswer", geminiAnswer);
        model.addAttribute("message", message);
        return "step5";
    }

}
