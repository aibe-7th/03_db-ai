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
public class Step3ChatClientController {

    private final ChatService chatService;

    @GetMapping("/step3")
    public String form() {
        return "step3";
    }

    @PostMapping("/step3")
    public String ask(@RequestParam String message, Model model) {
        String answer = chatService.ask(message);
        model.addAttribute("answer", answer);
        return "step3";
    }

}
