<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Animal Guide</title>
        
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        
        <!-- Custom CSS -->
        <style>
            body {
                background: linear-gradient(135deg, #1a2a6c, #b21f1f, #fdbb2d);
                background-size: 400% 400%;
                animation: gradientBG 15s ease infinite;
                color: #333;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                min-height: 100vh;
                padding-bottom: 2rem;
            }
            
            @keyframes gradientBG {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }
            
            .main-container {
                background-color: rgba(255, 255, 255, 0.92);
                border-radius: 15px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                margin-top: 2rem;
                padding: 2rem;
                transition: all 0.5s ease;
            }
            
            .main-container:hover {
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.4);
                transform: translateY(-5px);
            }
            
            .page-title {
                color: #2c3e50;
                font-weight: 700;
                margin-bottom: 1.5rem;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
                animation: fadeInDown 1s ease;
            }
            
            .cheetah-description {
                max-width: 800px;
                margin: 0 auto 2.5rem;
                font-size: 1.2rem;
                line-height: 1.7;
                color: #444;
                padding: 1.5rem;
                background: rgba(255, 255, 255, 0.7);
                border-radius: 10px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                transition: all 0.4s ease;
                animation: fadeIn 1.5s ease;
                position: relative;
                overflow: hidden;
            }
            
            .cheetah-description::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 5px;
                height: 100%;
                background: linear-gradient(to bottom, #3498db, #e74c3c, #f39c12);
            }
            
            .cheetah-description:hover {
                background: rgba(255, 255, 255, 0.9);
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            }
            
            .animal-links {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 1.5rem;
                animation: fadeInUp 1s ease;
            }
            
            .animal-link {
                display: inline-block;
                padding: 12px 25px;
                background: linear-gradient(45deg, #3498db, #2980b9);
                color: white;
                text-decoration: none;
                border-radius: 50px;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
                transition: all 0.4s ease;
                position: relative;
                overflow: hidden;
            }
            
            .animal-link::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
                transition: all 0.6s;
            }
            
            .animal-link:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.3);
                background: linear-gradient(45deg, #2980b9, #3498db);
            }
            
            .animal-link:hover::before {
                left: 100%;
            }
            
            .animal-link:nth-child(2) {
                background: linear-gradient(45deg, #e74c3c, #c0392b);
            }
            
            .animal-link:nth-child(2):hover {
                background: linear-gradient(45deg, #c0392b, #e74c3c);
            }
            
            .animal-link:nth-child(3) {
                background: linear-gradient(45deg, #9b59b6, #8e44ad);
            }
            
            .animal-link:nth-child(3):hover {
                background: linear-gradient(45deg, #8e44ad, #9b59b6);
            }
            
            .animal-link:nth-child(4) {
                background: linear-gradient(45deg, #f39c12, #e67e22);
            }
            
            .animal-link:nth-child(4):hover {
                background: linear-gradient(45deg, #e67e22, #f39c12);
            }
            
            /* Animations */
            @keyframes fadeIn {
                from { opacity: 0; }
                to { opacity: 1; }
            }
            
            @keyframes fadeInDown {
                from {
                    opacity: 0;
                    transform: translateY(-30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            @media (max-width: 768px) {
                .animal-links {
                    flex-direction: column;
                    align-items: center;
                }
                
                .animal-link {
                    width: 80%;
                    text-align: center;
                }
            }
        </style>
    </head>
    <body>
        <div class="container main-container">
            <h1 class="text-center page-title">Welcome to Animal Guide</h1>
            
            <div class="cheetah-description">
                <p>The cheetah is a large cat and the fastest land animal. It has a tawny to creamy white or pale buff fur that is marked with evenly spaced, solid black spots. The head is small and rounded, with a short snout and black tear-like facial streaks.</p>
            </div>
            
            <div class="animal-links">
                <a href='tiger' class="animal-link">Tiger</a>
                <a href='lion' class="animal-link">Lion</a>
                <a href='wolf' class="animal-link">Wolf</a>
                <a href='cheetah' class="animal-link">Cheetah</a>
            </div>
        </div>
        
        <!-- Bootstrap JS Bundle -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>