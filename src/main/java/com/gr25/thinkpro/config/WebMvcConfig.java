package com.gr25.thinkpro.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.*;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;

import java.util.Arrays;
import java.nio.file.Path;
import java.nio.file.Paths;

@Configuration
@EnableWebMvc
public class WebMvcConfig implements WebMvcConfigurer {
    private final String uploadImageRoot;
    private final String[] allowedCorsOrigins;

    public WebMvcConfig(@Value("${app.upload.image-root:./uploads/images}") String uploadImageRoot,
                        @Value("${app.cors.allowed-origins:}") String allowedCorsOrigins) {
        this.uploadImageRoot = uploadImageRoot;
        this.allowedCorsOrigins = Arrays.stream(allowedCorsOrigins.split(","))
                .map(String::trim)
                .filter(origin -> !origin.isBlank())
                .toArray(String[]::new);
    }

    @Bean
    public ViewResolver viewResolver() {
        final InternalResourceViewResolver bean = new InternalResourceViewResolver();
        bean.setViewClass(JstlView.class);
        bean.setPrefix("/WEB-INF/view/");
        bean.setSuffix(".jsp");
        return bean;
    }

    @Override
    public void configureViewResolvers(ViewResolverRegistry registry) {
        registry.viewResolver(viewResolver());
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/css/**").addResourceLocations("/resources/css/");
        registry.addResourceHandler("/js/**").addResourceLocations("/resources/js/");
        Path uploadRoot = Paths.get(uploadImageRoot).toAbsolutePath().normalize();
        registry.addResourceHandler("/images/**")
                .addResourceLocations(uploadRoot.toUri().toString(), "/resources/images/");
        registry.addResourceHandler("/client/**").addResourceLocations("/resources/client/");
        registry.addResourceHandler("/admin/**").addResourceLocations("/resources/admin/");

    }

    @Override
    public void addCorsMappings(CorsRegistry registry) {
        if (allowedCorsOrigins.length == 0) {
            return;
        }
        registry.addMapping("/api/**")
                .allowedOrigins(allowedCorsOrigins)
                .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS")
                .allowedHeaders("Content-Type", "X-CSRF-TOKEN", "X-Requested-With")
                .allowCredentials(true);
    }
}
