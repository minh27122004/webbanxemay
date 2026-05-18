(function ($) {
    "use strict";

    function showToast(heading, text, icon) {
        if ($.toast) {
            $.toast({
                heading: heading,
                text: text,
                position: 'top-right',
                icon: icon
            });
        }
    }

    function formatCurrency(value) {
        return new Intl.NumberFormat('vi-VN', {
            style: 'decimal',
            minimumFractionDigits: 0
        }).format(Number(value) || 0);
    }

    function getCsrfHeaders() {
        const token = $("meta[name='_csrf']").attr("content");
        const header = $("meta[name='_csrf_header']").attr("content");
        return token && header ? { token: token, header: header } : null;
    }

    function isLogin() {
        return $("#navbarCollapse").find('a.a-login').length === 0;
    }

    function syncHiddenQuantity(input, value) {
        const index = input.attr('data-cart-detail-index');
        if (index === undefined) {
            return;
        }

        const hiddenInput = document.getElementById(`cartDetails${index}.quantity`);
        if (hiddenInput) {
            hiddenInput.value = value;
        }
    }

    function updateLineTotal(input, value) {
        const price = Number(input.attr('data-cart-detail-price'));
        const id = input.attr('data-cart-detail-id');
        if (!price || !id) {
            return;
        }

        $(`[data-cart-detail-id='${id}'].cart-line-total`).text(formatCurrency(price * value) + ' đ');
    }

    function recalculateCartTotals() {
        const subtotalElement = $('[data-cart-total-price]');
        if (!subtotalElement.length) {
            return;
        }

        let subtotal = 0;
        $('.cart-quantity-input').each(function () {
            const input = $(this);
            const price = Number(input.attr('data-cart-detail-price')) || 0;
            const quantity = parseInt(input.val(), 10) || 0;
            subtotal += price * quantity;
        });

        if (!subtotal) {
            subtotal = Number(subtotalElement.first().attr('data-cart-total-price')) || 0;
        }

        subtotalElement.text(formatCurrency(subtotal) + ' đ');
        subtotalElement.attr('data-cart-total-price', subtotal);

        const grandTotalElement = $('[data-cart-total-price-free]');
        if (grandTotalElement.length) {
            const grandTotal = subtotal + 30000;
            grandTotalElement.text(formatCurrency(grandTotal) + ' đ');
            grandTotalElement.attr('data-cart-total-price-free', grandTotal);
        }
    }

    function clampQuantity(input) {
        const min = parseInt(input.attr('min'), 10) || 1;
        const maxAttr = input.attr('max');
        const max = maxAttr ? parseInt(maxAttr, 10) : null;
        let value = parseInt(input.val(), 10);

        if (!value || value < min) {
            value = min;
        }

        if (max !== null && value > max) {
            value = max;
            showToast('Giỏ hàng', 'Số lượng vượt quá tồn kho hiện có.', 'error');
        }

        input.val(value);
        syncHiddenQuantity(input, value);
        updateLineTotal(input, value);
        recalculateCartTotals();
    }

    function addProductToCart(productId, quantity, button) {
        if (!isLogin()) {
            showToast('Cần đăng nhập', 'Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.', 'error');
            return;
        }

        const csrf = getCsrfHeaders();
        const originalText = button.html();
        button.prop('disabled', true).text('Đang thêm...');

        $.ajax({
            url: `${window.location.origin}/api/add-product-to-cart`,
            beforeSend: function (xhr) {
                if (csrf) {
                    xhr.setRequestHeader(csrf.header, csrf.token);
                }
            },
            type: "POST",
            data: JSON.stringify({ quantity: quantity, productId: productId }),
            contentType: "application/json",
            success: function (response) {
                $("#sumCart").text(+response);
                showToast('Giỏ hàng', 'Đã thêm sản phẩm vào giỏ hàng.', 'success');
            },
            error: function (response) {
                const message = response.responseText === "ERROR_CART"
                    ? 'Số lượng sản phẩm không đủ. Vui lòng chọn lại số lượng.'
                    : 'Chưa thể thêm sản phẩm. Vui lòng thử lại.';
                showToast('Giỏ hàng', message, 'error');
            },
            complete: function () {
                button.prop('disabled', false).html(originalText);
            }
        });
    }

    setTimeout(function () {
        $('#spinner').removeClass('show');
    }, 1);

    $(window).on('scroll', function () {
        $('.fixed-top').toggleClass('shadow', $(this).scrollTop() > 55);
        if ($(this).scrollTop() > 300) {
            $('.back-to-top').fadeIn('slow');
        } else {
            $('.back-to-top').fadeOut('slow');
        }
    });

    $('.back-to-top').on('click', function () {
        $('html, body').animate({ scrollTop: 0 }, 700);
        return false;
    });

    $(".tb-cn").fadeIn().delay(3000).fadeOut("slow");

    $(document).ready(function () {
        const currentUrl = window.location.pathname;
        $("#navbarCollapse").find('a.nav-link').each(function () {
            const link = $(this);
            link.toggleClass('active', link.attr('href') === currentUrl);
        });

        const homeFilterButtons = Array.from(document.querySelectorAll('[data-home-filter]'));
        const homeFilterItems = Array.from(document.querySelectorAll('[data-product-filter-item]'));
        if (homeFilterButtons.length && homeFilterItems.length) {
            const emptyState = document.querySelector('[data-product-filter-empty]');

            const applyHomeFilter = function (filterValue) {
                let visibleCount = 0;
                homeFilterButtons.forEach(function (button) {
                    button.classList.toggle('is-active', button.dataset.homeFilter === filterValue);
                });

                homeFilterItems.forEach(function (item) {
                    const matches = filterValue === 'all' || item.dataset.productFilter === filterValue;
                    item.hidden = !matches;
                    if (matches) {
                        visibleCount += 1;
                    }
                });

                if (emptyState) {
                    emptyState.hidden = visibleCount > 0;
                }
            };

            homeFilterButtons.forEach(function (button) {
                button.addEventListener('click', function () {
                    applyHomeFilter(button.dataset.homeFilter || 'all');
                });
            });

            document.querySelectorAll('[data-home-filter-link]').forEach(function (link) {
                link.addEventListener('click', function () {
                    const filterValue = link.getAttribute('data-home-filter-link');
                    if (filterValue) {
                        applyHomeFilter(filterValue);
                    }
                });
            });
        }

        if ($.fn.owlCarousel) {
            $(".testimonial-carousel").owlCarousel({
                autoplay: true,
                smartSpeed: 1200,
                dots: true,
                loop: true,
                margin: 24,
                nav: true,
                navText: [
                    '<i class="bi bi-arrow-left"></i>',
                    '<i class="bi bi-arrow-right"></i>'
                ],
                responsive: {
                    0: { items: 1 },
                    992: { items: 2 }
                }
            });
        }

        if (isLogin()) {
            const csrf = getCsrfHeaders();
            $.ajax({
                url: '/api/cart/sum',
                beforeSend: function (xhr) {
                    if (csrf) {
                        xhr.setRequestHeader(csrf.header, csrf.token);
                    }
                },
                method: 'GET',
                success: function (data) {
                    $('#sumCart').text(+data);
                }
            });
        }
    });

    $('.quantity button').on('click', function () {
        const button = $(this);
        const input = button.closest('.quantity').find('input');
        const currentValue = parseInt(input.val(), 10) || 1;
        let nextValue = button.hasClass('btn-plus') ? currentValue + 1 : currentValue - 1;
        input.val(nextValue);
        clampQuantity(input);
    });

    $('.quantity input').on('input', function () {
        clampQuantity($(this));
    });

    $('.btnAddToCartDefault').on('click', function (event) {
        event.preventDefault();
        const button = $(this);
        addProductToCart(button.attr('data-product-id'), 1, button);
    });

    $('.btnAddToCartDetail').on('click', function (event) {
        event.preventDefault();
        const button = $(this);
        const quantity = parseInt($("#quantityProduct").val(), 10) || 1;
        addProductToCart(button.attr('data-product-id'), quantity, button);
    });

})(jQuery);
