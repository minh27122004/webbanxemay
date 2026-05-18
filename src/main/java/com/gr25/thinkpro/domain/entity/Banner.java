package com.gr25.thinkpro.domain.entity;

import com.gr25.thinkpro.domain.entity.common.DateAuditing;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "banners")
public class Banner extends DateAuditing implements Serializable {
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "banner_id")
    private Long bannerId;

    @Column(nullable = false)
    private String title;

    @Column(name = "position_code", nullable = false, length = 100)
    private String positionCode = "HOME_HERO";

    @Column(name = "image_url", nullable = false, length = 500)
    private String imageUrl;

    @Column(name = "mobile_image_url", length = 500)
    private String mobileImageUrl;

    @Column(name = "target_url", length = 500)
    private String targetUrl;

    @Column(name = "button_text", length = 100)
    private String buttonText;

    @Column(name = "sort_order", nullable = false)
    private int sortOrder = 0;

    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    @Column(name = "start_at")
    private LocalDateTime startAt;

    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    @Column(name = "end_at")
    private LocalDateTime endAt;

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    @Column(name = "page_position", length = 50)
    private String pagePosition = "MIDDLE"; // TOP, MIDDLE, BOTTOM

    @ManyToOne
    @JoinColumn(name = "content_page_id")
    private ContentPage contentPage;

    @ManyToOne
    @JoinColumn(name = "created_by")
    private Customer createdBy;

    @ManyToOne
    @JoinColumn(name = "updated_by")
    private Customer updatedBy;
}
