package com.gr25.thinkpro;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.core.env.Environment;
import org.springframework.scheduling.annotation.EnableAsync;

import com.gr25.thinkpro.config.GroqChatProperties;
import com.gr25.thinkpro.config.MomoPaymentProperties;

@SpringBootApplication
@Slf4j
@EnableAsync
@EnableConfigurationProperties({GroqChatProperties.class, MomoPaymentProperties.class})
public class ThinkproApplication {

	public static void main(String[] args) {
		Environment env = SpringApplication.run(ThinkproApplication.class, args).getEnvironment();
		String appName = env.getProperty("spring.application.name");
		if (appName != null) {
			appName = appName.toUpperCase();
		}
		String port = env.getProperty("server.port");
		log.info("-------------------------START " + appName
				+ " Application------------------------------");
		log.info("   Application         : " + appName);
		log.info("   Client UI           : http://localhost:" + port);
		log.info("-------------------------START SUCCESS " + appName
				+ " Application------------------------------");
	}

}
