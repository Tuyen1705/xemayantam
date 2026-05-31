<%-- 
    Document   : header.jsp
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<link href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
    /* Cấu hình chung */
    body { 
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
        background-color: #f4f7f6; 
        color: #333;
    }


    .product-card {
        border: none;
        border-radius: 15px;
        transition: all 0.3s ease;
        background: #fff;
    }
    .product-card:hover { 
        transform: translateY(-10px); 
        box-shadow: 0 12px 24px rgba(0,0,0,0.15); 
    }
    
    .product-card img {
        transition: transform 0.5s;
    }
    .product-card:hover img {
        transform: scale(1.05);
    }

    /* Giá tiền */
    .price { 
        color: #e74c3c; 
        font-weight: 800; 
        font-size: 1.25rem; 
    }

    /* Các nút danh mục (Filter) */
    .btn-category {
        border-radius: 50px;
        padding: 8px 24px;
        font-weight: 600;
        transition: 0.3s;
        border: 2px solid #ddd;
    }
    .btn-category:hover, .btn-category.active {
        background-color: #dc3545;
        color: white;
        border-color: #dc3545;
    }

    /* Card dịch vụ (Services) */
    .service-card {
        border: none;
        border-radius: 15px;
        transition: 0.3s;
    }
    .service-card i {
        margin-bottom: 15px;
    }

    /* Tùy chỉnh thanh cuộn */
    ::-webkit-scrollbar {
        width: 8px;
    }
    ::-webkit-scrollbar-track {
        background: #f1f1f1;
    }
    ::-webkit-scrollbar-thumb {
        background: #888;
        border-radius: 10px;
    }
    ::-webkit-scrollbar-thumb:hover {
        background: #555;
    }
   
    #chat-wrapper { position: fixed; bottom: 30px; right: 30px; z-index: 9999; }
    
    #chat-button {
        width: 60px; height: 60px; background: #dc3545; color: white;
        border-radius: 50%; display: flex; align-items: center; justify-content: center;
        font-size: 24px; cursor: pointer; box-shadow: 0 4px 15px rgba(220, 53, 69, 0.4);
        position: relative; transition: 0.3s;
    }
    #chat-button:hover { transform: scale(1.1); }
    #chat-button .badge { position: absolute; top: 0; right: 0; }

    #chat-window {
        width: 300px; height: 400px; background: white; border-radius: 15px;
        display: none; flex-direction: column; overflow: hidden;
        position: absolute; bottom: 80px; right: 0; animation: slideUp 0.3s ease;
    }

    @keyframes slideUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }

    .chat-header { background: #dc3545; padding: 12px; }
    .online-dot { width: 10px; height: 10px; background: #2ecc71; border-radius: 50%; }
    .chat-body { flex: 1; overflow-y: auto; background: #f8f9fa; font-size: 0.9rem; }
    
    .message { padding: 8px 12px; border-radius: 15px; max-width: 80%; margin-bottom: 10px; }
    .bot { background: #e9ecef; color: #333; align-self: flex-start; }
    .user { background: #dc3545; color: white; align-self: flex-end; margin-left: auto; }

</style>

<title>${title != null ? title : "Xe Máy An Tâm - Cửa hàng xe máy uy tín"}</title>