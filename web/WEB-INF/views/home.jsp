<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
    <head>
        <c:import url="/WEB-INF/inc/header.jsp" /> 
        <style>
            .card-product:hover { transform: translateY(-5px); transition: 0.3s; }
            .price { color: #d9534f; font-size: 1.2rem; font-weight: bold; }

            /* --- GIAO DIỆN CHATBOX NÂNG CẤP --- */
            #chat-window { 
                display: none; 
                flex-direction: column; 
                position: fixed;
                bottom: 90px;
                right: 25px;
                width: 350px;
                height: 480px;
                z-index: 1050;
                background: white;
                border-radius: 18px;
                overflow: hidden;
                border: none;
                transition: all 0.3s ease-in-out;
                transform: translateY(20px);
                opacity: 0;
            }

            #chat-window.show-chat { 
                display: flex !important; 
                transform: translateY(0);
                opacity: 1;
            }

            /* Nút bấm mở chat dạng nổi */
            #chat-button {
                position: fixed;
                bottom: 25px;
                right: 25px;
                z-index: 1050;
                width: 60px;
                height: 60px;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: transform 0.2s;
            }
            #chat-button:hover { transform: scale(1.1); }

            /* Đầu cửa sổ chat */
            .chat-header {
                background: linear-gradient(135deg, #dc3545 0%, #a51b29 100%);
                padding: 15px;
                color: white;
            }

            /* Thân chat */
            .chat-body {
                background-color: #f7f7f7;
                padding: 15px;
                flex: 1;
                overflow-y: auto;
                scrollbar-width: thin;
            }

            /* Tin nhắn dạng bong bóng (Bubbles) */
            .message {
                padding: 10px 15px;
                border-radius: 18px;
                margin-bottom: 10px;
                font-size: 14px;
                line-height: 1.4;
                box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            }
            .message.bot {
                background: white;
                color: #333;
                border-bottom-left-radius: 2px;
                align-self: flex-start;
            }
            .message.user {
                background: #dc3545;
                color: white;
                border-bottom-right-radius: 2px;
                align-self: flex-end;
            }

            /* Ô nhập liệu */
            .chat-footer {
                padding: 12px;
                background: white;
            }
            .chat-input-wrapper {
                background: #f0f2f5;
                border-radius: 20px;
                padding: 5px 15px;
            }
            #user-input {
                background: transparent;
                border: none;
                box-shadow: none;
            }
            #user-input:focus { outline: none; }
        </style>
    </head>
    
    <body>
        <c:import url="/WEB-INF/inc/navbar.jsp" />
        <c:import url="/WEB-INF/inc/jumbotron.jsp" />
        
        <div id="chat-wrapper">
            <div id="chat-button" onclick="toggleChat()" class="btn btn-danger rounded-circle shadow-lg">
                <i class="fa-solid fa-comment-dots fa-2xl"></i>
                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-primary border border-light">1</span>
            </div>

            <div id="chat-window" class="shadow-lg border">
                <div class="chat-header d-flex justify-content-between align-items-center">
                    <div class="d-flex align-items-center">
                        <div class="position-relative me-2">
                            <img src="https://ui-avatars.com/api/?name=An+Tam&background=fff&color=dc3545" class="rounded-circle" width="35">
                            <span class="position-absolute bottom-0 end-0 p-1 bg-success border border-light rounded-circle"></span>
                        </div>
                        <div>
                            <strong class="d-block" style="line-height: 1.2;">Hỗ trợ An Tâm</strong>
                            <small class="text-white-50">Đang trực tuyến</small>
                        </div>
                    </div>
                    <button onclick="toggleChat()" class="btn-close btn-close-white"></button>
                </div>

                <div class="chat-body d-flex flex-column" id="chat-content">
                    <div class="message bot">
                        Chào bạn! 👋 Xe Máy An Tâm có thể giúp gì cho bạn không?
                    </div>
                </div>

                <div class="chat-footer">
                    <div class="input-group chat-input-wrapper">
                        <input type="text" id="user-input" class="form-control" placeholder="Viết tin nhắn...">
                        <button class="btn text-danger" onclick="sendMessage()">
                            <i class="fa-solid fa-paper-plane fa-lg"></i>
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <div class="container mt-4">
            <div class="row">
                <div class="col-md-3">
                    <div class="list-group shadow-sm">
                        <a href="home" class="list-group-item list-group-item-action ${(id_category == null || id_category == 0) ? 'active bg-danger border-danger' : ''}">
                            Tất cả hãng xe
                        </a>
                        <c:forEach items="${listCategory}" var="c">
                            <a href="home?id_category=${c.id}" 
                               class="list-group-item list-group-item-action ${c.id == id_category ? 'active bg-danger border-danger' : ''}">
                                 ${c.name}
                            </a>
                        </c:forEach>
                    </div>
                </div>

                <div class="col-md-9">
                    <h3 class="mb-3 fw-bold text-uppercase border-bottom pb-2">${title != null ? title : "Sản phẩm nổi bật"}</h3>
                    <div class="row">
                        <c:choose>
                            <c:when test="${not empty listProduct}">
                                <c:forEach items="${listProduct}" var="p">
                                    <div class="col-md-4 mb-4">
                                        <div class="card h-100 card-product border-0 shadow-sm">
                                            <img src="${p.image}" class="card-img-top p-2" alt="${p.name}" style="height: 200px; object-fit: contain;">
                                            <div class="card-body">
                                                <h5 class="card-title fw-bold">${p.name}</h5>
                                                <p class="price mb-2">
                                                    <c:choose>
                                                        <c:when test="${p.price > 0}">
                                                            <fmt:formatNumber value="${p.price * 1000000}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                                        </c:when>
                                                        <c:otherwise>Liên hệ</c:otherwise>
                                                    </c:choose>
                                                </p>
                                                <p class="card-text text-muted small text-truncate-2">${p.description}</p>
                                            </div>
                                            <div class="card-footer bg-white border-0 pb-3">
                                                <a href="addToCart?productId=${p.id}" class="btn btn-danger w-100 shadow-sm">
                                                    <i class="fa-solid fa-cart-plus me-2"></i>Thêm vào giỏ
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="col-12 text-center py-5">
                                    <img src="https://cdn-icons-png.flaticon.com/512/4076/4076432.png" width="100" class="mb-3" style="opacity: 0.5">
                                    <p class="text-muted">Rất tiếc, không tìm thấy mẫu xe nào khớp với lựa chọn của bạn.</p>
                                    <a href="home" class="btn btn-outline-secondary btn-sm">Xem tất cả sản phẩm</a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <c:import url="/WEB-INF/inc/footer.jsp" />

        <script>
            function toggleChat() {
                const chatWindow = document.getElementById('chat-window');
                chatWindow.classList.toggle('show-chat');
                if(chatWindow.classList.contains('show-chat')) {
                    const content = document.getElementById('chat-content');
                    content.scrollTop = content.scrollHeight;
                }
            }

            function sendMessage() {
                const input = document.getElementById('user-input');
                const content = document.getElementById('chat-content');
                const messageText = input.value.trim();
                
                if (messageText !== "") {
                    // Tin nhắn User
                    const userMsgHtml = `<div class="message user align-self-end">\${messageText}</div>`;
                    content.insertAdjacentHTML('beforeend', userMsgHtml);
                    input.value = ""; 
                    content.scrollTop = content.scrollHeight; 
                    
                    // Bot trả lời tự động
                    setTimeout(() => {
                        const botMsgHtml = `
                            <div class="message bot align-self-start">
                                Cảm ơn bạn đã quan tâm! Để được hỗ trợ nhanh nhất, bạn vui lòng để lại số điện thoại hoặc gọi Hotline: <strong>0899918830</strong>.
                            </div>`;
                        content.insertAdjacentHTML('beforeend', botMsgHtml);
                        content.scrollTop = content.scrollHeight;
                    }, 800);
                }
            }

            document.getElementById('user-input').addEventListener("keypress", (e) => {
                if (e.key === "Enter") sendMessage();
            });
        </script>
    </body>
</html>