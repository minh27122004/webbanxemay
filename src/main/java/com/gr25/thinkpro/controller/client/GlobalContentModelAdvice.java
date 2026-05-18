package com.gr25.thinkpro.controller.client;

import com.gr25.thinkpro.service.ContentManagementService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice
@RequiredArgsConstructor
public class GlobalContentModelAdvice {
    private final ContentManagementService contentManagementService;

    @ModelAttribute("publishedContentPages")
    public Object publishedContentPages() {
        return contentManagementService.getPublishedPages();
    }
}
