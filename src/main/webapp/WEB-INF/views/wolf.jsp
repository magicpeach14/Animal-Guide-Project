<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Animal Guide - Wolf</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            /* Custom CSS with animations */
            body {
                background: linear-gradient(135deg, #2c3e50, #4a6572, #34495e);
                min-height: 100vh;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0;
                padding: 20px;
                animation: gradientShift 12s ease infinite;
                background-size: 300% 300%;
            }
            
            @keyframes gradientShift {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }
            
            .main-container {
                background: rgba(255, 255, 255, 0.92);
                border-radius: 20px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.25);
                margin: 30px auto;
                padding: 40px;
                max-width: 1200px;
                backdrop-filter: blur(10px);
                transform: translateY(30px);
                opacity: 0;
                animation: fadeInUp 1.2s ease forwards;
                border: 1px solid rgba(255, 255, 255, 0.3);
            }
            
            @keyframes fadeInUp {
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            .page-title {
                color: #2c3e50;
                font-weight: 800;
                margin-bottom: 30px;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
                position: relative;
                display: inline-block;
                padding-bottom: 15px;
                animation: titleGlow 4s ease-in-out infinite;
            }
            
            @keyframes titleGlow {
                0%, 100% { 
                    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
                }
                50% { 
                    text-shadow: 0 0 15px rgba(52, 152, 219, 0.5), 2px 2px 4px rgba(0, 0, 0, 0.1);
                }
            }
            
            .page-title:after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 150px;
                height: 4px;
                background: linear-gradient(to right, #3498db, #2c3e50);
                border-radius: 2px;
            }
            
            .content-section {
                display: flex;
                align-items: center;
                gap: 40px;
                margin-bottom: 40px;
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .animal-text {
                flex: 1;
                min-width: 300px;
                color: #2c3e50;
                font-size: 1.2rem;
                line-height: 1.7;
                text-align: justify;
                padding: 25px;
                background: rgba(236, 240, 241, 0.7);
                border-radius: 15px;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
                transition: all 0.5s ease;
                transform: translateX(-30px);
                opacity: 0;
                animation: slideInLeft 1s ease 0.5s forwards;
                border-left: 5px solid #3498db;
            }
            
            @keyframes slideInLeft {
                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }
            
            .animal-text:hover {
                transform: translateY(-8px);
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
                background: rgba(236, 240, 241, 0.9);
            }
            
            .animal-image {
                flex: 0 0 auto;
                border-radius: 15px;
                overflow: hidden;
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
                transition: all 0.5s ease;
                transform: translateX(30px);
                opacity: 0;
                animation: slideInRight 1s ease 0.5s forwards;
                position: relative;
            }
            
            @keyframes slideInRight {
                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }
            
            .animal-image:before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(45deg, rgba(52, 152, 219, 0.2), rgba(44, 62, 80, 0.2));
                opacity: 0;
                transition: opacity 0.5s ease;
                z-index: 1;
            }
            
            .animal-image:hover:before {
                opacity: 1;
            }
            
            .animal-image:hover {
                transform: scale(1.05);
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
            }
            
            .animal-image img {
                width: 400px;
                height: 280px;
                object-fit: cover;
                display: block;
                transition: transform 0.5s ease;
            }
            
            .animal-image:hover img {
                transform: scale(1.1);
            }
            
            .nav-links {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 25px;
                margin-top: 40px;
            }
            
            .nav-link {
                background: linear-gradient(45deg, #3498db, #2980b9);
                color: white;
                padding: 20px;
                text-decoration: none;
                border-radius: 12px;
                text-align: center;
                font-weight: 600;
                font-size: 1.3rem;
                transition: all 0.4s ease;
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
                border: none;
                position: relative;
                overflow: hidden;
                opacity: 0;
                transform: translateY(20px);
                animation: fadeInUp 0.8s ease forwards;
            }
            
            .nav-link:nth-child(1) { animation-delay: 0.8s; }
            .nav-link:nth-child(2) { animation-delay: 1s; }
            .nav-link:nth-child(3) { 
                animation-delay: 1.2s; 
                background: linear-gradient(45deg, #2c3e50, #34495e);
                transform: scale(1.05);
            }
            .nav-link:nth-child(4) { animation-delay: 1.4s; }
            
            .nav-link:before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
                transition: 0.5s;
            }
            
            .nav-link:hover:before {
                left: 100%;
            }
            
            .nav-link:hover {
                transform: translateY(-10px) scale(1.08);
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
                color: white;
            }
            
            .moon {
                position: absolute;
                top: 20px;
                right: 20px;
                width: 60px;
                height: 60px;
                background: radial-gradient(circle, #f1c40f, #f39c12);
                border-radius: 50%;
                box-shadow: 0 0 20px #f1c40f;
                animation: moonGlow 4s ease-in-out infinite;
                z-index: 1;
            }
            
            @keyframes moonGlow {
                0%, 100% { box-shadow: 0 0 20px #f1c40f; }
                50% { box-shadow: 0 0 30px #f1c40f, 0 0 40px rgba(241, 196, 15, 0.5); }
            }
            
            .stars {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                pointer-events: none;
                z-index: 0;
            }
            
            .star {
                position: absolute;
                background: white;
                border-radius: 50%;
                animation: twinkle 3s infinite;
            }
            
            @keyframes twinkle {
                0%, 100% { opacity: 0.3; }
                50% { opacity: 1; }
            }
            
            .footer {
                margin-top: 40px;
                text-align: center;
                color: #555;
                font-size: 1rem;
                opacity: 0;
                animation: fadeIn 1s ease 1.6s forwards;
                padding-top: 20px;
                border-top: 1px solid #eee;
            }
            
            @keyframes fadeIn {
                to { opacity: 1; }
            }
            
            /* Wolf paw print decoration */
            .paw-print {
                display: inline-block;
                width: 30px;
                height: 30px;
                margin: 0 10px;
                background: radial-gradient(circle at 15px 10px, #2c3e50 40%, transparent 40%),
                            radial-gradient(circle at 7px 20px, #2c3e50 30%, transparent 30%),
                            radial-gradient(circle at 15px 20px, #2c3e50 30%, transparent 30%),
                            radial-gradient(circle at 23px 20px, #2c3e50 30%, transparent 30%);
                animation: pawPrint 3s infinite;
                opacity: 0.7;
            }
            
            @keyframes pawPrint {
                0%, 100% { transform: scale(1); }
                50% { transform: scale(1.2); }
            }
            
            /* Responsive adjustments */
            @media (max-width: 768px) {
                .content-section {
                    flex-direction: column;
                }
                
                .animal-text, .animal-image {
                    flex: none;
                    width: 100%;
                }
                
                .animal-image img {
                    width: 100%;
                    height: 250px;
                }
                
                .nav-links {
                    grid-template-columns: 1fr 1fr;
                }
                
                .moon {
                    width: 40px;
                    height: 40px;
                    top: 10px;
                    right: 10px;
                }
            }
            
            @media (max-width: 480px) {
                .nav-links {
                    grid-template-columns: 1fr;
                }
                
                .main-container {
                    padding: 20px;
                }
            }
        </style>
    </head>
    <body>
        <div class="stars" id="stars"></div>
        <div class="main-container">
            <div class="moon"></div>
            <center>
                <h1 class="page-title">Welcome to Animal Guide</h1>
                
                <div class="content-section">
                    <div class="animal-text">
                        <h2 style="color: #2c3e50; margin-bottom: 20px;">About Wolves</h2>
                        <p>The wolf, also known as the grey wolf or gray wolf, is a canine native to Eurasia and North America. More than thirty subspecies of Canis lupus have been recognized, including the dog and dingo, though grey wolves, as popularly understood, include only naturally-occurring wild subspecies.</p>
                    </div>
                    <div class="animal-image">
                        <img src="https://images.unsplash.com/photo-1514984879728-be0aff75a6e8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Majestic Wolf" class="img-fluid">
                    </div>
                </div>

                <div class="nav-links">
                    <a href='tiger' class="nav-link">Tiger</a>
                    <a href='lion' class="nav-link">Lion</a>
                    <a href='wolf' class="nav-link">Wolf</a>
                    <a href='cheetah' class="nav-link">Cheetah</a>
                </div>
                
                <div class="footer">
                    <span class="paw-print"></span>
                    <span>Explore the amazing world of wildlife with our Animal Guide</span>
                    <span class="paw-print"></span>
                </div>
            </center>
        </div>

        <!-- Bootstrap JS Bundle (for potential future functionality) -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        
        <!-- Minimal JavaScript only for star generation (not for animations) -->
        <script>
            // Create stars for the background
            document.addEventListener('DOMContentLoaded', function() {
                const starsContainer = document.getElementById('stars');
                const starCount = 50;
                
                for (let i = 0; i < starCount; i++) {
                    const star = document.createElement('div');
                    star.classList.add('star');
                    
                    // Random position
                    star.style.left = Math.random() * 100 + '%';
                    star.style.top = Math.random() * 100 + '%';
                    
                    // Random size
                    const size = Math.random() * 3 + 1;
                    star.style.width = size + 'px';
                    star.style.height = size + 'px';
                    
                    // Random animation delay
                    star.style.animationDelay = Math.random() * 3 + 's';
                    
                    starsContainer.appendChild(star);
                }
            });
        </script>
    </body>
</html>