package com.example.springai.dto;

import lombok.Builder;

@Builder
public record MovieRecommendation(String title, int year, String genre, String reason) {
}
