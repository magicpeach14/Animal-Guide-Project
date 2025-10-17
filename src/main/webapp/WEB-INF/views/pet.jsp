<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Pet Animals</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)), 
                            url('https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2043&q=80') no-repeat center center fixed;
                background-size: cover;
                color: #fff;
                min-height: 100vh;
                margin: 0;
                padding: 20px;
                display: flex;
                align-items: center;
            }
            
            .container {
                max-width: 1200px;
            }
            
            .main-title {
                font-family: 'Quicksand', sans-serif;
                font-size: 4rem;
                font-weight: 700;
                margin-bottom: 1rem;
                text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
                background: linear-gradient(to right, #ffd89b, #19547b);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                animation: fadeInDown 1.2s ease-out;
            }
            
            .subtitle {
                font-size: 1.5rem;
                margin-bottom: 3rem;
                color: rgba(255, 255, 255, 0.9);
                animation: fadeIn 1.5s ease-out;
                font-weight: 300;
            }
            
            .animals-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 30px;
                max-width: 1000px;
                margin: 0 auto;
            }
            
            .animal-card {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(12px);
                border-radius: 20px;
                padding: 30px 20px;
                text-align: center;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                border: 1px solid rgba(255, 255, 255, 0.15);
                transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                animation: fadeInUp 0.8s ease-out;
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
                background: linear-gradient(135deg, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 100%);
                z-index: 1;
            }
            
            .animal-card:hover {
                transform: translateY(-15px) scale(1.05);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
                background: rgba(255, 255, 255, 0.2);
            }
            
            .animal-card:nth-child(1) {
                animation-delay: 0.2s;
            }
            
            .animal-card:nth-child(2) {
                animation-delay: 0.4s;
            }
            
            .animal-card:nth-child(3) {
                animation-delay: 0.6s;
            }
            
            .animal-card:nth-child(4) {
                animation-delay: 0.8s;
            }
            
            .animal-icon {
                font-size: 4.5rem;
                margin-bottom: 20px;
                display: block;
                transition: all 0.5s ease;
                position: relative;
                z-index: 2;
                filter: drop-shadow(2px 2px 4px rgba(0,0,0,0.3));
            }
            
            .animal-card:hover .animal-icon {
                transform: rotate(10deg) scale(1.2);
            }
            
            .cow-icon {
                color: #8B4513;
            }
            
            .dog-icon {
                color: #DEB887;
            }
            
            .cat-icon {
                color: #FFA500;
            }
            
            .rabbit-icon {
                color: #F5F5F5;
            }
            
            .animal-link {
                display: inline-block;
                text-decoration: none;
                color: white;
                font-size: 1.8rem;
                font-weight: 600;
                padding: 12px 35px;
                border-radius: 50px;
                transition: all 0.4s ease;
                position: relative;
                overflow: hidden;
                z-index: 2;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.3);
                background: rgba(255, 255, 255, 0.15);
                border: 2px solid rgba(255, 255, 255, 0.3);
                backdrop-filter: blur(5px);
            }
            
            .animal-link:before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
                transition: left 0.7s ease;
            }
            
            .animal-link:hover:before {
                left: 100%;
            }
            
            .animal-link:hover {
                transform: translateY(-3px);
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
                background: rgba(255, 255, 255, 0.25);
                border-color: rgba(255, 255, 255, 0.5);
            }
            
            .animal-name {
                font-size: 1.1rem;
                margin-top: 15px;
                color: rgba(255, 255, 255, 0.9);
                font-weight: 400;
                position: relative;
                z-index: 2;
            }
            
            /* Animations */
            @keyframes fadeInDown {
                from {
                    opacity: 0;
                    transform: translateY(-50px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(50px);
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
            
            /* Responsive adjustments */
            @media (max-width: 768px) {
                .main-title {
                    font-size: 2.8rem;
                }
                
                .subtitle {
                    font-size: 1.2rem;
                }
                
                .animals-grid {
                    grid-template-columns: repeat(2, 1fr);
                    gap: 20px;
                }
                
                .animal-card {
                    padding: 20px 15px;
                }
                
                .animal-icon {
                    font-size: 3.5rem;
                }
                
                .animal-link {
                    font-size: 1.5rem;
                    padding: 10px 25px;
                }
            }
            
            @media (max-width: 480px) {
                .animals-grid {
                    grid-template-columns: 1fr;
                }
                
                .main-title {
                    font-size: 2.2rem;
                }
            }
        </style>
    </head>
    <body>
        <div class="container text-center">
            <h1 class="main-title">Welcome to Animal Guide</h1>
            <h2 class="subtitle">Pet Animals</h2>
            
            <div class="animals-grid">
                <div class="animal-card">
                    <i class="fas fa-cow animal-icon cow-icon"></i>
                    <a href='cow' class="animal-link">Cow</a>
                    <p class="animal-name">Gentle farm companion</p>
                </div>
                
                <div class="animal-card">
                    <i class="fas fa-dog animal-icon dog-icon"></i>
                    <a href='dog' class="animal-link">Dog</a>
                    <p class="animal-name">Loyal best friend</p>
                </div>
                
                <div class="animal-card">
                    <i class="fas fa-cat animal-icon cat-icon"></i>
                    <a href='cat' class="animal-link">Cat</a>
                    <p class="animal-name">Independent companion</p>
                </div>
                
                <div class="animal-card">
                    <i class="fas fa-paw animal-icon rabbit-icon"></i>
                    <a href='rab' class="animal-link">Rabbit</a>
                    <p class="animal-name">Gentle hopper</p>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS Bundle -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>