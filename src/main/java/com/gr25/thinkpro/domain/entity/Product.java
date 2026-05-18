package com.gr25.thinkpro.domain.entity;

import com.gr25.thinkpro.domain.entity.common.DateAuditing;
import jakarta.persistence.*;
import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.io.Serializable;
import java.util.List;

@Entity
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
@Table(name = "products")
public class Product extends DateAuditing implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "product_id")
    private long productId;

    @Column(name = "sku")
    private String sku;

    @NotBlank(message = "Tên sản phẩm không được để trống")
    private String name;

    @Min(value = 0, message = "Số lượng không được âm")
    private long quantity;

    @NotBlank(message = "Mô tả không được để trống")
    private String description;

    @Min(value = 1, message = "Giá phải lớn hơn 0")
    private long price;

    @DecimalMin(value = "0.0", message = "Giảm giá phải lớn hơn hoặc bằng 0")
    @DecimalMax(value = "100.0", message = "Giảm giá không được vượt quá 100%")
    private double discount;

    private long finalPrice;

    @Column(name = "unit_name")
    private String unitName = "item";

    private boolean isDeleted = false;

    @Column(name = "is_track_inventory")
    private boolean trackInventory = true;

    @OneToMany(mappedBy = "product")
    List<CartDetail> cartDetails;

    @OneToMany(mappedBy = "product")
    List<BillDetail> billDetails;

    @OneToMany(mappedBy = "product",cascade = CascadeType.ALL)
    List<Image> images;

    @ManyToOne
    @JoinColumn(name = "category_id",nullable = true)
    private Category category;

    @OneToMany(mappedBy = "product")
    List<FeedBack> feedBacks;




}
