<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Wild Animals</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.6)), 
                            url('https://images.unsplash.com/photo-1546182990-dffeafbe841d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2059&q=80') no-repeat center center fixed;
                background-size: cover;
                color: #fff;
                min-height: 100vh;
                margin: 0;
                padding: 20px;
                display: flex;
                align-items: center;
                overflow-x: hidden;
            }
            
            .container {
                max-width: 1200px;
            }
            
            .main-title {
                font-family: 'Quicksand', sans-serif;
                font-size: 4.5rem;
                font-weight: 700;
                margin-bottom: 1rem;
                text-shadow: 3px 3px 12px rgba(0, 0, 0, 0.7);
                background: linear-gradient(to right, #ff7e5f, #feb47b, #ff7e5f);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-size: 200% auto;
                animation: gradientShift 3s ease-in-out infinite, fadeInDown 1.2s ease-out;
            }
            
            .subtitle {
                font-size: 1.8rem;
                margin-bottom: 3rem;
                color: rgba(255, 255, 255, 0.9);
                animation: fadeIn 1.5s ease-out 0.5s both;
                font-weight: 300;
                text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.5);
            }
            
            .animals-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 35px;
                max-width: 1100px;
                margin: 0 auto;
            }
            
            .animal-card {
                background: rgba(255, 255, 255, 0.08);
                backdrop-filter: blur(15px);
                border-radius: 25px;
                padding: 35px 25px;
                text-align: center;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
                border: 1px solid rgba(255, 255, 255, 0.12);
                transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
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
                background: linear-gradient(135deg, rgba(255,165,0,0.1) 0%, rgba(255,69,0,0.05) 100%);
                z-index: 1;
                opacity: 0;
                transition: opacity 0.4s ease;
            }
            
            .animal-card:hover:before {
                opacity: 1;
            }
            
            .animal-card:hover {
                transform: translateY(-20px) scale(1.05);
                box-shadow: 0 25px 50px rgba(0, 0, 0, 0.5);
                background: rgba(255, 255, 255, 0.15);
                border-color: rgba(255, 165, 0, 0.3);
            }
            
            .animal-card:nth-child(1) {
                animation-delay: 0.3s;
            }
            
            .animal-card:nth-child(2) {
                animation-delay: 0.5s;
            }
            
            .animal-card:nth-child(3) {
                animation-delay: 0.7s;
            }
            
            .animal-card:nth-child(4) {
                animation-delay: 0.9s;
            }
            
            .animal-icon {
                font-size: 5rem;
                margin-bottom: 25px;
                display: block;
                transition: all 0.6s ease;
                position: relative;
                z-index: 2;
                filter: drop-shadow(3px 3px 6px rgba(0,0,0,0.4));
            }
            
            .animal-card:hover .animal-icon {
                transform: rotate(15deg) scale(1.3);
            }
            
            .tiger-icon {
                color: #FF8C00;
                background: linear-gradient(45deg, #FF4500, #FF8C00);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            
            .lion-icon {
                color: #FFD700;
                background: linear-gradient(45deg, #FFD700, #FFA500);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            
            .wolf-icon {
                color: #708090;
                background: linear-gradient(45deg, #2F4F4F, #708090);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            
            .cheetah-icon {
                color: #DAA520;
                background: linear-gradient(45deg, #DAA520, #F4A460);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            
            .animal-link {
                display: inline-block;
                text-decoration: none;
                color: white;
                font-size: 2rem;
                font-weight: 700;
                padding: 15px 40px;
                border-radius: 50px;
                transition: all 0.5s ease;
                position: relative;
                overflow: hidden;
                z-index: 2;
                text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.4);
                background: rgba(255, 140, 0, 0.25);
                border: 2px solid rgba(255, 165, 0, 0.4);
                backdrop-filter: blur(8px);
            }
            
            .animal-link:before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
                transition: left 0.8s ease;
            }
            
            .animal-link:hover:before {
                left: 100%;
            }
            
            .animal-link:hover {
                transform: translateY(-5px) scale(1.1);
                box-shadow: 0 15px 30px rgba(255, 140, 0, 0.4);
                background: rgba(255, 140, 0, 0.4);
                border-color: rgba(255, 165, 0, 0.7);
                text-shadow: 3px 3px 8px rgba(0, 0, 0, 0.5);
            }
            
            .animal-name {
                font-size: 1.2rem;
                margin-top: 20px;
                color: rgba(255, 255, 255, 0.85);
                font-weight: 400;
                position: relative;
                z-index: 2;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.4);
            }
            
            /* Animations */
            @keyframes fadeInDown {
                from {
                    opacity: 0;
                    transform: translateY(-60px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(60px);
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
            
            @keyframes gradientShift {
                0%, 100% {
                    background-position: 0% 50%;
                }
                50% {
                    background-position: 100% 50%;
                }
            }
            
            .pulse {
                animation: pulse 2s infinite;
            }
            
            @keyframes pulse {
                0% {
                    transform: scale(1);
                }
                50% {
                    transform: scale(1.05);
                }
                100% {
                    transform: scale(1);
                }
            }
            
            /* Floating animation for cards */
            @keyframes float {
                0%, 100% {
                    transform: translateY(0);
                }
                50% {
                    transform: translateY(-10px);
                }
            }
            
            .animal-card {
                animation: float 4s ease-in-out infinite;
            }
            
            .animal-card:nth-child(1) {
                animation-delay: 0s;
            }
            
            .animal-card:nth-child(2) {
                animation-delay: 1s;
            }
            
            .animal-card:nth-child(3) {
                animation-delay: 2s;
            }
            
            .animal-card:nth-child(4) {
                animation-delay: 3s;
            }
            
            /* Responsive adjustments */
            @media (max-width: 768px) {
                .main-title {
                    font-size: 3rem;
                }
                
                .subtitle {
                    font-size: 1.4rem;
                }
                
                .animals-grid {
                    grid-template-columns: repeat(2, 1fr);
                    gap: 25px;
                }
                
                .animal-card {
                    padding: 25px 15px;
                }
                
                .animal-icon {
                    font-size: 4rem;
                }
                
                .animal-link {
                    font-size: 1.6rem;
                    padding: 12px 30px;
                }
            }
            
            @media (max-width: 480px) {
                .animals-grid {
                    grid-template-columns: 1fr;
                }
                
                .main-title {
                    font-size: 2.5rem;
                }
                
                .animal-card {
                    animation: none !important;
                }
                
                .animal-card:hover {
                    animation: float 3s ease-in-out infinite !important;
                }
            }
        </style>
    </head>
    <body>
        <div class="container text-center">
            <h1 class="main-title pulse">Welcome to Animal Guide</h1>
            <h2 class="subtitle">Wild Animals</h2>
            
            <div class="animals-grid">
                <div class="animal-card">
                    <i class="fas fa-paw animal-icon tiger-icon"></i>
                    <a href='tiger' class="animal-link">Tiger</a>
                    <p class="animal-name">Majestic striped predator</p>
                </div>
                
                <div class="animal-card">
                    <i class="fas fa-crown animal-icon lion-icon"></i>
                    <a href='lion' class="animal-link">Lion</a>
                    <p class="animal-name">King of the jungle</p>
                </div>
                
                <div class="animal-card">
                    <i class="fas fa-wolf-pack-battalion animal-icon wolf-icon"></i>
                    <a href='wolf' class="animal-link">Wolf</a>
                    <p class="animal-name">Mysterious pack hunter</p>
                </div>
                
                <div class="animal-card">
                    <i class="fas fa-running animal-icon cheetah-icon"></i>
                    <a href='cheetah' class="animal-link">Cheetah</a>
                    <p class="animal-name">Fastest land animal</p>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS Bundle -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>