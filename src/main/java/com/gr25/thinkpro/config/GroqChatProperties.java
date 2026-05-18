package com.gr25.thinkpro.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@ConfigurationProperties(prefix = "chatbot.groq")
public class GroqChatProperties {
    private boolean enabled = true;
    private String apiKey = "";
    private String baseUrl = "https://api.groq.com/openai/v1";
    private String model = "openai/gpt-oss-120b";
    private double temperature = 0.3;
    private int timeoutSeconds = 20;
    private int maxProductsInPrompt = 8;
}
