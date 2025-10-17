<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Animal Guide - Rabbit</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding-bottom: 2rem;
        }
        
        .header {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            color: white;
            padding: 2.5rem 0;
            margin-bottom: 2.5rem;
            border-radius: 0 0 30px 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            position: relative;
            overflow: hidden;
        }
        
        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="%23ffffff" fill-opacity="0.1" d="M0,128L48,144C96,160,192,192,288,186.7C384,181,480,139,576,138.7C672,139,768,181,864,192C960,203,1056,181,1152,165.3C1248,149,1344,139,1392,133.3L1440,128L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path></svg>');
            background-size: cover;
            background-position: center;
        }
        
        .header-content {
            position: relative;
            z-index: 1;
        }
        
        .animal-card {
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            padding: 2.5rem;
            margin-bottom: 2.5rem;
            transition: all 0.4s ease;
            border: none;
            overflow: hidden;
            position: relative;
        }
        
        .animal-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 5px;
            height: 100%;
            background: linear-gradient(to bottom, #6a11cb, #2575fc);
            transition: width 0.4s ease;
        }
        
        .animal-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }
        
        .animal-card:hover::before {
            width: 10px;
        }
        
        .animal-image {
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            max-width: 100%;
            height: auto;
            transition: all 0.5s ease;
            filter: brightness(0.95);
        }
        
        .animal-image:hover {
            transform: scale(1.03);
            filter: brightness(1);
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
        }
        
        .nav-links {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 2.5rem;
        }
        
        .nav-link {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            color: white;
            padding: 14px 30px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.4s ease;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
            position: relative;
            overflow: hidden;
            z-index: 1;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .nav-link::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 0%;
            height: 100%;
            background: linear-gradient(135deg, #2575fc 0%, #6a11cb 100%);
            transition: all 0.4s ease;
            z-index: -1;
        }
        
        .nav-link:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
            color: white;
        }
        
        .nav-link:hover::before {
            width: 100%;
        }
        
        .nav-icon {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
        }
        
        .animal-description {
            font-size: 1.15rem;
            line-height: 1.7;
            color: #444;
            margin-bottom: 1.5rem;
        }
        
        .divider {
            height: 4px;
            background: linear-gradient(to right, transparent, #6a11cb, #2575fc, transparent);
            margin: 2.5rem 0;
            border-radius: 2px;
            position: relative;
            overflow: hidden;
        }
        
        .divider::after {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(to right, transparent, rgba(255,255,255,0.8), transparent);
            animation: shimmer 3s infinite;
        }
        
        @keyframes shimmer {
            0% { left: -100%; }
            100% { left: 100%; }
        }
        
        .footer {
            text-align: center;
            padding: 1.5rem;
            margin-top: 3rem;
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .animal-title {
            color: #2c3e50;
            margin-bottom: 1.5rem;
            position: relative;
            display: inline-block;
            padding-bottom: 10px;
        }
        
        .animal-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 50%;
            height: 3px;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            border-radius: 3px;
        }
        
        .fade-in {
            animation: fadeIn 1.2s ease forwards;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .pulse {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
        
        .content-wrapper {
            opacity: 0;
            animation: fadeIn 1s ease 0.3s forwards;
        }
        
        .animal-facts {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            margin-top: 2rem;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        
        .fact-item {
            display: flex;
            align-items: center;
            margin-bottom: 0.8rem;
        }
        
        .fact-icon {
            width: 30px;
            height: 30px;
            background-color: rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="header text-center">
        <div class="container header-content">
            <h1 class="display-4 fw-bold mb-3 fade-in">Welcome to Animal Guide</h1>
            <p class="lead mb-0 fade-in">Discover fascinating facts about animals from around the world</p>
        </div>
    </div>

    <div class="container content-wrapper">
        <div class="animal-card">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h2 class="animal-title">The Rabbit</h2>
                    <p class="animal-description">
                        Rabbits or bunnies are small mammals in the family Leporidae, which is in the order Lagomorpha. 
                        They are familiar throughout the world as a small herbivore, a prey animal, a domesticated form 
                        of livestock, and a pet, having a widespread effect on ecologies and cultures.
                    </p>
                    <p class="animal-description">
                        With their long ears, fluffy tails, and powerful hind legs, rabbits are known for their ability 
                        to hop and jump at impressive speeds. They are social animals that live in groups and communicate 
                        through a variety of sounds and body language.
                    </p>
                    
                    <div class="animal-facts">
                        <h4 class="mb-3">Fun Facts About Rabbits</h4>
                        <div class="fact-item">
                            <div class="fact-icon">🐇</div>
                            <span>Rabbits can jump up to 3 feet high and 10 feet long</span>
                        </div>
                        <div class="fact-item">
                            <div class="fact-icon">👀</div>
                            <span>They have nearly 360-degree vision</span>
                        </div>
                        <div class="fact-item">
                            <div class="fact-icon">🦷</div>
                            <span>Rabbit teeth never stop growing</span>
                        </div>
                        <div class="fact-item">
                            <div class="fact-icon">🏠</div>
                            <span>They live in complex underground burrow systems called warrens</span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 text-center">
                    <img src="https://images.unsplash.com/photo-1585110396000-c9ffd4e4b308?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" 
                         alt="Rabbit" class="animal-image img-fluid pulse">
                </div>
            </div>
        </div>

        <div class="divider"></div>

        <h3 class="text-center mb-4">Explore Other Animals</h3>
        <div class="nav-links">
            <a href='cow' class="nav-link">
                <div class="nav-icon">🐄</div>
                Cow
            </a>
            <a href='dog' class="nav-link">
                <div class="nav-icon">🐕</div>
                Dog
            </a>
            <a href='cat' class="nav-link">
                <div class="nav-icon">🐈</div>
                Cat
            </a>
            <a href='rab' class="nav-link">
                <div class="nav-icon">🐇</div>
                Rabbit
            </a>
        </div>
    </div>

    <div class="footer">
        <div class="container">
            <p>Animal Guide &copy; 2023 | Learn about the wonderful world of animals</p>
        </div>
    </div>

    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>