<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 TransitionAL//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .container {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
                margin-top: 50px;
                margin-bottom: 50px;
                padding: 40px;
                backdrop-filter: blur(10px);
            }
            .main-title {
                color: #2c3e50;
                font-weight: 700;
                margin-bottom: 30px;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
            }
            .animal-content {
                display: flex;
                align-items: center;
                gap: 40px;
                margin-bottom: 40px;
                flex-wrap: wrap;
            }
            .animal-text {
                flex: 1;
                min-width: 300px;
                color: #34495e;
                font-size: 1.1rem;
                line-height: 1.6;
                text-align: justify;
            }
            .animal-image {
                flex: 0 0 auto;
                border-radius: 15px;
                overflow: hidden;
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
                transition: transform 0.3s ease;
            }
            .animal-image:hover {
                transform: scale(1.05);
            }
            .animal-image img {
                width: 300px;
                height: 200px;
                object-fit: cover;
                display: block;
            }
            .nav-links {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 20px;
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
                font-size: 1.2rem;
                transition: all 0.3s ease;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
                border: none;
            }
            .nav-link:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
                color: white;
                background: linear-gradient(45deg, #2980b9, #3498db);
            }
            .nav-link:nth-child(2) {
                background: linear-gradient(45deg, #e74c3c, #c0392b);
            }
            .nav-link:nth-child(2):hover {
                background: linear-gradient(45deg, #c0392b, #e74c3c);
            }
            .nav-link:nth-child(3) {
                background: linear-gradient(45deg, #9b59b6, #8e44ad);
            }
            .nav-link:nth-child(3):hover {
                background: linear-gradient(45deg, #8e44ad, #9b59b6);
            }
            .nav-link:nth-child(4) {
                background: linear-gradient(45deg, #f39c12, #e67e22);
            }
            .nav-link:nth-child(4):hover {
                background: linear-gradient(45deg, #e67e22, #f39c12);
            }
        </style>
    </head>
    <body>
        <div class="container">
            <center>
                <h1 class="main-title display-4">Welcome to Animal Guide</h1>
                
                <div class="animal-content">
                    <div class="animal-text">
                        <h2 class="mb-4" style="color: #e74c3c;">About Tigers</h2>
                        <p>A tiger is the largest species of cat, a powerful and muscular predator with a reddish-orange coat and black stripes that are unique to each individual. They are native to Asia, live in a variety of habitats, and are mostly solitary except for mothers and their cubs. Today, tigers are endangered due to poaching, habitat loss, and competition with humans.</p>
                    </div>
                    <div class="animal-image">
                        <img src="https://images.unsplash.com/photo-1561731216-c3a4d99437d5?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Tiger" class="img-fluid">
                    </div>
                </div>

                <div class="nav-links">
                    <a href='tiger' class="nav-link">Tiger</a>
                    <a href='lion' class="nav-link">Lion</a>
                    <a href='wolf' class="nav-link">Wolf</a>
                    <a href='cheetah' class="nav-link">Cheetah</a>
                </div>
            </center>
        </div>

        <!-- Bootstrap JS Bundle -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>