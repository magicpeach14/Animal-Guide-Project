<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Animal Guide</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                            url('https://images.unsplash.com/photo-1470115636492-6d2b56f9146d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') no-repeat center center fixed;
                background-size: cover;
                color: #fff;
                min-height: 100vh;
                display: flex;
                align-items: center;
                margin: 0;
                padding: 20px;
            }
            
            .container {
                max-width: 900px;
            }
            
            .main-title {
                font-family: 'Quicksand', sans-serif;
                font-size: 4rem;
                font-weight: 700;
                margin-bottom: 2rem;
                text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
                background: linear-gradient(to right, #ff7e5f, #feb47b);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                animation: fadeInDown 1.2s ease-out;
            }
            
            .card-container {
                display: flex;
                justify-content: center;
                gap: 30px;
                flex-wrap: wrap;
            }
            
            .animal-card {
                background: rgba(255, 255, 255, 0.15);
                backdrop-filter: blur(10px);
                border-radius: 20px;
                padding: 30px;
                width: 280px;
                text-align: center;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                border: 1px solid rgba(255, 255, 255, 0.2);
                transition: all 0.4s ease;
                animation: fadeInUp 1s ease-out;
            }
            
            .animal-card:hover {
                transform: translateY(-15px) scale(1.05);
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
                background: rgba(255, 255, 255, 0.25);
            }
            
            .animal-card.pet-card {
                animation-delay: 0.3s;
            }
            
            .animal-card.wild-card {
                animation-delay: 0.6s;
            }
            
            .animal-icon {
                font-size: 4rem;
                margin-bottom: 20px;
                display: block;
                transition: transform 0.5s ease;
            }
            
            .animal-card:hover .animal-icon {
                transform: rotate(15deg) scale(1.2);
            }
            
            .pet-icon {
                color: #4ECDC4;
            }
            
            .wild-icon {
                color: #FF6B6B;
            }
            
            .animal-link {
                display: inline-block;
                text-decoration: none;
                color: white;
                font-size: 1.8rem;
                font-weight: 600;
                padding: 12px 30px;
                border-radius: 50px;
                transition: all 0.4s ease;
                position: relative;
                overflow: hidden;
                z-index: 1;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.3);
            }
            
            .pet-link {
                background: linear-gradient(45deg, #4ECDC4, #44A08D);
                box-shadow: 0 5px 15px rgba(78, 205, 196, 0.4);
            }
            
            .wild-link {
                background: linear-gradient(45deg, #FF6B6B, #C44D58);
                box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
            }
            
            .animal-link:before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(255, 255, 255, 0.1);
                transform: translateX(-100%);
                transition: transform 0.4s ease;
                z-index: -1;
            }
            
            .animal-link:hover:before {
                transform: translateX(0);
            }
            
            .animal-link:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.4);
            }
            
            .card-title {
                font-size: 1.8rem;
                margin-bottom: 20px;
                font-weight: 600;
                color: #fff;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.3);
            }
            
            .card-description {
                font-size: 1rem;
                margin-bottom: 25px;
                color: rgba(255, 255, 255, 0.8);
                line-height: 1.6;
            }
            
            .footer-text {
                margin-top: 40px;
                font-size: 1rem;
                color: rgba(255, 255, 255, 0.7);
                animation: fadeIn 2s ease-out;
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
                
                .animal-card {
                    width: 100%;
                    max-width: 350px;
                }
                
                .card-container {
                    flex-direction: column;
                    align-items: center;
                }
            }
        </style>
    </head>
    <body>
        <div class="container text-center">
            <h1 class="main-title">Welcome to Animal Guide</h1>
            
            <div class="card-container">
                <div class="animal-card pet-card">
                    <i class="fas fa-paw animal-icon pet-icon"></i>
                    <h2 class="card-title">Pet Animals</h2>
                    <p class="card-description">Discover friendly companions that share our homes and hearts. Learn about dogs, cats, birds, and more.</p>
                    <a href='pet' class="animal-link pet-link">Explore Pets</a>
                </div>
                
                <div class="animal-card wild-card">
                    <i class="fas fa-leaf animal-icon wild-icon"></i>
                    <h2 class="card-title">Wild Animals</h2>
                    <p class="card-description">Journey into the wilderness to encounter majestic creatures in their natural habitats around the world.</p>
                    <a href='wild' class="animal-link wild-link">Explore Wildlife</a>
                </div>
            </div>
            
            <p class="footer-text">Discover the amazing world of animals with our comprehensive guide</p>
        </div>

        <!-- Bootstrap JS Bundle (optional, for any Bootstrap components if added later) -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>