(function () {
    "use strict";

    var slots = Array.prototype.slice.call(document.querySelectorAll(".showroom-racer-slot"));
    var canvas = document.getElementById("showroomRaceCanvas");
    var ctx = canvas ? canvas.getContext("2d") : null;
    var bike3dStage = document.getElementById("showroomBike3dStage");
    var playerBike = document.getElementById("showroomPlayerBike");
    var playerShell = document.querySelector(".showroom-player-bike");
    var raceTrack = document.getElementById("showroomRaceTrack");
    var raceCountdown = document.getElementById("showroomRaceCountdown");
    var startButton = document.getElementById("showroomStartRace");
    var startHudButton = document.getElementById("showroomStartRaceHud");
    var nextButton = document.getElementById("showroomNextRacer");
    var raceMode = document.getElementById("showroomRaceMode");
    var raceTitle = document.getElementById("showroomRaceTitle");
    var driveHelp = document.getElementById("showroomDriveHelp");
    var speedValue = document.getElementById("showroomSpeedValue");
    var distanceValue = document.getElementById("showroomDistanceValue");
    var scoreValue = document.getElementById("showroomScoreValue");
    var integrityValue = document.getElementById("showroomIntegrityValue");
    var selectedName = document.getElementById("showroomSelectedName");
    var selectedCategory = document.getElementById("showroomSelectedCategory");
    var selectedPrice = document.getElementById("showroomSelectedPrice");
    var selectedNote = document.getElementById("showroomSelectedNote");
    var selectedLink = document.getElementById("showroomSelectedLink");
    var arImage = document.getElementById("showroomArImage");
    var arName = document.getElementById("showroomArName");
    var arCategory = document.getElementById("showroomArCategory");
    var arPrice = document.getElementById("showroomArPrice");
    var arLink = document.getElementById("showroomArLink");
    var showroomGame = document.getElementById("showroom-lineup");
    var openGarageButton = document.getElementById("showroomOpenGarage");
    var prepareButton = document.getElementById("showroomPrepareRace");
    var backToGarageButton = document.getElementById("showroomBackToGarage");
    var replayButton = document.getElementById("showroomReplayRace");
    var changeVehicleButton = document.getElementById("showroomChangeVehicle");
    var speedHudValue = document.getElementById("showroomSpeedHudValue");
    var positionValue = document.getElementById("showroomPositionValue");
    var boostMeter = document.getElementById("showroomBoostMeter");
    var flowSteps = Array.prototype.slice.call(document.querySelectorAll("[data-flow-step]"));
    var difficultyButtons = Array.prototype.slice.call(document.querySelectorAll("[data-difficulty]"));
    var vehicleRole = document.getElementById("showroomVehicleRole");
    var vehicleRoleNote = document.getElementById("showroomVehicleRoleNote");
    var statSpeed = document.getElementById("showroomStatSpeed");
    var statAccel = document.getElementById("showroomStatAccel");
    var statGrip = document.getElementById("showroomStatGrip");
    var statStability = document.getElementById("showroomStatStability");
    var statBoost = document.getElementById("showroomStatBoost");
    var statSpeedValue = document.getElementById("showroomStatSpeedValue");
    var statAccelValue = document.getElementById("showroomStatAccelValue");
    var statGripValue = document.getElementById("showroomStatGripValue");
    var statStabilityValue = document.getElementById("showroomStatStabilityValue");
    var statBoostValue = document.getElementById("showroomStatBoostValue");
    var prepTitle = document.getElementById("showroomPrepTitle");
    var prepCopy = document.getElementById("showroomPrepCopy");
    var resultKicker = document.getElementById("showroomResultKicker");
    var resultTitle = document.getElementById("showroomResultTitle");
    var resultCopy = document.getElementById("showroomResultCopy");
    var resultRank = document.getElementById("showroomResultRank");
    var resultScore = document.getElementById("showroomResultScore");
    var resultDistance = document.getElementById("showroomResultDistance");
    var resultVehicle = document.getElementById("showroomResultVehicle");
    var resultRecommendation = document.getElementById("showroomResultRecommendation");
    var resultDetailLink = document.getElementById("showroomResultDetailLink");
    var resultSuggestion = document.getElementById("showroomResultSuggestion");
    var suggestedVehicle = document.getElementById("showroomSuggestedVehicle");
    var suggestedLink = document.getElementById("showroomSuggestedLink");
    var leaderboardBody = document.getElementById("showroomLeaderboardBody");
    var resultComparison = document.getElementById("showroomResultComparison");
    var compareSpeedUsed = document.getElementById("showroomCompareSpeedUsed");
    var compareSpeedSuggested = document.getElementById("showroomCompareSpeedSuggested");
    var compareAccelUsed = document.getElementById("showroomCompareAccelUsed");
    var compareAccelSuggested = document.getElementById("showroomCompareAccelSuggested");
    var compareGripUsed = document.getElementById("showroomCompareGripUsed");
    var compareGripSuggested = document.getElementById("showroomCompareGripSuggested");
    var compareStabilityUsed = document.getElementById("showroomCompareStabilityUsed");
    var compareStabilitySuggested = document.getElementById("showroomCompareStabilitySuggested");
    var compareLink = document.getElementById("showroomCompareLink");

    var activeIndex = 0;
    var experienceState = "select";
    var selectedProduct = null;
    var selectedStats = null;
    var difficulty = "rookie";
    var countdownTimer = 0;
    var lastFrame = window.performance ? performance.now() : Date.now();
    var lanes = [-0.72, -0.36, 0, 0.36, 0.72];
    var images = [];
    var size = { width: 1, height: 1, dpr: 1 };
    var bike3d = null;
    var controls = { left: false, right: false, accelerate: false, brake: false, boost: false };
    var game = {
        status: "idle",
        playerX: 0,
        velocityX: 0,
        speed: 96,
        distance: 0,
        score: 0,
        integrity: 100,
        boost: 100,
        roadOffset: 0,
        spawnDelay: 0,
        shake: 0,
        obstacles: [],
        finishDistance: 2800,
        lastResult: "idle"
    };
    var difficultyConfig = {
        rookie: { label: "Rookie", finishDistance: 2400, spawnScale: 1.18, damageScale: 0.78, scoreScale: 0.9 },
        sport: { label: "Sport", finishDistance: 2800, spawnScale: 1, damageScale: 1, scoreScale: 1 },
        pro: { label: "Pro", finishDistance: 3200, spawnScale: 0.76, damageScale: 1.22, scoreScale: 1.24 }
    };

    function text(el, value) {
        if (el) el.textContent = value;
    }

    function clamp(value, min, max) {
        return Math.max(min, Math.min(max, value));
    }

    function racerAccent(index) {
        var palette = ["#11c878", "#f04438", "#ffcf33", "#dfe7df", "#20c997", "#ff7a4d"];
        return palette[index % palette.length];
    }

    function updateBike3DColor() {
        if (!bike3d || !bike3d.accentMaterials) return;
        var THREE = window.THREE;
        var color = new THREE.Color(racerAccent(activeIndex));
        bike3d.accentMaterials.forEach(function (material) {
            material.color.copy(color);
            material.emissive.copy(color).multiplyScalar(0.18);
        });
    }

    function addBikeTube(THREE, group, start, end, radius, material) {
        var direction = new THREE.Vector3().subVectors(end, start);
        var mesh = new THREE.Mesh(new THREE.CylinderGeometry(radius, radius, direction.length(), 14), material);
        mesh.position.copy(start).add(end).multiplyScalar(0.5);
        mesh.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), direction.normalize());
        group.add(mesh);
        return mesh;
    }

    function initBike3D() {
        if (!bike3dStage || !window.THREE) return false;
        var THREE = window.THREE;
        try {
            var renderer = new THREE.WebGLRenderer({ alpha: true, antialias: true, preserveDrawingBuffer: true, powerPreference: "high-performance" });
            renderer.setClearColor(0x000000, 0);
            renderer.shadowMap.enabled = true;
            renderer.shadowMap.type = THREE.PCFSoftShadowMap;
            bike3dStage.innerHTML = "";
            bike3dStage.appendChild(renderer.domElement);

            var scene = new THREE.Scene();
            var camera = new THREE.PerspectiveCamera(36, 1, 0.1, 100);
            camera.position.set(0, 2.55, 6.25);
            camera.lookAt(0, 0.54, -0.18);

            var hemi = new THREE.HemisphereLight(0xdfffe9, 0x111412, 1.8);
            scene.add(hemi);
            var key = new THREE.DirectionalLight(0xffffff, 2.4);
            key.position.set(3, 5, 4);
            key.castShadow = true;
            scene.add(key);
            var rim = new THREE.PointLight(0x8fffc1, 2.2, 7);
            rim.position.set(-2.8, 1.6, 2.8);
            scene.add(rim);

            var accent = new THREE.MeshStandardMaterial({
                color: racerAccent(activeIndex),
                emissive: racerAccent(activeIndex),
                emissiveIntensity: 0.18,
                metalness: 0.45,
                roughness: 0.38
            });
            var dark = new THREE.MeshStandardMaterial({ color: 0x080a09, metalness: 0.35, roughness: 0.44 });
            var tire = new THREE.MeshStandardMaterial({ color: 0x050605, roughness: 0.78, metalness: 0.12 });
            var chrome = new THREE.MeshStandardMaterial({ color: 0xdfe7df, metalness: 0.72, roughness: 0.24 });
            var glass = new THREE.MeshStandardMaterial({ color: 0xbfffe0, emissive: 0x8fffc1, emissiveIntensity: 0.25, metalness: 0.18, roughness: 0.22 });
            var light = new THREE.MeshStandardMaterial({ color: 0xffffff, emissive: 0xffffff, emissiveIntensity: 0.75, roughness: 0.18 });
            var flame = new THREE.MeshBasicMaterial({ color: 0xffcf33, transparent: true, opacity: 0.72, depthWrite: false });
            var shadow = new THREE.MeshBasicMaterial({ color: 0x000000, transparent: true, opacity: 0.32, depthWrite: false });

            var root = new THREE.Group();
            root.position.set(0, -0.62, 0.72);
            root.scale.setScalar(0.78);
            scene.add(root);

            var shadowMesh = new THREE.Mesh(new THREE.CircleGeometry(1.45, 40), shadow);
            shadowMesh.rotation.x = -Math.PI / 2;
            shadowMesh.position.set(0, -0.02, 0.2);
            root.add(shadowMesh);

            var model = new THREE.Group();
            root.add(model);

            var rearWheel = new THREE.Mesh(new THREE.TorusGeometry(0.36, 0.075, 18, 42), tire);
            rearWheel.rotation.y = Math.PI / 2;
            rearWheel.position.set(0, 0.33, 1.02);
            rearWheel.castShadow = true;
            model.add(rearWheel);

            var frontWheel = rearWheel.clone();
            frontWheel.position.z = -1.12;
            model.add(frontWheel);

            var rearRim = new THREE.Mesh(new THREE.TorusGeometry(0.21, 0.025, 12, 30), chrome);
            rearRim.rotation.y = Math.PI / 2;
            rearRim.position.copy(rearWheel.position);
            model.add(rearRim);
            var frontRim = rearRim.clone();
            frontRim.position.copy(frontWheel.position);
            model.add(frontRim);

            addBikeTube(THREE, model, new THREE.Vector3(0, 0.42, 0.98), new THREE.Vector3(0, 0.72, -0.30), 0.035, chrome);
            addBikeTube(THREE, model, new THREE.Vector3(-0.18, 0.46, 0.92), new THREE.Vector3(-0.30, 0.82, -0.78), 0.028, chrome);
            addBikeTube(THREE, model, new THREE.Vector3(0.18, 0.46, 0.92), new THREE.Vector3(0.30, 0.82, -0.78), 0.028, chrome);
            addBikeTube(THREE, model, new THREE.Vector3(0, 0.46, -0.98), new THREE.Vector3(0, 0.92, -1.28), 0.032, chrome);

            var body = new THREE.Mesh(new THREE.BoxGeometry(0.42, 0.22, 0.68), accent);
            body.position.set(0, 0.72, -0.10);
            body.rotation.x = -0.08;
            body.castShadow = true;
            model.add(body);

            var tank = new THREE.Mesh(new THREE.SphereGeometry(0.36, 32, 18), accent);
            tank.scale.set(0.82, 0.38, 1.12);
            tank.position.set(0, 0.88, -0.42);
            tank.castShadow = true;
            model.add(tank);

            var sideCoverL = new THREE.Mesh(new THREE.SphereGeometry(0.24, 24, 14), accent);
            sideCoverL.scale.set(0.55, 0.82, 1.2);
            sideCoverL.position.set(-0.30, 0.64, 0.16);
            model.add(sideCoverL);
            var sideCoverR = sideCoverL.clone();
            sideCoverR.position.x = 0.30;
            model.add(sideCoverR);

            var seat = new THREE.Mesh(new THREE.BoxGeometry(0.42, 0.13, 0.58), dark);
            seat.position.set(0, 0.94, 0.38);
            seat.rotation.x = -0.05;
            model.add(seat);

            var tail = new THREE.Mesh(new THREE.BoxGeometry(0.34, 0.14, 0.30), accent);
            tail.position.set(0, 0.86, 1.00);
            tail.rotation.x = 0.14;
            model.add(tail);

            var frontCover = new THREE.Mesh(new THREE.BoxGeometry(0.36, 0.24, 0.30), accent);
            frontCover.position.set(0, 0.86, -1.16);
            frontCover.rotation.x = -0.12;
            model.add(frontCover);

            var wind = new THREE.Mesh(new THREE.BoxGeometry(0.38, 0.18, 0.06), glass);
            wind.position.set(0, 1.04, -1.34);
            wind.rotation.x = -0.38;
            model.add(wind);

            var headlight = new THREE.Mesh(new THREE.SphereGeometry(0.12, 24, 12), light);
            headlight.scale.set(1.25, 0.55, 0.42);
            headlight.position.set(0, 0.86, -1.40);
            model.add(headlight);

            var handle = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 1.10, 16), chrome);
            handle.rotation.z = Math.PI / 2;
            handle.position.set(0, 1.10, -1.12);
            model.add(handle);
            var gripL = new THREE.Mesh(new THREE.BoxGeometry(0.24, 0.06, 0.08), dark);
            gripL.position.set(-0.66, 1.10, -1.12);
            model.add(gripL);
            var gripR = gripL.clone();
            gripR.position.x = 0.66;
            model.add(gripR);

            var rider = new THREE.Group();
            rider.position.set(0, 1.10, 0.08);
            var torso = new THREE.Mesh(new THREE.BoxGeometry(0.30, 0.34, 0.26), dark);
            torso.rotation.x = -0.35;
            torso.castShadow = true;
            rider.add(torso);
            var helmet = new THREE.Mesh(new THREE.SphereGeometry(0.18, 24, 16), chrome);
            helmet.position.set(0, 0.31, -0.20);
            helmet.castShadow = true;
            rider.add(helmet);
            model.add(rider);

            var boostGroup = new THREE.Group();
            [-0.16, 0.16].forEach(function (x) {
                var flameMesh = new THREE.Mesh(new THREE.ConeGeometry(0.10, 0.66, 18, 1, true), flame);
                flameMesh.rotation.x = Math.PI;
                flameMesh.position.set(x, 0.28, 1.45);
                boostGroup.add(flameMesh);
            });
            boostGroup.visible = false;
            model.add(boostGroup);

            bike3d = {
                scene: scene,
                camera: camera,
                renderer: renderer,
                root: root,
                model: model,
                wheels: [frontWheel, rearWheel, frontRim, rearRim],
                boostGroup: boostGroup,
                accentMaterials: [accent],
                time: 0
            };
            resizeBike3D();
            updateBike3DColor();
            return true;
        } catch (error) {
            bike3d = null;
            return false;
        }
    }

    function resizeBike3D() {
        if (!bike3d || !bike3dStage) return;
        var rect = bike3dStage.getBoundingClientRect();
        var width = Math.max(rect.width, 1);
        var height = Math.max(rect.height, 1);
        bike3d.renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2));
        bike3d.renderer.setSize(width, height, false);
        bike3d.camera.aspect = width / height;
        bike3d.camera.updateProjectionMatrix();
    }

    function bike3DCenterOffset() {
        if (size.width < 700) return -0.36;
        if (size.width < 1024) return -0.08;
        return 0;
    }

    function renderBike3D(dt) {
        if (!bike3d) return false;
        bike3d.time += dt;
        var boostOn = game.status === "playing" && controls.boost && game.boost > 0;
        var laneScale = size.width < 700 ? 1.84 : 2.25;
        var targetX = game.playerX * laneScale + bike3DCenterOffset();
        var speedPulse = game.status === "playing" ? Math.sin(bike3d.time * 18) * 0.018 : Math.sin(bike3d.time * 3) * 0.012;
        bike3d.root.position.x += (targetX - bike3d.root.position.x) * Math.min(1, dt * 12);
        bike3d.root.position.y = -0.62 + speedPulse;
        var steeringLean = controls.left || controls.right ? game.velocityX : 0;
        bike3d.model.rotation.z = clamp(steeringLean * -0.11, -0.16, 0.16);
        bike3d.model.rotation.y = clamp(steeringLean * 0.14, -0.14, 0.14);
        bike3d.model.rotation.x = 0;
        bike3d.wheels.forEach(function (wheel) {
            wheel.rotation.x -= dt * Math.max(2, game.speed / 11);
        });
        bike3d.boostGroup.visible = game.status === "playing" && (boostOn || game.speed > 135);
        bike3d.boostGroup.scale.setScalar(boostOn ? 1.35 + Math.sin(bike3d.time * 34) * 0.18 : 0.86);
        bike3d.renderer.render(bike3d.scene, bike3d.camera);
        return true;
    }

    function setState(nextState) {
        experienceState = nextState;
        if (showroomGame) {
            showroomGame.setAttribute("data-showroom-state", nextState);
        }
        flowSteps.forEach(function (step) {
            var value = step.getAttribute("data-flow-step");
            step.classList.toggle("is-active", value === nextState);
            step.classList.toggle("is-complete", ["select", "briefing", "race", "result"].indexOf(value) < ["select", "briefing", "race", "result"].indexOf(nextState));
        });

        if (nextState === "select") {
            text(raceMode, "Garage");
            text(raceTitle, "Chọn xe trong cuộc đua");
            text(driveHelp, "Chọn một mẫu xe thật, xem chỉ số lái, sau đó vào briefing để bắt đầu.");
        } else if (nextState === "briefing") {
            text(raceMode, "Race briefing");
            text(raceTitle, "Chuẩn bị xuất phát");
            text(driveHelp, "Nắm mục tiêu, độ khó và điều khiển trước khi vào đường Neon Ring.");
        } else if (nextState === "race") {
            text(raceMode, "Race live");
            text(raceTitle, "Đang lái xe");
            text(driveHelp, "A/D hoặc ←/→ đổi làn. W/↑ tăng tốc, S/↓ phanh, Space boost.");
        } else if (nextState === "result") {
            text(raceMode, "Race result");
            text(raceTitle, "Kết quả lượt đua");
            text(driveHelp, "Chơi lại, đổi xe hoặc chuyển sang hành động thương mại cho mẫu xe vừa dùng.");
        }

        // show/hide HUD start button in briefing state
        if (startHudButton) {
            if (nextState === "briefing") {
                startHudButton.style.display = "inline-flex";
                startHudButton.disabled = false;
                try {
                    startHudButton.textContent = startButton && startButton.textContent ? startButton.textContent : "Bắt đầu đua";
                } catch (e) { }
            } else {
                startHudButton.style.display = "none";
                startHudButton.disabled = true;
            }
        }
    }

    function vehicleStats(item) {
        var name = (item.name || "").toLowerCase();
        var category = (item.category || "").toLowerCase();
        var stats = {
            role: "Balanced rider",
            note: "Dễ làm quen, phù hợp lượt chơi đầu.",
            speed: 70,
            accel: 70,
            grip: 72,
            stability: 76,
            boost: 68
        };

        if (category.indexOf("điện") >= 0 || name.indexOf("vinfast") >= 0 || name.indexOf("yadea") >= 0) {
            stats = {
                role: "Electric sprinter",
                note: "Tăng tốc nhanh, boost tốt, phù hợp né xe ngắn trong đô thị.",
                speed: 72,
                accel: 88,
                grip: 76,
                stability: 70,
                boost: 86
            };
        } else if (category.indexOf("mô tô") >= 0 || name.indexOf("z650") >= 0 || name.indexOf("cb350") >= 0) {
            stats = {
                role: "Power racer",
                note: "Tốc độ cao, điểm tiềm năng lớn, cần lái chính xác hơn.",
                speed: 92,
                accel: 82,
                grip: 66,
                stability: 62,
                boost: 78
            };
        } else if (category.indexOf("đa dụng") >= 0 || name.indexOf("adv") >= 0 || name.indexOf("pg-1") >= 0) {
            stats = {
                role: "Adventure control",
                note: "Độ ổn định và bám đường cao, hợp người chơi ưu tiên an toàn.",
                speed: 74,
                accel: 68,
                grip: 88,
                stability: 90,
                boost: 64
            };
        } else if (name.indexOf("winner") >= 0 || name.indexOf("exciter") >= 0) {
            stats = {
                role: "Sport commuter",
                note: "Tăng tốc mạnh, chuyển làn tốt, hợp lối chơi tấn công.",
                speed: 84,
                accel: 86,
                grip: 74,
                stability: 68,
                boost: 80
            };
        } else if (name.indexOf("vision") >= 0 || name.indexOf("janus") >= 0) {
            stats = {
                role: "Urban cruiser",
                note: "Điều khiển dễ, ổn định cao, phù hợp người mới.",
                speed: 66,
                accel: 64,
                grip: 80,
                stability: 86,
                boost: 58
            };
        }

        return stats;
    }

    function setBar(bar, value) {
        if (bar) {
            bar.style.width = clamp(value, 0, 100) + "%";
        }
    }

    function updateStatsPanel(stats) {
        if (!stats) return;
        text(vehicleRole, stats.role);
        text(vehicleRoleNote, stats.note);
        setBar(statSpeed, stats.speed);
        setBar(statAccel, stats.accel);
        setBar(statGrip, stats.grip);
        setBar(statStability, stats.stability);
        setBar(statBoost, stats.boost);
        text(statSpeedValue, stats.speed);
        text(statAccelValue, stats.accel);
        text(statGripValue, stats.grip);
        text(statStabilityValue, stats.stability);
        text(statBoostValue, stats.boost);
    }

    function updatePrepSummary() {
        if (!selectedProduct || !selectedStats) return;
        var config = difficultyConfig[difficulty] || difficultyConfig.rookie;
        text(prepTitle, selectedProduct.name + " vào đường Neon Ring");
        text(prepCopy, selectedStats.role + ": " + selectedStats.note + " Mục tiêu " + config.finishDistance + "m, né xe phía trước và nhặt boost vàng. Độ khó " + config.label + ".");
    }

    function setDifficulty(value) {
        difficulty = difficultyConfig[value] ? value : "rookie";
        difficultyButtons.forEach(function (button) {
            button.classList.toggle("is-active", button.getAttribute("data-difficulty") === difficulty);
        });
        updatePrepSummary();
    }

    function product(slot) {
        return {
            index: Number(slot.getAttribute("data-index") || 0),
            id: slot.getAttribute("data-id") || "",
            name: slot.getAttribute("data-name") || "An Tâm Moto",
            category: slot.getAttribute("data-category") || "Xe máy chính hãng",
            price: slot.getAttribute("data-price") || "Liên hệ showroom",
            image: slot.getAttribute("data-image") || "/images/products/honda-vision-2026.png",
            url: slot.getAttribute("data-url") || "/products",
            quantity: slot.getAttribute("data-quantity") || "0"
        };
    }

    slots.forEach(function (slot, index) {
        var img = new Image();
        img.src = product(slot).image;
        images[index] = img;
    });

    function updateBike() {
        if (!playerShell) return;
        var maxOffset = Math.min(window.innerWidth * 0.28, 330);
        playerShell.style.setProperty("--player-offset", (game.playerX * maxOffset).toFixed(1) + "px");
        playerShell.style.setProperty("--player-lean", clamp(game.velocityX * 11, -16, 16).toFixed(1) + "deg");
        playerShell.style.setProperty("--player-scale", game.status === "playing" ? "1.05" : "1");
    }

    function updateHud() {
        var speedText = String(Math.round(game.speed)).padStart(3, "0");
        text(speedValue, speedText);
        text(speedHudValue, speedText);
        text(distanceValue, String(Math.round(game.distance)).padStart(4, "0") + "m");
        text(scoreValue, String(Math.round(game.score)).padStart(4, "0"));
        text(integrityValue, Math.max(0, Math.round(game.integrity)) + "%");
        text(positionValue, game.status === "playing" && game.integrity < 40 ? "P2" : "P1");
        setBar(boostMeter, game.boost);
        updateBike();
    }

    function selectRacer(slot) {
        var item = product(slot);
        var stats = vehicleStats(item);
        activeIndex = item.index;
        selectedProduct = item;
        selectedStats = stats;
        slots.forEach(function (current) {
            current.classList.toggle("is-active", current === slot);
        });

        text(selectedName, item.name);
        text(selectedCategory, item.category);
        text(selectedPrice, item.price);
        text(selectedNote, "Còn " + item.quantity + " xe. Xem chỉ số, chọn xe rồi vào briefing trước khi đua.");
        if (selectedLink) selectedLink.href = item.url;
        if (arImage) {
            arImage.src = item.image;
            arImage.alt = item.name;
        }
        text(arName, item.name);
        text(arCategory, item.category);
        text(arPrice, item.price);
        if (arLink) arLink.href = item.url;
        if (resultDetailLink) resultDetailLink.href = item.url;
        if (playerBike) {
            playerBike.src = item.image;
            playerBike.alt = item.name;
        }
        updateStatsPanel(stats);
        updateBike3DColor();
        updatePrepSummary();
        if (game.status !== "playing") {
            game.speed = 94 + (item.index * 13) % 86;
            updateHud();
        }
        if (game.status !== "playing" && game.status !== "countdown" && experienceState !== "briefing") {
            setState("select");
        }
    }

    function selectByIndex(index) {
        if (!slots.length) return;
        selectRacer(slots[(index + slots.length) % slots.length]);
    }

    function prepareRace() {
        if (game.status === "playing" || game.status === "countdown") return;
        if (!selectedProduct && slots.length) {
            selectRacer(slots[0]);
        }
        window.clearInterval(countdownTimer);
        game.status = "idle";
        controls.left = false;
        controls.right = false;
        controls.accelerate = false;
        controls.brake = false;
        controls.boost = false;
        if (raceTrack) raceTrack.classList.remove("is-racing");
        if (startButton) {
            startButton.disabled = false;
            startButton.textContent = "Bắt đầu đua";
        }
        document.body.classList.remove("is-race-playing", "is-race-crashed", "is-race-finished", "is-race-hit");
        updatePrepSummary();
        updateHud();
        setState("briefing");
    }

    function openGarage() {
        if (game.status === "playing" || game.status === "countdown") return;
        window.clearInterval(countdownTimer);
        game.status = "idle";
        if (raceTrack) raceTrack.classList.remove("is-racing");
        if (raceCountdown) raceCountdown.classList.remove("is-live");
        if (startButton) {
            startButton.disabled = false;
            startButton.textContent = "Bắt đầu đua";
        }
        document.body.classList.remove("is-race-playing", "is-race-crashed", "is-race-finished", "is-race-hit");
        updateHud();
        setState("select");
    }

    function resetRace() {
        var config = difficultyConfig[difficulty] || difficultyConfig.rookie;
        var stats = selectedStats || vehicleStats(selectedProduct || product(slots[activeIndex] || { getAttribute: function () { return ""; } }));
        game.status = "countdown";
        game.playerX = 0;
        game.velocityX = 0;
        game.speed = 88 + stats.accel * 0.36;
        game.distance = 0;
        game.score = 0;
        game.integrity = 100;
        game.boost = 100;
        game.roadOffset = 0;
        game.spawnDelay = 0.35;
        game.shake = 0;
        game.obstacles = [];
        game.finishDistance = config.finishDistance;
        game.lastResult = "idle";
        controls.left = false;
        controls.right = false;
        controls.accelerate = false;
        controls.brake = false;
        controls.boost = false;
        document.body.classList.remove("is-race-crashed", "is-race-finished", "is-race-hit");
        document.body.classList.add("is-race-playing");
        setState("race");
        updateHud();
    }

    function beginRace() {
        game.status = "playing";
        if (startButton) {
            startButton.disabled = true;
            startButton.textContent = "Đang đua";
        }
        if (startHudButton) {
            startHudButton.disabled = true;
            try { startHudButton.textContent = "Đang đua"; } catch (e) { }
        }
        text(raceMode, "Race live");
        text(raceTitle, "Đang lái xe");
        text(driveHelp, "Giữ A/D hoặc ←/→ để né xe. Space dùng boost, S/↓ giảm tốc.");
        text(selectedNote, "Đang đua. Né xe phía trước và cán BOOST để cộng điểm.");
        if (raceCountdown) {
            raceCountdown.textContent = "GO";
            window.setTimeout(function () {
                if (game.status === "playing") raceCountdown.classList.remove("is-live");
            }, 650);
        }
    }

    function analyzePlaystyle() {
        var crashes = 0;
        var boostUsed = 0;
        var laneSwitches = 0;
        var avgSpeed = game.speed;
        var scorePerMeter = game.distance > 0 ? game.score / game.distance : 0;
        var damageTaken = 100 - game.integrity;

        return {
            damageTaken: damageTaken,
            scorePerMeter: scorePerMeter,
            avgSpeed: avgSpeed,
            boostCharged: 100 - game.boost,
            offensiveStyle: scorePerMeter > 0.35,
            defensiveStyle: damageTaken < 25,
            speedFocused: avgSpeed > 110,
            controlFocused: damageTaken < 20 && game.distance > game.finishDistance * 0.8
        };
    }

    function findBestRecommendation() {
        if (!slots || slots.length === 0) return null;
        var playStyle = analyzePlaystyle();
        var recommendations = [];

        slots.forEach(function (slot) {
            var item = product(slot);
            var stats = vehicleStats(item);
            var compatibility = 0;

            if (playStyle.speedFocused && stats.speed >= 80) {
                compatibility += 30;
            }
            if (playStyle.controlFocused && stats.stability >= 80) {
                compatibility += 35;
            }
            if (playStyle.offensiveStyle && stats.accel >= 80) {
                compatibility += 25;
            }
            if (playStyle.defensiveStyle && stats.grip >= 80) {
                compatibility += 20;
            }
            if (item.index !== activeIndex) {
                compatibility += 15;
            }

            if (compatibility > 0) {
                recommendations.push({
                    item: item,
                    stats: stats,
                    compatibility: compatibility,
                    index: item.index
                });
            }
        });

        recommendations.sort(function (a, b) { return b.compatibility - a.compatibility; });
        return recommendations.length > 0 ? recommendations[0] : null;
    }

    function recommendationText() {
        if (!selectedStats) {
            return "Mẫu xe cân bằng sẽ phù hợp nếu bạn muốn trải nghiệm dễ làm quen và ổn định.";
        }
        var playStyle = analyzePlaystyle();
        var rec = findBestRecommendation();

        if (playStyle.speedFocused) {
            return "Bạn ưu tiên tốc độ cao. " + (rec ? "Mẫu " + rec.item.name + " sẽ phù hợp hơn với phong cách lái táo bạo này." : "Mẫu xe hiệu năng cao sẽ phù hợp.");
        }
        if (playStyle.controlFocused) {
            return "Bạn kiểm soát tốt và hạn chế va chạm. " + (rec ? "Mẫu " + rec.item.name + " phù hợp với phong cách lái kỹ thuật của bạn." : "Mẫu xe ổn định sẽ phù hợp.");
        }
        if (playStyle.offensiveStyle) {
            return "Bạn lối chơi tấn công, tận dụng boost tốt. " + (rec ? "Thử " + rec.item.name + " để trải nghiệm thêm tốc độ." : "");
        }

        return "Phong cách lái của bạn hợp với " + (rec ? rec.item.name : "mẫu xe cân bằng") + ". Xem chi tiết và đặt lịch trải nghiệm ngay tại showroom.";
    }

    function leaderboardStorage() {
        try {
            return window.localStorage || null;
        } catch (error) {
            return null;
        }
    }

    function escapeHtml(value) {
        var map = { "&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;", "'": "&#39;" };
        return String(value).replace(/[&<>"']/g, function (character) {
            return map[character];
        });
    }

    function getLeaderboard() {
        var storage = leaderboardStorage();
        if (!storage) return [];
        try {
            var data = storage.getItem("showroomLeaderboard");
            var parsed = data ? JSON.parse(data) : [];
            return Array.isArray(parsed) ? parsed : [];
        } catch (error) {
            return [];
        }
    }

    function saveScore(score, vehicleName, rank) {
        var leaderboard = getLeaderboard();
        var now = new Date().toLocaleTimeString("vi-VN");
        leaderboard.push({
            score: score,
            vehicle: vehicleName,
            rank: rank,
            time: now
        });
        leaderboard.sort(function (a, b) { return b.score - a.score; });
        leaderboard = leaderboard.slice(0, 5);
        var storage = leaderboardStorage();
        if (storage) {
            try {
                storage.setItem("showroomLeaderboard", JSON.stringify(leaderboard));
            } catch (error) {
                // Storage can be disabled in kiosk/private modes; the result screen still works without persistence.
            }
        }
        return leaderboard;
    }

    function updateLeaderboardUI() {
        if (!leaderboardBody) return;
        var leaderboard = getLeaderboard();
        if (leaderboard.length === 0) {
            leaderboardBody.innerHTML = "<tr><td>-</td><td>Chưa có dữ liệu</td><td>-</td></tr>";
            return;
        }
        var html = "";
        leaderboard.forEach(function (entry, index) {
            html += "<tr><td>" + (index + 1) + ".</td><td><strong>" + escapeHtml(entry.vehicle) + "</strong><br><small>" + escapeHtml(entry.time) + "</small></td><td>" + String(Number(entry.score) || 0).padStart(5, "0") + "</td></tr>";
        });
        leaderboardBody.innerHTML = html;
    }

    function updateComparisonPanel(usedVehicle, suggestedVehicle) {
        if (!resultComparison || !usedVehicle || !suggestedVehicle) return;
        
        var usedStats = vehicleStats(usedVehicle);
        var suggestedStats = vehicleStats(suggestedVehicle);
        
        text(compareSpeedUsed, usedStats.speed);
        text(compareSpeedSuggested, suggestedStats.speed);
        text(compareAccelUsed, usedStats.accel);
        text(compareAccelSuggested, suggestedStats.accel);
        text(compareGripUsed, usedStats.grip);
        text(compareGripSuggested, suggestedStats.grip);
        text(compareStabilityUsed, usedStats.stability);
        text(compareStabilitySuggested, suggestedStats.stability);
        
        if (compareLink) {
            compareLink.href = "/product/" + suggestedVehicle.id + "?compare=" + usedVehicle.id;
        }
        
        resultComparison.style.display = "block";
    }

    function endRace(result) {
        if (game.status !== "playing") return;
        game.status = result;
        game.lastResult = result;
        document.body.classList.remove("is-race-playing", "is-race-hit");
        document.body.classList.add(result === "finished" ? "is-race-finished" : "is-race-crashed");
        if (raceTrack) raceTrack.classList.remove("is-racing");
        if (startButton) {
            startButton.disabled = false;
            startButton.textContent = "Đua lại";
        }
        if (startHudButton) {
            startHudButton.disabled = false;
            startHudButton.textContent = "Đua lại";
            startHudButton.style.display = "none";
        }
        if (raceCountdown) {
            raceCountdown.textContent = result === "finished" ? "FINISH" : "CRASH";
            raceCountdown.classList.add("is-live");
            window.setTimeout(function () { raceCountdown.classList.remove("is-live"); }, 1400);
        }

        var score = Math.round(game.score);
        var distance = Math.round(game.distance);
        var vehicleName = selectedProduct ? selectedProduct.name : "Xe đã chọn";
        var rank = result === "finished"
            ? (score >= 10500 ? "S+" : score >= 8200 ? "A" : "B")
            : (distance >= game.finishDistance * 0.72 ? "C" : "D");

        text(resultKicker, result === "finished" ? "Finish" : "Race stopped");
        text(resultTitle, result === "finished" ? "Về đích" : "Xe hư hại");
        text(resultCopy, result === "finished"
            ? "Bạn đã hoàn thành Neon Ring và giữ được " + Math.max(0, Math.round(game.integrity)) + "% độ bền."
            : "Lượt đua kết thúc vì xe hết độ bền. Hạ độ khó hoặc chọn xe ổn định hơn để thử lại.");
        text(resultRank, rank);
        text(resultScore, String(score).padStart(4, "0"));
        text(resultDistance, String(distance).padStart(4, "0") + "m");
        text(resultVehicle, vehicleName);
        text(resultRecommendation, recommendationText());

        saveScore(score, vehicleName, rank);
        updateLeaderboardUI();

        var rec = findBestRecommendation();
        if (rec && rec.index !== activeIndex && result === "finished") {
            if (resultSuggestion) resultSuggestion.style.display = "block";
            text(suggestedVehicle, rec.item.name);
            if (suggestedLink) suggestedLink.href = rec.item.url;
            updateComparisonPanel(selectedProduct, rec.item);
        } else {
            if (resultSuggestion) resultSuggestion.style.display = "none";
            if (resultComparison) resultComparison.style.display = "none";
        }

        setState("result");

        if (result === "finished") {
            text(raceMode, "Hoàn thành");
            text(raceTitle, "Về đích");
            text(selectedNote, "Hoàn thành lượt đua với " + Math.round(game.score) + " điểm. Bấm Đua lại để chơi tiếp.");
        } else {
            text(raceMode, "Va chạm");
            text(raceTitle, "Xe hư hại");
            text(selectedNote, "Xe đã hết độ bền sau " + Math.round(game.score) + " điểm. Bấm Đua lại để thử lần nữa.");
        }
    }

    function startRace() {
        if (!slots.length || !raceTrack || game.status === "countdown") return;
        window.clearInterval(countdownTimer);
        resetRace();
        raceTrack.classList.add("is-racing");
        if (startButton) startButton.disabled = true;
        if (startHudButton) {
            startHudButton.disabled = true;
            try { startHudButton.textContent = "Đang đua"; } catch (e) { }
        }

        var labels = ["3", "2", "1", "GO"];
        var step = 0;
        text(raceMode, "Chuẩn bị");
        text(raceTitle, "Sẵn sàng xuất phát");
        if (raceCountdown) {
            raceCountdown.textContent = labels[step];
            raceCountdown.classList.add("is-live");
        }

        countdownTimer = window.setInterval(function () {
            step += 1;
            if (step < labels.length) {
                if (raceCountdown) raceCountdown.textContent = labels[step];
                return;
            }
            window.clearInterval(countdownTimer);
            beginRace();
        }, 700);
    }

    function spawnObstacle() {
        var config = difficultyConfig[difficulty] || difficultyConfig.rookie;
        if (game.obstacles.length > 9) return;
        var type = Math.random() < 0.18 ? "boost" : "traffic";
        game.obstacles.push({
            type: type,
            lane: lanes[Math.floor(Math.random() * lanes.length)],
            distance: 880 + Math.random() * 120,
            productIndex: slots.length ? Math.floor(Math.random() * slots.length) : 0,
            hit: false,
            wobble: Math.random() * Math.PI * 2
        });
        game.spawnDelay = (Math.max(0.42, 1.22 - game.speed / 270) + Math.random() * 0.28) * config.spawnScale;
    }

    function flashHit() {
        document.body.classList.add("is-race-hit");
        window.setTimeout(function () { document.body.classList.remove("is-race-hit"); }, 220);
    }

    function updateGame(dt) {
        if (game.status !== "playing") {
            game.roadOffset += dt * 90;
            game.playerX += (0 - game.playerX) * Math.min(1, dt * 1.6);
            game.velocityX *= 0.88;
            updateHud();
            return;
        }

        var stats = selectedStats || vehicleStats(selectedProduct || product(slots[activeIndex] || { getAttribute: function () { return ""; } }));
        var config = difficultyConfig[difficulty] || difficultyConfig.rookie;
        var steer = (controls.right ? 1 : 0) - (controls.left ? 1 : 0);
        var boostOn = controls.boost && game.boost > 0;
        var desiredSpeed = 78 + stats.speed * 0.72 + (controls.accelerate ? stats.accel * 0.46 : 0) - (controls.brake ? 54 : 0) + (boostOn ? 38 + stats.boost * 0.62 : 0);
        var steeringPower = 2.8 + stats.grip / 22;
        var steeringDamping = 3.2 + stats.stability / 45;

        game.velocityX += steer * dt * steeringPower;
        game.velocityX *= Math.max(0, 1 - dt * steeringDamping);
        game.playerX = clamp(game.playerX + game.velocityX * dt, -0.92, 0.92);
        if (game.playerX <= -0.92 || game.playerX >= 0.92) game.velocityX *= 0.25;

        game.speed += (desiredSpeed - game.speed) * Math.min(1, dt * (1.8 + stats.accel / 75));
        game.speed = clamp(game.speed, 58, 128 + stats.speed * 1.22);
        game.distance += game.speed * dt * 0.86;
        game.score += game.speed * dt * (boostOn ? 4.6 : 2.7) * config.scoreScale;
        game.roadOffset = (game.roadOffset + game.speed * dt * 1.25) % 900;
        game.shake = Math.max(0, game.shake - dt * 4);
        game.boost = boostOn ? Math.max(0, game.boost - dt * (34 - stats.boost / 10)) : Math.min(100, game.boost + dt * (8 + stats.boost / 12));

        game.spawnDelay -= dt;
        if (game.spawnDelay <= 0) spawnObstacle();

        game.obstacles.forEach(function (obstacle) {
            obstacle.distance -= game.speed * dt * (obstacle.type === "boost" ? 1.06 : 0.96);
            obstacle.wobble += dt * 2.4;
            if (obstacle.hit) return;

            var close = obstacle.distance < 68 && obstacle.distance > -18;
            var laneHit = Math.abs(obstacle.lane - game.playerX) < (obstacle.type === "boost" ? 0.18 : 0.27);
            if (close && laneHit) {
                obstacle.hit = true;
                if (obstacle.type === "boost") {
                    game.score += 560;
                    game.boost = Math.min(100, game.boost + 34);
                } else {
                    game.integrity -= Math.max(12, (32 - stats.stability * 0.12) * config.damageScale);
                    game.speed = Math.max(70, game.speed * 0.62);
                    game.shake = 1;
                    flashHit();
                    if (game.integrity <= 0) endRace("crashed");
                }
            }
        });
        game.obstacles = game.obstacles.filter(function (obstacle) {
            return obstacle.distance > -80 && !(obstacle.hit && obstacle.type === "boost");
        });

        if (game.distance >= game.finishDistance) {
            game.score += Math.max(0, game.integrity) * 12;
            endRace("finished");
        }
        updateHud();
    }

    function resizeCanvas() {
        if (!canvas || !ctx) return;
        var rect = canvas.getBoundingClientRect();
        var dpr = Math.min(window.devicePixelRatio || 1, 2);
        size.width = Math.max(rect.width, 1);
        size.height = Math.max(rect.height, 1);
        size.dpr = dpr;
        canvas.width = Math.floor(size.width * dpr);
        canvas.height = Math.floor(size.height * dpr);
        ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
        resizeBike3D();
    }

    function project(lane, distance) {
        var normalized = 1 - clamp(distance, 0, 920) / 920;
        var depth = normalized * normalized * (3 - 2 * normalized);
        var horizon = size.height * 0.31;
        var nearY = size.height * 0.94;
        var roadHalf = size.width * (0.07 + depth * 0.43);
        var shakeX = game.shake ? (Math.random() - 0.5) * 12 * game.shake : 0;
        return {
            x: size.width / 2 + lane * roadHalf + shakeX,
            y: horizon + (nearY - horizon) * depth,
            scale: 0.35 + depth * 1.75,
            depth: depth
        };
    }

    function roundedRect(x, y, w, h, r) {
        r = Math.min(r, w / 2, h / 2);
        ctx.beginPath();
        ctx.moveTo(x + r, y);
        ctx.lineTo(x + w - r, y);
        ctx.quadraticCurveTo(x + w, y, x + w, y + r);
        ctx.lineTo(x + w, y + h - r);
        ctx.quadraticCurveTo(x + w, y + h, x + w - r, y + h);
        ctx.lineTo(x + r, y + h);
        ctx.quadraticCurveTo(x, y + h, x, y + h - r);
        ctx.lineTo(x, y + r);
        ctx.quadraticCurveTo(x, y, x + r, y);
        ctx.closePath();
    }

    function drawRoad() {
        var horizon = size.height * 0.31;
        var nearY = size.height * 0.96;
        ctx.save();
        ctx.globalAlpha = 0.82;
        ctx.beginPath();
        ctx.moveTo(size.width * 0.47, horizon);
        ctx.lineTo(size.width * 0.53, horizon);
        ctx.lineTo(size.width * 0.98, nearY);
        ctx.lineTo(size.width * 0.02, nearY);
        ctx.closePath();
        ctx.fillStyle = "rgba(15, 18, 17, 0.58)";
        ctx.fill();

        ctx.strokeStyle = "rgba(255, 207, 51, 0.82)";
        ctx.lineWidth = Math.max(2, size.width * 0.004);
        [-0.92, 0.92].forEach(function (lane) {
            var far = project(lane, 900);
            var near = project(lane, 0);
            ctx.beginPath();
            ctx.moveTo(far.x, far.y);
            ctx.lineTo(near.x, near.y);
            ctx.stroke();
        });

        ctx.strokeStyle = "rgba(243, 248, 242, 0.72)";
        [-0.36, 0, 0.36].forEach(function (lane) {
            for (var d = 40 - (game.roadOffset % 94); d < 920; d += 94) {
                var a = project(lane, d);
                var b = project(lane, d + 42);
                ctx.lineWidth = Math.max(2, a.depth * 10);
                ctx.beginPath();
                ctx.moveTo(b.x, b.y);
                ctx.lineTo(a.x, a.y);
                ctx.stroke();
            }
        });
        ctx.restore();
    }

    function drawBoost(obstacle, p) {
        var radius = 13 * p.scale;
        ctx.save();
        ctx.translate(p.x, p.y);
        ctx.rotate(Math.sin(obstacle.wobble) * 0.18);
        ctx.globalAlpha = obstacle.hit ? 0.25 : 1;
        ctx.shadowColor = "rgba(143, 255, 193, 0.52)";
        ctx.shadowBlur = 18 * p.scale;
        ctx.fillStyle = "rgba(255, 207, 51, 0.9)";
        ctx.beginPath();
        ctx.arc(0, 0, radius, 0, Math.PI * 2);
        ctx.fill();
        ctx.strokeStyle = "rgba(143, 255, 193, 0.92)";
        ctx.lineWidth = Math.max(2, 4 * p.scale);
        ctx.stroke();
        ctx.fillStyle = "#111412";
        ctx.font = Math.max(10, 11 * p.scale) + "px Orbitron, sans-serif";
        ctx.textAlign = "center";
        ctx.textBaseline = "middle";
        ctx.fillText("B", 0, 1);
        ctx.restore();
    }

    function drawTraffic(obstacle, p) {
        var palette = ["#f04438", "#ffcf33", "#20c997", "#dfe7df", "#4cb6cb", "#ff7a4d"];
        var color = palette[obstacle.productIndex % palette.length];
        var w = 24 * p.scale;
        var h = 64 * p.scale;
        ctx.save();
        ctx.translate(p.x, p.y - h * 0.18);
        ctx.rotate(Math.sin(obstacle.wobble) * 0.035);
        ctx.globalAlpha = obstacle.hit ? 0.32 : 1;
        ctx.shadowColor = "rgba(0, 0, 0, 0.45)";
        ctx.shadowBlur = 16 * p.scale;
        ctx.shadowOffsetY = 10 * p.scale;

        ctx.fillStyle = "rgba(3, 5, 4, 0.88)";
        ctx.beginPath();
        ctx.ellipse(0, -h * 0.43, w * 0.25, h * 0.14, 0, 0, Math.PI * 2);
        ctx.fill();
        ctx.beginPath();
        ctx.ellipse(0, h * 0.40, w * 0.28, h * 0.16, 0, 0, Math.PI * 2);
        ctx.fill();

        roundedRect(-w * 0.36, -h * 0.28, w * 0.72, h * 0.62, 9 * p.scale);
        ctx.fillStyle = color;
        ctx.fill();

        roundedRect(-w * 0.25, -h * 0.02, w * 0.50, h * 0.22, 5 * p.scale);
        ctx.fillStyle = "rgba(10, 12, 11, 0.72)";
        ctx.fill();

        ctx.fillStyle = "rgba(255, 255, 255, 0.92)";
        ctx.fillRect(-w * 0.28, -h * 0.32, w * 0.20, h * 0.05);
        ctx.fillRect(w * 0.08, -h * 0.32, w * 0.20, h * 0.05);

        ctx.strokeStyle = "rgba(243, 248, 242, 0.56)";
        ctx.lineWidth = Math.max(1.2, 2 * p.scale);
        ctx.beginPath();
        ctx.moveTo(-w * 0.58, -h * 0.19);
        ctx.lineTo(w * 0.58, -h * 0.19);
        ctx.stroke();
        ctx.restore();
    }

    function drawPlayer() {
        var player = project(game.playerX, 0);
        var palette = ["#11c878", "#f04438", "#ffcf33", "#dfe7df", "#20c997", "#ff7a4d"];
        var accent = palette[activeIndex % palette.length];
        var scale = clamp(size.width / 1280, 0.72, 1.06);
        var length = 136 * scale;
        var width = 34 * scale;
        var y = size.height * 0.74;
        var boostOn = game.status === "playing" && controls.boost && game.boost > 0;
        var lean = clamp(game.velocityX * -0.13, -0.24, 0.24);

        ctx.save();
        ctx.translate(player.x, y);
        ctx.rotate(lean);

        ctx.save();
        ctx.globalAlpha = 0.48;
        ctx.fillStyle = "rgba(0, 0, 0, 0.55)";
        ctx.beginPath();
        ctx.ellipse(0, length * 0.23, width * 1.45, length * 0.18, 0, 0, Math.PI * 2);
        ctx.fill();
        ctx.restore();

        if (game.status === "playing") {
            ctx.save();
            ctx.globalAlpha = boostOn ? 0.92 : 0.32;
            ctx.fillStyle = boostOn ? "rgba(255, 207, 51, 0.78)" : "rgba(143, 255, 193, 0.28)";
            ctx.beginPath();
            ctx.moveTo(-width * 0.34, length * 0.34);
            ctx.lineTo(-width * 0.10, length * 0.72 + (boostOn ? 22 : 6));
            ctx.lineTo(width * 0.04, length * 0.34);
            ctx.closePath();
            ctx.fill();
            ctx.beginPath();
            ctx.moveTo(width * 0.34, length * 0.34);
            ctx.lineTo(width * 0.10, length * 0.72 + (boostOn ? 22 : 6));
            ctx.lineTo(-width * 0.04, length * 0.34);
            ctx.closePath();
            ctx.fill();
            ctx.restore();
        }

        ctx.shadowColor = "rgba(0, 0, 0, 0.48)";
        ctx.shadowBlur = 22;
        ctx.shadowOffsetY = 14;

        ctx.fillStyle = "rgba(8, 10, 9, 0.96)";
        ctx.beginPath();
        ctx.ellipse(0, -length * 0.43, width * 0.30, length * 0.16, 0, 0, Math.PI * 2);
        ctx.fill();
        ctx.beginPath();
        ctx.ellipse(0, length * 0.39, width * 0.34, length * 0.18, 0, 0, Math.PI * 2);
        ctx.fill();

        ctx.strokeStyle = "rgba(8, 10, 9, 0.96)";
        ctx.lineWidth = Math.max(4, 5 * scale);
        ctx.beginPath();
        ctx.moveTo(0, -length * 0.44);
        ctx.lineTo(0, length * 0.40);
        ctx.stroke();

        ctx.strokeStyle = "rgba(243, 248, 242, 0.68)";
        ctx.lineWidth = Math.max(2, 3 * scale);
        ctx.beginPath();
        ctx.moveTo(-width * 0.95, -length * 0.35);
        ctx.lineTo(-width * 0.28, -length * 0.39);
        ctx.lineTo(width * 0.28, -length * 0.39);
        ctx.lineTo(width * 0.95, -length * 0.35);
        ctx.stroke();

        ctx.beginPath();
        ctx.moveTo(0, -length * 0.37);
        ctx.bezierCurveTo(width * 0.48, -length * 0.28, width * 0.52, length * 0.08, width * 0.26, length * 0.30);
        ctx.bezierCurveTo(width * 0.14, length * 0.40, -width * 0.14, length * 0.40, -width * 0.26, length * 0.30);
        ctx.bezierCurveTo(-width * 0.52, length * 0.08, -width * 0.48, -length * 0.28, 0, -length * 0.37);
        ctx.closePath();
        ctx.fillStyle = accent;
        ctx.fill();

        ctx.shadowColor = "transparent";
        roundedRect(-width * 0.24, -length * 0.09, width * 0.48, length * 0.27, 7 * scale);
        ctx.fillStyle = "rgba(6, 8, 7, 0.76)";
        ctx.fill();

        ctx.fillStyle = "rgba(223, 231, 223, 0.88)";
        ctx.beginPath();
        ctx.ellipse(0, -length * 0.17, width * 0.22, length * 0.09, 0, 0, Math.PI * 2);
        ctx.fill();

        ctx.fillStyle = "rgba(8, 10, 9, 0.86)";
        ctx.beginPath();
        ctx.ellipse(0, length * 0.20, width * 0.19, length * 0.12, 0, 0, Math.PI * 2);
        ctx.fill();

        ctx.strokeStyle = "rgba(143, 255, 193, 0.72)";
        ctx.lineWidth = Math.max(1.3, 2 * scale);
        ctx.beginPath();
        ctx.moveTo(-width * 0.34, -length * 0.06);
        ctx.lineTo(-width * 0.80, length * 0.06);
        ctx.moveTo(width * 0.34, -length * 0.06);
        ctx.lineTo(width * 0.80, length * 0.06);
        ctx.stroke();

        ctx.fillStyle = "rgba(255, 255, 255, 0.94)";
        ctx.beginPath();
        ctx.ellipse(0, -length * 0.48, width * 0.16, length * 0.035, 0, 0, Math.PI * 2);
        ctx.fill();

        ctx.fillStyle = "rgba(255, 207, 51, 0.82)";
        roundedRect(-width * 0.18, length * 0.48, width * 0.36, Math.max(3, 4 * scale), 2 * scale);
        ctx.fill();
        ctx.restore();
    }

    function drawFrame() {
        if (!ctx) return;
        ctx.clearRect(0, 0, size.width, size.height);
        drawRoad();
        game.obstacles.slice().sort(function (a, b) { return b.distance - a.distance; }).forEach(function (obstacle) {
            var p = project(obstacle.lane, obstacle.distance);
            if (p.depth < 0.015) return;
            if (obstacle.type === "boost") drawBoost(obstacle, p);
            else drawTraffic(obstacle, p);
        });
        if (!bike3d) drawPlayer();
    }

    function tick(now) {
        var dt = Math.min(0.05, Math.max(0.001, (now - lastFrame) / 1000));
        lastFrame = now;
        updateGame(dt);
        drawFrame();
        renderBike3D(dt);
        window.requestAnimationFrame(tick);
    }

    function actionFromKey(key) {
        if (key === "ArrowLeft" || key === "a" || key === "A") return "left";
        if (key === "ArrowRight" || key === "d" || key === "D") return "right";
        if (key === "ArrowUp" || key === "w" || key === "W") return "accelerate";
        if (key === "ArrowDown" || key === "s" || key === "S") return "brake";
        if (key === " ") return "boost";
        return null;
    }

    function isTyping(target) {
        if (!target) return false;
        return target.tagName === "INPUT" || target.tagName === "TEXTAREA" || target.tagName === "SELECT" || target.isContentEditable;
    }

    slots.forEach(function (slot) {
        slot.addEventListener("click", function () {
            if (game.status === "playing" || game.status === "countdown") return;
            selectRacer(slot);
        });
    });
    if (nextButton) nextButton.addEventListener("click", function () {
        if (game.status === "playing" || game.status === "countdown") return;
        selectByIndex(activeIndex + 1);
    });
    if (openGarageButton) openGarageButton.addEventListener("click", openGarage);
    if (prepareButton) prepareButton.addEventListener("click", prepareRace);
    if (backToGarageButton) backToGarageButton.addEventListener("click", openGarage);
    if (replayButton) replayButton.addEventListener("click", startRace);
    if (changeVehicleButton) changeVehicleButton.addEventListener("click", openGarage);
    if (startButton) startButton.addEventListener("click", startRace);
    if (startHudButton) startHudButton.addEventListener("click", startRace);
    difficultyButtons.forEach(function (button) {
        button.addEventListener("click", function () {
            setDifficulty(button.getAttribute("data-difficulty"));
        });
    });

    window.addEventListener("keydown", function (event) {
        if (isTyping(event.target)) return;
        var action = actionFromKey(event.key);
        if (action) {
            if (game.status === "playing") {
                controls[action] = true;
            } else if (game.status !== "countdown" && action === "right") {
                selectByIndex(activeIndex + 1);
            } else if (game.status !== "countdown" && action === "left") {
                selectByIndex(activeIndex - 1);
            }
            event.preventDefault();
        }
        if (event.key === "Enter" && document.activeElement && document.activeElement.classList.contains("showroom-racer-slot")) {
            prepareRace();
            event.preventDefault();
        } else if (event.key === "Enter" && experienceState === "briefing") {
            startRace();
            event.preventDefault();
        }
    });
    window.addEventListener("keyup", function (event) {
        var action = actionFromKey(event.key);
        if (action) {
            controls[action] = false;
            event.preventDefault();
        }
    });

    document.querySelectorAll("[data-race-control]").forEach(function (button) {
        var action = button.getAttribute("data-race-control");
        var press = function (event) {
            controls[action] = true;
            event.preventDefault();
        };
        var release = function (event) {
            controls[action] = false;
            event.preventDefault();
        };
        button.addEventListener("pointerdown", press);
        button.addEventListener("pointerup", release);
        button.addEventListener("pointercancel", release);
        button.addEventListener("pointerleave", release);
    });

    initBike3D();
    setDifficulty(difficulty);
    if (slots.length) selectRacer(slots[0]);
    setState("select");
    resizeCanvas();
    if (canvas && window.ResizeObserver) new window.ResizeObserver(resizeCanvas).observe(canvas);
    else window.addEventListener("resize", resizeCanvas);
    updateHud();
    window.requestAnimationFrame(tick);
}());
