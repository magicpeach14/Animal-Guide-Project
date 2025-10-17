<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Animate.css for animations -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">
        <style>
            :root {
                --primary: #4b6cb7;
                --secondary: #182848;
                --accent: #ff6b6b;
                --light: #f8f9fa;
                --dark: #2c3e50;
            }
            
            body {
                background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                min-height: 100vh;
                padding-bottom: 2rem;
                overflow-x: hidden;
            }
            
            .header-container {
                background: linear-gradient(to right, var(--primary), var(--secondary));
                color: white;
                padding: 3rem 0;
                border-radius: 0 0 30px 30px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.15);
                margin-bottom: 3rem;
                position: relative;
                overflow: hidden;
            }
            
            .header-container::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="%23ffffff" fill-opacity="0.1" d="M0,96L48,112C96,128,192,160,288,186.7C384,213,480,235,576,213.3C672,192,768,128,864,128C960,128,1056,192,1152,192C1248,192,1344,128,1392,96L1440,64L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path></svg>');
                background-size: cover;
                background-position: center;
            }
            
            .content-container {
                background-color: white;
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.08);
                padding: 2.5rem;
                margin-bottom: 3rem;
                transition: transform 0.5s ease, box-shadow 0.5s ease;
                position: relative;
                overflow: hidden;
            }
            
            .content-container:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 35px rgba(0,0,0,0.12);
            }
            
            .content-container::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 5px;
                height: 100%;
                background: linear-gradient(to bottom, var(--primary), var(--accent));
                transition: width 0.5s ease;
            }
            
            .content-container:hover::before {
                width: 10px;
            }
            
            .animal-description {
                font-size: 1.1rem;
                line-height: 1.7;
                color: #444;
                text-align: justify;
                transition: all 0.5s ease;
            }
            
            .dog-image {
                border-radius: 15px;
                box-shadow: 0 10px 25px rgba(0,0,0,0.15);
                max-width: 100%;
                height: auto;
                transition: all 0.5s ease;
                filter: brightness(0.95);
            }
            
            .dog-image:hover {
                transform: scale(1.03);
                box-shadow: 0 15px 35px rgba(0,0,0,0.2);
                filter: brightness(1);
            }
            
            .nav-links {
                display: flex;
                justify-content: center;
                flex-wrap: wrap;
                gap: 1.5rem;
                margin-top: 3rem;
            }
            
            .animal-link {
                background: linear-gradient(135deg, var(--primary), var(--secondary));
                color: white;
                padding: 1rem 2rem;
                border-radius: 50px;
                text-decoration: none;
                font-weight: 600;
                transition: all 0.4s ease;
                box-shadow: 0 6px 15px rgba(0,0,0,0.1);
                position: relative;
                overflow: hidden;
                display: flex;
                flex-direction: column;
                align-items: center;
                min-width: 140px;
            }
            
            .animal-link::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
                transition: left 0.7s ease;
            }
            
            .animal-link:hover {
                transform: translateY(-8px) scale(1.05);
                box-shadow: 0 12px 25px rgba(0,0,0,0.2);
                color: white;
            }
            
            .animal-link:hover::before {
                left: 100%;
            }
            
            .animal-icon {
                font-size: 2rem;
                margin-bottom: 0.5rem;
                transition: transform 0.5s ease;
            }
            
            .animal-link:hover .animal-icon {
                transform: scale(1.2) rotate(10deg);
            }
            
            .section-title {
                color: var(--dark);
                border-bottom: 3px solid var(--primary);
                padding-bottom: 0.7rem;
                margin-bottom: 1.8rem;
                position: relative;
                display: inline-block;
            }
            
            .section-title::after {
                content: '';
                position: absolute;
                bottom: -3px;
                left: 0;
                width: 50px;
                height: 3px;
                background: var(--accent);
                transition: width 0.5s ease;
            }
            
            .section-title:hover::after {
                width: 100%;
            }
            
            .feature-card {
                background: white;
                border-radius: 15px;
                box-shadow: 0 8px 20px rgba(0,0,0,0.08);
                padding: 1.5rem;
                height: 100%;
                transition: all 0.5s ease;
                border-top: 4px solid transparent;
                position: relative;
                overflow: hidden;
            }
            
            .feature-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 4px;
                background: linear-gradient(to right, var(--primary), var(--accent));
                transform: scaleX(0);
                transform-origin: left;
                transition: transform 0.5s ease;
            }
            
            .feature-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 30px rgba(0,0,0,0.12);
            }
            
            .feature-card:hover::before {
                transform: scaleX(1);
            }
            
            .feature-icon {
                font-size: 2.5rem;
                color: var(--primary);
                margin-bottom: 1rem;
                transition: all 0.5s ease;
            }
            
            .feature-card:hover .feature-icon {
                transform: scale(1.2) rotate(5deg);
                color: var(--accent);
            }
            
            .pulse {
                animation: pulse 2s infinite;
            }
            
            @keyframes pulse {
                0% { transform: scale(1); }
                50% { transform: scale(1.05); }
                100% { transform: scale(1); }
            }
            
            .floating {
                animation: floating 6s ease-in-out infinite;
            }
            
            @keyframes floating {
                0% { transform: translateY(0px); }
                50% { transform: translateY(-15px); }
                100% { transform: translateY(0px); }
            }
            
            .bounce-in {
                animation: bounceIn 1s ease;
            }
            
            @keyframes bounceIn {
                0% { transform: scale(0.3); opacity: 0; }
                50% { transform: scale(1.05); opacity: 0.9; }
                70% { transform: scale(0.9); }
                100% { transform: scale(1); opacity: 1; }
            }
            
            .fade-in {
                animation: fadeIn 1.5s ease;
            }
            
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            
            .animal-fact {
                background: linear-gradient(135deg, #e3f2fd, #f3e5f5);
                border-left: 5px solid var(--primary);
                padding: 1.5rem;
                border-radius: 10px;
                margin: 2rem 0;
                transition: all 0.5s ease;
            }
            
            .animal-fact:hover {
                transform: translateX(10px);
                box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            }
            
            @media (max-width: 768px) {
                .content-container {
                    padding: 1.5rem;
                }
                
                .nav-links {
                    gap: 1rem;
                }
                
                .animal-link {
                    padding: 0.8rem 1.5rem;
                    min-width: 120px;
                }
            }
        </style>
    </head>
    <body>
        <div class="header-container text-center">
            <div class="container">
                <h1 class="display-4 fw-bold animate__animated animate__fadeInDown">Welcome to Animal Guide</h1>
                <p class="lead animate__animated animate__fadeInUp animate__delay-1s">Discover fascinating facts about our animal friends</p>
            </div>
        </div>
        
        <div class="container">
            <div class="content-container animate__animated animate__fadeIn animate__delay-1s">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h2 class="section-title animate__animated animate__pulse animate__delay-2s">About Dogs</h2>
                        <p class="animal-description">
                            The dog is a domesticated descendant of the gray wolf. Also called the domestic dog, 
                            it was selectively bred from a population of wolves during the Late Pleistocene by 
                            hunter-gatherers. Dogs were the first species to be domesticated over 14,000 years ago, 
                            before the development of agriculture.
                        </p>
                        <p class="animal-description">
                            Dogs have been bred over millennia for various behaviors, sensory capabilities, and 
                            physical attributes. Their long association with humans has led to an ability to thrive 
                            on a starch-rich diet that would be inadequate for other canids.
                        </p>
                        
                        <div class="animal-fact fade-in">
                            <h5 class="fw-bold">🐕 Did You Know?</h5>
                            <p class="mb-0">Dogs' sense of smell is at least 40 times better than humans, and some breeds have up to 300 million olfactory receptors!</p>
                        </div>
                    </div>
                    <div class="col-md-4 text-center">
                        <img src="https://images.unsplash.com/photo-1552053831-71594a27632d?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=662&q=80" 
                             alt="Friendly dog" class="dog-image floating">
                    </div>
                </div>
                
                <div class="nav-links">
                    <a href='cow' class="animal-link bounce-in">
                        <span class="animal-icon">🐄</span>
                        <span>Cow</span>
                    </a>
                    <a href='dog' class="animal-link bounce-in animate__delay-1s">
                        <span class="animal-icon">🐕</span>
                        <span>Dog</span>
                    </a>
                    <a href='cat' class="animal-link bounce-in animate__delay-2s">
                        <span class="animal-icon">🐈</span>
                        <span>Cat</span>
                    </a>
                    <a href='rab' class="animal-link bounce-in animate__delay-3s">
                        <span class="animal-icon">🐇</span>
                        <span>Rabbit</span>
                    </a>
                </div>
            </div>
            
            <div class="row mt-4">
                <div class="col-md-4 mb-4">
                    <div class="feature-card fade-in">
                        <div class="text-center">
                            <div class="feature-icon">👃</div>
                            <h5>Amazing Sense of Smell</h5>
                            <p class="mb-0">Dogs have an incredible sense of smell that helps them detect diseases, find missing people, and even sniff out electronic devices!</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="feature-card fade-in animate__delay-1s">
                        <div class="text-center">
                            <div class="feature-icon">🏃</div>
                            <h5>Varied Physical Abilities</h5>
                            <p class="mb-0">Different dog breeds have unique physical traits - from the speed of greyhounds to the swimming ability of retrievers.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="feature-card fade-in animate__delay-2s">
                        <div class="text-center">
                            <div class="feature-icon">💕</div>
                            <h5>Emotional Intelligence</h5>
                            <p class="mb-0">Dogs can understand human emotions and often form deep bonds with their owners, showing empathy and loyalty.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap Bundle with Popper -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Add scroll animations
            document.addEventListener('DOMContentLoaded', function() {
                // Add animation to elements when they come into view
                const observerOptions = {
                    threshold: 0.1,
                    rootMargin: '0px 0px -50px 0px'
                };
                
                const observer = new IntersectionObserver(function(entries) {
                    entries.forEach(entry => {
                        if (entry.isIntersecting) {
                            entry.target.classList.add('animate__animated', 'animate__fadeInUp');
                            observer.unobserve(entry.target);
                        }
                    });
                }, observerOptions);
                
                // Observe all feature cards
                document.querySelectorAll('.feature-card').forEach(card => {
                    observer.observe(card);
                });
                
                // Add click animation to animal links
                document.querySelectorAll('.animal-link').forEach(link => {
                    link.addEventListener('click', function(e) {
                        // Create ripple effect
                        const ripple = document.createElement('span');
                        const rect = this.getBoundingClientRect();
                        const size = Math.max(rect.width, rect.height);
                        const x = e.clientX - rect.left - size/2;
                        const y = e.clientY - rect.top - size/2;
                        
                        ripple.style.cssText = `
                            position: absolute;
                            border-radius: 50%;
                            background: rgba(255,255,255,0.5);
                            transform: scale(0);
                            animation: ripple 0.6s linear;
                            width: ${size}px;
                            height: ${size}px;
                            top: ${y}px;
                            left: ${x}px;
                        ;
                        
                        this.appendChild(ripple);
                        
                        setTimeout(() => {
                            ripple.remove();
                        }, 600);
                    });
                });
                
                // Add CSS for ripple effect
                const style = document.createElement('style');
                style.textContent = `
                    @keyframes ripple {
                        to {
                            transform: scale(4);
                            opacity: 0;
                        }
                    }
                `;
                document.head.appendChild(style);
            });
        </script>
    </body>
</html>