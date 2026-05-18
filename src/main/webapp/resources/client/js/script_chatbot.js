function toggleChat() {
    const chatPopup = document.getElementById('chatPopup');
    chatPopup.style.display = chatPopup.style.display === 'block' ? 'none' : 'block';
}

async function sendMessage() {
    const chatBody = document.getElementById('chatBody');
    const chatInput = document.getElementById('chatInput');
    const chatProvider = document.getElementById('chatProvider');
    const message = chatInput.value.trim();
    const provider = chatProvider ? chatProvider.value : 'auto';

    if (message === '') {
        return;
    }

    const userMessage = document.createElement('div');
    userMessage.classList.add('chat-message', 'user');
    const userText = document.createElement('p');
    userText.textContent = message;
    userMessage.appendChild(userText);
    chatBody.appendChild(userMessage);

    chatInput.value = '';
    chatBody.scrollTop = chatBody.scrollHeight;

    const waitingMessage = document.createElement('div');
    waitingMessage.classList.add('chat-message', 'bot');
    const waitingText = document.createElement('p');
    waitingText.textContent = waitingLabel(provider);
    waitingMessage.appendChild(waitingText);
    chatBody.appendChild(waitingMessage);
    chatBody.scrollTop = chatBody.scrollHeight;

    try {
        const response = await fetch(`/api/chatbot/query?message=${encodeURIComponent(message)}&provider=${encodeURIComponent(provider)}`, {
            method: 'GET',
            headers: {
                Accept: 'application/json'
            }
        });

        if (!response.ok) {
            throw new Error(`Yêu cầu chatbot thất bại với mã ${response.status}`);
        }

        const data = await response.json();
        appendBotMessage(chatBody, waitingMessage, data.answer || 'Xin lỗi, hiện chưa có câu trả lời phù hợp.');
    } catch (error) {
        console.error('Lỗi:', error);
        appendBotMessage(chatBody, waitingMessage, 'Xin lỗi, hiện chưa kết nối được chatbot. Vui lòng thử lại sau hoặc dùng bộ lọc sản phẩm để tìm nhanh hơn.');
    }
}

function waitingLabel(provider) {
    if (provider === 'groq') {
        return 'Groq AI đang trả lời...';
    }
    if (provider === 'local') {
        return 'Đang tư vấn từ catalog...';
    }
    return 'Đang tư vấn...';
}

function appendBotMessage(chatBody, waitingMessage, text) {
    if (waitingMessage.parentNode === chatBody) {
        chatBody.removeChild(waitingMessage);
    }

    const botMessage = document.createElement('div');
    botMessage.classList.add('chat-message', 'bot');
    const botText = document.createElement('p');
    botText.textContent = text;
    botMessage.appendChild(botText);
    chatBody.appendChild(botMessage);
    chatBody.scrollTop = chatBody.scrollHeight;
}

document.getElementById('chatInput').addEventListener('keydown', function (event) {
    if (event.key === 'Enter') {
        event.preventDefault();
        sendMessage();
    }
});
