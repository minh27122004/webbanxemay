<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="/client/css/style_chatbot.css" rel="stylesheet">
<div class="widget">
    <div class="chat-popup" id="chatPopup">
        <div class="chat-header" onclick="toggleChat()">Tư vấn nhanh</div>
        <div class="chat-toolbar">
            <label class="chat-toolbar-label" for="chatProvider">Chế độ</label>
            <select id="chatProvider" class="chat-provider" aria-label="Chế độ chatbot">
                <option value="auto" selected>Tự động</option>
                <option value="groq">Bot</option>
                <option value="local">Tư vấn nhanh</option>
            </select>
        </div>
        <div class="chat-body" id="chatBody">
            <div class="chat-message bot">
                <p>Hỗ trợ tư vấn sản phẩm từ catalog hoặc trả lời mở rộng với bot.</p>
            </div>
        </div>
        <div class="chat-footer">
            <input type="text" id="chatInput" placeholder="Nhập câu hỏi..." aria-label="Nội dung tư vấn">
            <button type="button" onclick="sendMessage()">Gửi</button>
        </div>
    </div>
    <button class="open-chat-btn" type="button" onclick="toggleChat()" aria-label="Mở tư vấn nhanh">
        <i class="fas fa-comments" aria-hidden="true"></i>
    </button>
</div>
<script src="/client/js/script_chatbot.js"></script>
