<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="An Tâm Moto Showroom - không gian trưng bày xe máy chính hãng với trải nghiệm đua xe tương tác, mạnh, hiện đại và sẵn sàng chốt lịch xem xe.">
    <title>Showroom - An Tâm Moto</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700&family=Orbitron:wght@500;700;800&family=Rajdhani:wght@500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="/client/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="/client/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="/client/lib/bootstrap/bootstrap.min.css" rel="stylesheet">
    <link href="/admin/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="/client/css/style.css?v=showroom-race-12" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.css" rel="stylesheet">

    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
</head>

<body class="showroom-arcade-page">
<div id="spinner"
     class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50 d-flex align-items-center justify-content-center">
    <div class="spinner-grow text-primary" role="status">
        <span class="visually-hidden">Đang tải...</span>
    </div>
</div>

<jsp:include page="../layout/header.jsp"/>

<main class="showroom-race-shell">
    <section class="showroom-race-game" id="showroom-lineup" data-showroom-state="select">
        <canvas class="showroom-race-canvas" id="showroomRaceCanvas" aria-hidden="true"></canvas>
        <div class="showroom-bike-3d-stage" id="showroomBike3dStage" aria-hidden="true"></div>
        <div class="showroom-speed-lines" aria-hidden="true"></div>
        <div class="showroom-road-haze" aria-hidden="true"></div>
        <div class="showroom-player-bike" aria-hidden="true">
            <img id="showroomPlayerBike" src="/images/products/honda-vision-2026.png" alt="">
            <span class="showroom-boost showroom-boost-left"></span>
            <span class="showroom-boost showroom-boost-right"></span>
        </div>
        <div class="showroom-mini-map" aria-hidden="true">
            <span></span>
            <i></i>
        </div>
        <div class="showroom-speedometer" aria-hidden="true">
            <strong id="showroomSpeedValue">097</strong>
            <span>KM/H</span>
        </div>

        <div class="showroom-game-layer">
            <div class="showroom-game-hud">
                <div>
                    <span id="showroomRaceMode">1/10 - AT Racing Showroom</span>
                    <strong id="showroomRaceTitle">Chọn xe trong cuộc đua</strong>
                    <small class="showroom-drive-help" id="showroomDriveHelp">Chọn một mẫu xe thật, xem chỉ số lái, sau đó vào briefing để bắt đầu.</small>
                </div>
                <div class="showroom-race-telemetry" aria-live="polite">
                    <span>Tốc độ <strong id="showroomSpeedHudValue">097</strong></span>
                    <span>Quãng đường <strong id="showroomDistanceValue">0000m</strong></span>
                    <span>Điểm <strong id="showroomScoreValue">0000</strong></span>
                    <span>Xe <strong id="showroomIntegrityValue">100%</strong></span>
                    <span>Vị trí <strong id="showroomPositionValue">P1</strong></span>
                    <span class="showroom-boost-readout">Boost <i><b id="showroomBoostMeter"></b></i></span>
                </div>
                <div class="showroom-hud-actions">
                        <button class="btn btn-primary" type="button" id="showroomOpenGarage">Garage</button>
                        <button class="btn btn-outline-light" type="button" id="showroomNextRacer">Đổi xe</button>
                        <a class="btn btn-outline-light" href="#showroom-ar">Xem AR/360</a>
                        <button class="btn btn-primary btn-lg" type="button" id="showroomStartRaceHud">Bắt đầu đua</button>
                </div>
            </div>

            <div class="showroom-flow-steps" aria-label="Luồng trải nghiệm">
                <span data-flow-step="select" class="is-active">1. Chọn xe</span>
                <span data-flow-step="briefing">2. Chuẩn bị</span>
                <span data-flow-step="race">3. Đang đua</span>
                <span data-flow-step="result">4. Kết quả</span>
            </div>

            <div class="showroom-game-layout">
                <div class="showroom-track-zone">
                    <div class="showroom-track-topline">
                        <span>Garage</span>
                        <strong>${showroomFeaturedCount} xe thật sẵn sàng</strong>
                    </div>

                    <div class="showroom-race-track" id="showroomRaceTrack" role="group" aria-label="Chọn xe trên đường đua">
                        <div class="showroom-race-countdown" id="showroomRaceCountdown" aria-live="polite">Ready</div>
                        <c:choose>
                            <c:when test="${not empty showcaseProducts}">
                                <c:forEach var="product" items="${showcaseProducts}" varStatus="status">
                                    <c:set var="salePrice" value="${product.price}"/>
                                    <c:if test="${product.finalPrice > 0}">
                                        <c:set var="salePrice" value="${product.finalPrice}"/>
                                    </c:if>
                                    <fmt:formatNumber var="salePriceText" type="number" value="${salePrice}"/>
                                    <c:set var="productCategory" value="An Tâm Moto"/>
                                    <c:if test="${not empty product.category}">
                                        <c:set var="productCategory" value="${product.category.name}"/>
                                    </c:if>
                                    <c:set var="productImage" value="/images/products/honda-vision-2026.png"/>
                                    <c:if test="${not empty product.images}">
                                        <c:set var="productImage" value="/images/products/${product.images[0].url}"/>
                                    </c:if>

                                    <button type="button"
                                            class="showroom-racer-slot<c:if test='${status.first}'> is-active</c:if>"
                                            data-index="${status.index}"
                                            data-id="${product.productId}"
                                            data-name="<c:out value='${product.name}'/>"
                                            data-category="<c:out value='${productCategory}'/>"
                                            data-price="${salePriceText} đ"
                                            data-image="${productImage}"
                                            data-url="/product/${product.productId}"
                                            data-quantity="${product.quantity}">
                                        <span class="showroom-racer-lane">L<c:if test="${status.count < 10}">0</c:if>${status.count}</span>
                                        <span class="showroom-racer-image">
                                            <img src="${productImage}" alt="${product.name}" loading="lazy">
                                        </span>
                                        <span class="showroom-racer-copy">
                                            <strong>${product.name}</strong>
                                            <small>${productCategory}</small>
                                        </span>
                                        <span class="showroom-racer-price">${salePriceText} đ</span>
                                        <span class="showroom-racer-meter" aria-hidden="true"><i></i></span>
                                    </button>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="showroom-race-empty">
                                    <strong>Chưa có xe trong grid</strong>
                                    <a class="btn btn-primary" href="/products">Xem xe đang bán</a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="showroom-touch-controls" aria-label="Điều khiển đua xe">
                    <button type="button" data-race-control="left">LEFT</button>
                    <button type="button" data-race-control="boost">BOOST</button>
                    <button type="button" data-race-control="right">RIGHT</button>
                </div>

                <aside class="showroom-driver-panel" aria-live="polite">
                    <span id="showroomSelectedCategory">Pole position</span>
                    <h1 id="showroomSelectedName">Chọn xe trong grid</h1>
                    <p id="showroomSelectedNote">Click hoặc chạm vào lane để đưa xe vào AR pit.</p>
                    <div class="showroom-driver-price" id="showroomSelectedPrice">Đang chờ xe</div>
                    <div class="showroom-vehicle-role">
                        <span id="showroomVehicleRole">Balanced rider</span>
                        <small id="showroomVehicleRoleNote">Dễ làm quen, phù hợp lượt chơi đầu.</small>
                    </div>
                    <div class="showroom-stat-board" aria-label="Chỉ số gameplay của xe">
                        <div class="showroom-stat-row">
                            <span>Tốc độ</span>
                            <i><b id="showroomStatSpeed"></b></i>
                            <strong id="showroomStatSpeedValue">70</strong>
                        </div>
                        <div class="showroom-stat-row">
                            <span>Tăng tốc</span>
                            <i><b id="showroomStatAccel"></b></i>
                            <strong id="showroomStatAccelValue">70</strong>
                        </div>
                        <div class="showroom-stat-row">
                            <span>Độ bám</span>
                            <i><b id="showroomStatGrip"></b></i>
                            <strong id="showroomStatGripValue">70</strong>
                        </div>
                        <div class="showroom-stat-row">
                            <span>Ổn định</span>
                            <i><b id="showroomStatStability"></b></i>
                            <strong id="showroomStatStabilityValue">70</strong>
                        </div>
                        <div class="showroom-stat-row">
                            <span>Boost</span>
                            <i><b id="showroomStatBoost"></b></i>
                            <strong id="showroomStatBoostValue">70</strong>
                        </div>
                    </div>
                    <div class="showroom-driver-actions">
                        <button class="btn btn-primary" type="button" id="showroomPrepareRace">Chọn xe</button>
                        <a class="btn btn-outline-light" id="showroomSelectedLink" href="/products">Xem chi tiết</a>
                    </div>
                </aside>
            </div>

            <section class="showroom-prep-panel" id="showroomPrepPanel" aria-live="polite">
                <div>
                    <span>Race briefing</span>
                    <h2 id="showroomPrepTitle">Sẵn sàng vào đường Neon Ring</h2>
                    <p id="showroomPrepCopy">Mục tiêu: chạy hết 2.800m, né xe phía trước, nhặt boost vàng và giữ độ bền trên 0%.</p>
                </div>
                <div class="showroom-brief-grid">
                    <article>
                        <span>Map</span>
                        <strong>Neon Ring</strong>
                        <small>Đường thẳng nhiều làn, tốc độ tăng dần.</small>
                    </article>
                    <article>
                        <span>Win</span>
                        <strong>Finish 2.800m</strong>
                        <small>Cộng bonus theo độ bền còn lại.</small>
                    </article>
                    <article>
                        <span>Lose</span>
                        <strong>Xe 0%</strong>
                        <small>Va chạm 4 lần sẽ kết thúc lượt.</small>
                    </article>
                </div>
                <div class="showroom-control-card">
                    <span>Điều khiển</span>
                    <strong>A/D hoặc ←/→ đổi làn · W/↑ tăng tốc · S/↓ phanh · Space boost</strong>
                </div>
                <div class="showroom-difficulty" aria-label="Chọn độ khó">
                    <button type="button" class="is-active" data-difficulty="rookie">Rookie</button>
                    <button type="button" data-difficulty="sport">Sport</button>
                    <button type="button" data-difficulty="pro">Pro</button>
                </div>
                <div class="showroom-prep-actions">
                    <button class="btn btn-primary" type="button" id="showroomStartRace">Bắt đầu đua</button>
                    <button class="btn btn-outline-light" type="button" id="showroomBackToGarage">Đổi xe</button>
                </div>
            </section>

            <section class="showroom-result-panel" id="showroomResultPanel" aria-live="polite">
                <span id="showroomResultKicker">Race result</span>
                <h2 id="showroomResultTitle">Hoàn thành lượt đua</h2>
                <p id="showroomResultCopy">Bạn đã hoàn thành đường Neon Ring.</p>
                <div class="showroom-result-grid">
                    <article>
                        <span>Hạng</span>
                        <strong id="showroomResultRank">A</strong>
                    </article>
                    <article>
                        <span>Điểm</span>
                        <strong id="showroomResultScore">0000</strong>
                    </article>
                    <article>
                        <span>Quãng đường</span>
                        <strong id="showroomResultDistance">0000m</strong>
                    </article>
                    <article>
                        <span>Xe dùng</span>
                        <strong id="showroomResultVehicle">Yamaha PG-1</strong>
                    </article>
                </div>
                <div class="showroom-result-recommendation" id="showroomResultRecommendation">
                    Phong cách lái của bạn hợp với mẫu xe cân bằng, dễ kiểm soát trong đô thị.
                </div>
                <div class="showroom-result-suggestion" id="showroomResultSuggestion" style="display: none;">
                    <span>Gợi ý tiếp theo</span>
                    <div class="showroom-suggestion-card">
                        <span id="showroomSuggestedVehicle">Chọn xe</span>
                        <a class="btn btn-secondary btn-sm" id="showroomSuggestedLink" href="/products">Xem xe này</a>
                    </div>
                </div>
                <div class="showroom-result-comparison" id="showroomResultComparison" style="display: none;">
                    <span>So sánh xe</span>
                    <div class="showroom-comparison-grid">
                        <div class="showroom-comparison-stat">
                            <span>Tốc độ</span>
                            <div class="showroom-comparison-bars">
                                <div class="showroom-bar-used"><b id="showroomCompareSpeedUsed">70</b></div>
                                <div class="showroom-bar-suggested"><b id="showroomCompareSpeedSuggested">70</b></div>
                            </div>
                        </div>
                        <div class="showroom-comparison-stat">
                            <span>Tăng tốc</span>
                            <div class="showroom-comparison-bars">
                                <div class="showroom-bar-used"><b id="showroomCompareAccelUsed">70</b></div>
                                <div class="showroom-bar-suggested"><b id="showroomCompareAccelSuggested">70</b></div>
                            </div>
                        </div>
                        <div class="showroom-comparison-stat">
                            <span>Độ bám</span>
                            <div class="showroom-comparison-bars">
                                <div class="showroom-bar-used"><b id="showroomCompareGripUsed">70</b></div>
                                <div class="showroom-bar-suggested"><b id="showroomCompareGripSuggested">70</b></div>
                            </div>
                        </div>
                        <div class="showroom-comparison-stat">
                            <span>Ổn định</span>
                            <div class="showroom-comparison-bars">
                                <div class="showroom-bar-used"><b id="showroomCompareStabilityUsed">70</b></div>
                                <div class="showroom-bar-suggested"><b id="showroomCompareStabilitySuggested">70</b></div>
                            </div>
                        </div>
                    </div>
                    <a class="btn btn-secondary btn-sm" id="showroomCompareLink" href="#">So sánh chi tiết</a>
                </div>
                <div class="showroom-result-leaderboard" id="showroomResultLeaderboard">
                    <span>Top 5 điểm hôm nay</span>
                    <table>
                        <tbody id="showroomLeaderboardBody">
                            <tr><td>-</td><td>Chưa có dữ liệu</td><td>-</td></tr>
                        </tbody>
                    </table>
                </div>
                <div class="showroom-result-actions">
                    <button class="btn btn-primary" type="button" id="showroomReplayRace">Chơi lại</button>
                    <button class="btn btn-outline-light" type="button" id="showroomChangeVehicle">Đổi xe</button>
                    <a class="btn btn-outline-light" id="showroomResultDetailLink" href="/products">Xem chi tiết xe</a>
                    <a class="btn btn-secondary btn-lg" href="#showroom-command">Đặt lịch lái thử</a>
                </div>
            </section>
        </div>
    </section>

    <section class="showroom-ar-pit" id="showroom-ar">
        <div class="showroom-ar-copy">
            <span>AR pit</span>
            <h2>Quét xe đang chọn ở chế độ AR</h2>
            <p>Đổi lane ở đường đua, AR pit sẽ cập nhật đúng mẫu xe để xem trước góc dáng và đặt lịch.</p>
        </div>

        <div class="showroom-ar-stage">
            <div class="showroom-ar-scope" aria-hidden="true">
                <img id="showroomArImage" src="/images/products/honda-vision-2026.png" alt="">
                <div class="showroom-ar-reticle"></div>
                <div class="showroom-ar-sweep"></div>
            </div>
            <div class="showroom-ar-info">
                <span id="showroomArCategory">AR selected</span>
                <strong id="showroomArName">Chọn xe để bật AR</strong>
                <small id="showroomArPrice">Giá sẽ cập nhật theo xe</small>
                <a class="btn btn-primary" id="showroomArLink" href="/products">Xem chi tiết xe</a>
            </div>
        </div>
    </section>

    <section class="showroom-pit-cta" id="showroom-command">
        <div>
            <span>Pit crew</span>
            <strong>Giữ xe, giữ màu, đặt lịch xem ngay</strong>
        </div>
        <div class="showroom-pit-actions">
            <a class="btn btn-primary" href="tel:0900000000">Gọi ngay</a>
            <a class="btn btn-outline-light" href="/products">Xem thêm xe</a>
        </div>
    </section>
</main>

<jsp:include page="../layout/chatbotWidget.jsp"/>
<jsp:include page="../layout/footer.jsp"/>

<a href="#" class="btn btn-primary back-to-top" aria-label="Lên đầu trang"><i class="bi bi-arrow-up"></i></a>

<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="/client/lib/easing/easing.min.js"></script>
<script src="/client/lib/waypoints/waypoints.min.js"></script>
<script src="/client/lib/owlcarousel/owl.carousel.min.js"></script>
<script src="/client/lib/lightbox/js/lightbox.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-toast-plugin/1.3.2/jquery.toast.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/three@0.160.0/build/three.min.js"></script>
<script src="/client/js/showroom-race.js?v=playable-12"></script>
<script src="/client/js/main.js"></script>
</body>
</html>
