package com.example.springai.controller;

import com.example.springai.service.ChatService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
public class Step4OptionsController {

    private final ChatService chatService;

    @GetMapping("/step4")
    public String form() {
        return "step4";
    }

    @PostMapping("/step4")
    public String ask(@RequestParam String message,
                       @RequestParam(defaultValue = "0.7") Double temperature,
                       @RequestParam(defaultValue = "512") Integer maxTokens,
                       Model model) {
        String answer = chatService.ask(message, temperature, maxTokens);
        model.addAttribute("answer", answer);
        model.addAttribute("message", message);
        model.addAttribute("temperature", temperature);
        model.addAttribute("maxTokens", maxTokens);
        return "step4";
    }

}
