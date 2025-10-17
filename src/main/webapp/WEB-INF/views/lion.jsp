<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Animal Guide - Lion</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            /* Custom CSS with animations */
            body {
                background: linear-gradient(135deg, #f5af19, #f12711);
                min-height: 100vh;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0;
                padding: 20px;
                animation: gradientShift 10s ease infinite;
                background-size: 200% 200%;
            }
            
            @keyframes gradientShift {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }
            
            .main-container {
                background: rgba(255, 255, 255, 0.92);
                border-radius: 20px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
                margin: 30px auto;
                padding: 40px;
                max-width: 1200px;
                backdrop-filter: blur(10px);
                transform: translateY(30px);
                opacity: 0;
                animation: fadeInUp 1.2s ease forwards;
            }
            
            @keyframes fadeInUp {
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            .page-title {
                color: #c44512;
                font-weight: 800;
                margin-bottom: 30px;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
                position: relative;
                display: inline-block;
                padding-bottom: 15px;
                animation: titlePulse 3s ease-in-out infinite;
            }
            
            @keyframes titlePulse {
                0%, 100% { transform: scale(1); }
                50% { transform: scale(1.03); }
            }
            
            .page-title:after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 150px;
                height: 4px;
                background: linear-gradient(to right, #f5af19, #c44512);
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
                color: #333;
                font-size: 1.2rem;
                line-height: 1.7;
                text-align: justify;
                padding: 25px;
                background: rgba(255, 248, 225, 0.7);
                border-radius: 15px;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
                transition: all 0.5s ease;
                transform: translateX(-30px);
                opacity: 0;
                animation: slideInLeft 1s ease 0.5s forwards;
                border-left: 5px solid #f5af19;
            }
            
            @keyframes slideInLeft {
                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }
            
            .animal-text:hover {
                transform: translateY(-8px);
                box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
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
                background: linear-gradient(45deg, rgba(245, 175, 25, 0.2), rgba(196, 69, 18, 0.2));
                opacity: 0;
                transition: opacity 0.5s ease;
                z-index: 1;
            }
            
            .animal-image:hover:before {
                opacity: 1;
            }
            
            .animal-image:hover {
                transform: scale(1.05) rotate(1deg);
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
                background: linear-gradient(45deg, #f5af19, #c44512);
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
            .nav-link:nth-child(2) { 
                animation-delay: 1s; 
                background: linear-gradient(45deg, #c44512, #8b2c0c);
                transform: scale(1.05);
            }
            .nav-link:nth-child(3) { animation-delay: 1.2s; }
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
                box-shadow: 0 12px 25px rgba(0, 0, 0, 0.3);
                color: white;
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
            
            /* Lion icon decoration */
            .lion-icon {
                display: inline-block;
                margin: 0 10px;
                animation: bounce 2s infinite;
            }
            
            @keyframes bounce {
                0%, 100% { transform: translateY(0); }
                50% { transform: translateY(-10px); }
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
        <div class="main-container">
            <center>
                <h1 class="page-title">Welcome to Animal Guide</h1>
                
                <div class="content-section">
                    <div class="animal-text">
                        <h2 style="color: #c44512; margin-bottom: 20px;">About Lions</h2>
                        <p>The lion is a large cat of the genus Panthera, currently found only in Sub-Saharan Africa and India. It has a muscular, broad-chested body; a short, rounded head; round ears; and a dark, hairy tuft at the tip of its tail. It is sexually dimorphic; adult male lions are larger than females and have a prominent mane.</p>
                    </div>
                    <div class="animal-image">
                        <img src="https://images.unsplash.com/photo-1546182990-dffeafbe841d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Lion" class="img-fluid">
                    </div>
                </div>

                <div class="nav-links">
                    <a href='tiger' class="nav-link">Tiger</a>
                    <a href='lion' class="nav-link">Lion</a>
                    <a href='wolf' class="nav-link">Wolf</a>
                    <a href='cheetah' class="nav-link">Cheetah</a>
                </div>
                
                <div class="footer">
                    <p>Explore the amazing world of wildlife with our Animal Guide</p>
                </div>
            </center>
        </div>

        <!-- Bootstrap JS Bundle (for potential future functionality) -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>