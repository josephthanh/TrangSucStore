<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Chatbot Section -->
<div class="chatbot">
    <!-- Nút bật/tắt -->
    <button class="chatbot-toggle" onclick="toggleChatbot()">
        <i class="fa-solid fa-message"></i>
    </button>

    <!-- Hộp thoại chatbot -->
    <div class="chatbot-box" id="chatbotBox">
        <div class="chatbot-header">
            <i class="fa-solid fa-robot"></i> Chatbot
            <span class="close-btn" onclick="toggleChatbot()">&times;</span>
        </div>
        <div class="chatbot-messages" id="chatbotMessages">
            <div class="bot-msg">Xin chào! Tôi có thể giúp gì cho bạn?</div>
        </div>
        <div class="chatbot-input">
            <input type="text" id="chatInput" placeholder="Nhập tin nhắn...">
            <button onclick="startVoice()" id="voiceBtn"><i class="fa-solid fa-microphone"></i></button>
            <button onclick="sendMessage()"><i class="fa-solid fa-paper-plane"></i></button>
        </div>
    </div>
</div>

<!-- FontAwesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

<style>
    /* Vị trí nút bật/tắt */
    .chatbot-toggle {
        position: fixed;
        bottom: 20px;
        right: 20px;
        width: 60px;
        height: 60px;
        border-radius: 50%;
        border: none;
        background: linear-gradient(135deg, #0d6efd, #6610f2);
        color: #fff;
        font-size: 22px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        cursor: pointer;
        z-index: 1000;
    }

    /* Hộp thoại chatbot */
    .chatbot-box {
        position: fixed;
        bottom: 90px;
        right: 20px;
        width: 320px;
        max-height: 450px;
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        display: none;
        flex-direction: column;
        overflow: hidden;
        z-index: 1000;
        font-family: "Segoe UI", sans-serif;
    }

    /* Header */
    .chatbot-header {
        background: linear-gradient(135deg, #0d6efd, #6610f2);
        color: #fff;
        padding: 12px;
        font-size: 16px;
        font-weight: bold;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .chatbot-header i {
        margin-right: 6px;
    }

    .chatbot-header .close-btn {
        cursor: pointer;
        font-size: 20px;
    }

    /* Messages */
    .chatbot-messages {
        flex: 1;
        padding: 10px;
        overflow-y: auto;
        background: #f9f9f9;
    }

    .bot-msg, .user-msg {
        padding: 8px 12px;
        border-radius: 15px;
        margin-bottom: 8px;
        max-width: 80%;
        font-size: 14px;
    }

    .bot-msg {
        background: #e5e5e5;
        align-self: flex-start;
    }

    .user-msg {
        background: #0d6efd;
        color: #fff;
        align-self: flex-end;
    }

    /* Input */
    .chatbot-input {
        display: flex;
        border-top: 1px solid #ddd;
    }

    .chatbot-input input {
        flex: 1;
        border: none;
        padding: 12px;
        font-size: 14px;
        outline: none;
    }

    .chatbot-input button {
        border: none;
        background: transparent;
        font-size: 18px;
        padding: 0 10px;
        cursor: pointer;
        color: #0d6efd;
    }
    .chatbot-product-list {
        display: flex;
        flex-wrap: wrap;
        gap: 15px;
        margin-top: 10px;
    }

    .chatbot-product {
        width: 150px;
        background: #fff;
        border: 1px solid #eee;
        border-radius: 12px;
        padding: 10px;
        text-align: center;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .chatbot-product:hover {
        transform: translateY(-5px);
        box-shadow: 0 4px 10px rgba(0,0,0,0.15);
    }

    .chatbot-product img {
        width: 100%;
        height: 120px;
        object-fit: cover;
        border-radius: 8px;
    }

    .chatbot-product h4 {
        font-size: 14px;
        margin: 8px 0 4px;
        color: #333;
    }

    .chatbot-product p {
        font-size: 13px;
        color: #e74c3c;
        font-weight: bold;
    }

</style>

<script>
    function toggleChatbot() {
        const box = document.getElementById("chatbotBox");
        box.style.display = (box.style.display === "flex") ? "none" : "flex";
    }

    function sendMessage() {
        const input = document.getElementById("chatInput");
        const msg = input.value.trim();
        if (msg === "")
            return;

        const mess = document.getElementById("chatbotMessages");

        // tin nhắn user
        const userDiv = document.createElement("div");
        userDiv.className = "user-msg";
        userDiv.textContent = msg;
        mess.appendChild(userDiv);
        mess.scrollTop = mess.scrollHeight;

        input.value = "";

        // gọi servlet để lấy câu trả lời
        fetch("chatbot", {
            method: "POST",
            headers: {"Content-Type": "application/x-www-form-urlencoded"},
            body: "mess=" + encodeURIComponent(msg)
        })
                .then(response => response.text())
                .then(reply => {
                    const botDiv = document.createElement("div");
                    botDiv.className = "bot-msg";
                    botDiv.innerHTML = reply;
                    mess.appendChild(botDiv);
                    mess.scrollTop = mess.scrollHeight;
                })
                .catch(err => {
                    const botDiv = document.createElement("div");
                    botDiv.className = "bot-msg";
                    botDiv.textContent = "Có lỗi xảy ra: " + err;
                    mess.appendChild(botDiv);
                });
    }


    /* Nhận giọng nói */
    function startVoice() {
        if (!('webkitSpeechRecognition' in window)) {
            alert("Trình duyệt của bạn không hỗ trợ nhận diện giọng nói!");
            return;
        }

        const recognition = new webkitSpeechRecognition();
        recognition.lang = "vi-VN";
        recognition.continuous = false;
        recognition.interimResults = false;

        recognition.start();

        recognition.onresult = function (event) {
            document.getElementById("chatInput").value = event.results[0][0].transcript;
        };
    }
</script>

