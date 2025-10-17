<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cow Information</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(rgba(255, 255, 255, 0.9), rgba(255, 255, 255, 0.9)), 
                            url('https://images.unsplash.com/photo-1545468800-85cc9bc6ecf7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2055&q=80') no-repeat center center fixed;
                background-size: cover;
                color: #333;
                min-height: 100vh;
                margin: 0;
                padding: 20px;
            }
            
            .container {
                max-width: 1200px;
                background: rgba(255, 255, 255, 0.95);
                border-radius: 25px;
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.1);
                padding: 40px;
                margin: 30px auto;
                backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.3);
                animation: fadeIn 1.2s ease-out;
            }
            
            .main-title {
                font-family: 'Quicksand', sans-serif;
                font-size: 3.5rem;
                font-weight: 700;
                margin-bottom: 2rem;
                text-align: center;
                background: linear-gradient(135deg, #8B4513, #D2691E, #8B4513);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-size: 200% auto;
                animation: gradientShift 4s ease-in-out infinite, fadeInDown 1s ease-out;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
            }
            
            .content-wrapper {
                display: flex;
                align-items: flex-start;
                gap: 40px;
                margin-bottom: 3rem;
                animation: slideInUp 1s ease-out 0.3s both;
            }
            
            .cow-image {
                flex: 0 0 400px;
                border-radius: 20px;
                overflow: hidden;
                box-shadow: 0 15px 35px rgba(139, 69, 19, 0.3);
                transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                position: relative;
            }
            
            .cow-image:hover {
                transform: translateY(-10px) scale(1.02);
                box-shadow: 0 25px 50px rgba(139, 69, 19, 0.4);
            }
            
            .cow-image img {
                width: 100%;
                height: 300px;
                object-fit: cover;
                display: block;
                transition: transform 0.7s ease;
            }
            
            .cow-image:hover img {
                transform: scale(1.1);
            }
            
            .description {
                flex: 1;
                padding: 20px 0;
            }
            
            .description-text {
                font-size: 1.3rem;
                line-height: 1.8;
                color: #5a4a3a;
                text-align: justify;
                margin-bottom: 0;
                font-weight: 400;
                animation: fadeIn 1.5s ease-out 0.6s both;
                position: relative;
                padding-left: 20px;
                border-left: 4px solid #8B4513;
            }
            
            .other-animals {
                text-align: center;
                margin-top: 3rem;
                animation: fadeIn 1s ease-out 0.9s both;
            }
            
            .section-title {
                font-family: 'Quicksand', sans-serif;
                font-size: 2.2rem;
                font-weight: 600;
                margin-bottom: 2rem;
                color: #8B4513;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.1);
            }
            
            .animals-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 25px;
                max-width: 1000px;
                margin: 0 auto;
            }
            
            .animal-card {
                background: linear-gradient(135deg, #f8f4f0, #e8dfd6);
                border-radius: 20px;
                padding: 0;
                text-align: center;
                box-shadow: 0 10px 25px rgba(139, 69, 19, 0.15);
                border: 2px solid rgba(139, 69, 19, 0.1);
                transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                animation: fadeInUp 0.8s ease-out both;
                position: relative;
                overflow: hidden;
            }
            
            .animal-card:before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(135deg, rgba(139, 69, 19, 0.05) 0%, rgba(210, 105, 30, 0.02) 100%);
                z-index: 1;
                opacity: 0;
                transition: opacity 0.4s ease;
            }
            
            .animal-card:hover:before {
                opacity: 1;
            }
            
            .animal-card:hover {
                transform: translateY(-12px) scale(1.05);
                box-shadow: 0 20px 40px rgba(139, 69, 19, 0.25);
                border-color: rgba(139, 69, 19, 0.3);
                background: linear-gradient(135deg, #f8f4f0, #e0d4c8);
            }
            
            .animal-card:nth-child(1) {
                animation-delay: 1.1s;
            }
            
            .animal-card:nth-child(2) {
                animation-delay: 1.3s;
            }
            
            .animal-card:nth-child(3) {
                animation-delay: 1.5s;
            }
            
            .animal-card:nth-child(4) {
                animation-delay: 1.7s;
            }
            
            .animal-image {
                width: 100%;
                height: 160px;
                object-fit: cover;
                border-bottom: 2px solid rgba(139, 69, 19, 0.1);
                transition: transform 0.5s ease;
            }
            
            .animal-card:hover .animal-image {
                transform: scale(1.1);
            }
            
            .animal-content {
                padding: 20px 15px;
            }
            
            .animal-link {
                display: inline-block;
                text-decoration: none;
                color: #8B4513;
                font-size: 1.5rem;
                font-weight: 600;
                padding: 10px 25px;
                border-radius: 50px;
                transition: all 0.4s ease;
                position: relative;
                overflow: hidden;
                z-index: 2;
                background: rgba(139, 69, 19, 0.1);
                border: 2px solid rgba(139, 69, 19, 0.2);
            }
            
            .animal-link:before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(139, 69, 19, 0.15), transparent);
                transition: left 0.7s ease;
            }
            
            .animal-link:hover:before {
                left: 100%;
            }
            
            .animal-link:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(139, 69, 19, 0.2);
                background: rgba(139, 69, 19, 0.15);
                border-color: rgba(139, 69, 19, 0.4);
                color: #5a2d0c;
            }
            
            /* Animations */
            @keyframes fadeInDown {
                from {
                    opacity: 0;
                    transform: translateY(-40px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(40px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @keyframes fadeIn {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }
            
            @keyframes slideInUp {
                from {
                    opacity: 0;
                    transform: translateY(60px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @keyframes gradientShift {
                0%, 100% {
                    background-position: 0% 50%;
                }
                50% {
                    background-position: 100% 50%;
                }
            }
            
            /* Floating animation for cards */
            @keyframes float {
                0%, 100% {
                    transform: translateY(0);
                }
                50% {
                    transform: translateY(-8px);
                }
            }
            
            .animal-card {
                animation: float 5s ease-in-out infinite;
            }
            
            .animal-card:nth-child(1) {
                animation-delay: 0s;
            }
            
            .animal-card:nth-child(2) {
                animation-delay: 1.25s;
            }
            
            .animal-card:nth-child(3) {
                animation-delay: 2.5s;
            }
            
            .animal-card:nth-child(4) {
                animation-delay: 3.75s;
            }
            
            /* Responsive adjustments */
            @media (max-width: 992px) {
                .content-wrapper {
                    flex-direction: column;
                    text-align: center;
                }
                
                .cow-image {
                    flex: none;
                    width: 100%;
                    max-width: 500px;
                    margin: 0 auto;
                }
                
                .description-text {
                    padding-left: 0;
                    border-left: none;
                    border-top: 4px solid #8B4513;
                    padding-top: 20px;
                }
            }
            
            @media (max-width: 768px) {
                .main-title {
                    font-size: 2.8rem;
                }
                
                .section-title {
                    font-size: 1.8rem;
                }
                
                .description-text {
                    font-size: 1.1rem;
                }
                
                .animals-grid {
                    grid-template-columns: repeat(2, 1fr);
                    gap: 20px;
                }
                
                .animal-content {
                    padding: 15px 10px;
                }
                
                .animal-link {
                    font-size: 1.3rem;
                    padding: 8px 20px;
                }
                
                .animal-image {
                    height: 140px;
                }
            }
            
            @media (max-width: 480px) {
                .animals-grid {
                    grid-template-columns: 1fr;
                }
                
                .main-title {
                    font-size: 2.2rem;
                }
                
                .container {
                    padding: 25px 20px;
                }
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1 class="main-title">Welcome to Animal Guide</h1>
            
            <div class="content-wrapper">
                <div class="cow-image">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7uLXATyFuovuGrNlDAJ_yvzyt8moC8jMQzw&s" alt="Indian Cow">
                </div>
                
                <div class="description">
                    <p class="description-text">
                        An "Indian cow" refers to the Bos-indicus, also known as zebu, or humped cattle, a type of domestic cattle originating in South Asia. There are many indigenous breeds in India, with notable examples being the Sahiwal, which are known for milk production, and the Kankrej and Ongole, used for farming work. These breeds are well-adapted to hot climates due to their characteristic hump, large dewlap, and specialized skin.
                    </p>
                </div>
            </div>
            
            <div class="other-animals">
                <h2 class="section-title">Explore Other Animals</h2>
                <div class="animals-grid">
                    <div class="animal-card">
                        <img src="https://images.unsplash.com/photo-1535435734705-4f0f32e27c83?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2072&q=80" alt="Cow" class="animal-image">
                        <div class="animal-content">
                            <a href='cow' class="animal-link">Cow</a>
                        </div>
                    </div>
                    
                    <div class="animal-card">
                        <img src="https://images.unsplash.com/photo-1552053831-71594a27632d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2062&q=80" alt="Dog" class="animal-image">
                        <div class="animal-content">
                            <a href='dog' class="animal-link">Dog</a>
                        </div>
                    </div>
                    
                    <div class="animal-card">
                        <img src="https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2043&q=80" alt="Cat" class="animal-image">
                        <div class="animal-content">
                            <a href='cat' class="animal-link">Cat</a>
                        </div>
                    </div>
                    
                    <div class="animal-card">
                        <img src="https://images.unsplash.com/photo-1585110396000-c9ffd4e4b308?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Rabbit" class="animal-image">
                        <div class="animal-content">
                            <a href='rab' class="animal-link">Rabbit</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS Bundle -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>