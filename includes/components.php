<?php

function renderHeader($title = "The Dive Village") {
    // Sanitize the title to prevent XSS attacks
    $safeTitle = htmlspecialchars($title, ENT_QUOTES, 'UTF-8');
    
    echo <<<HTML
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>{$safeTitle}</title>

        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Epunda+Slab:wght@400;600;700&display=swap" rel="stylesheet">

        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- Your Custom Styles -->
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
    HTML;
}

function renderFooter() {
    $currentYear = date("Y");
    
    echo <<<HTML
    <footer class="footer bg-dark text-light text-center py-3 mt-5">

        <!-- Hamburger menu (mobile only) -->
        <div class="hamburger" onclick="toggleMenu()">
            <span></span>
            <span></span>
            <span></span>
        </div>

        <!-- Navbar inside footer -->
        <div class="dive-navbar" id="footerNav">
            <button onclick="document.location='index.php'" class="nav-btn wave-hover">Home</button>
            <button class="nav-btn wave-hover" data-target="about-card">About</button>
            <button onclick="document.location='thedivevillagecourses.php'" class="nav-btn wave-hover">Courses</button>
            <button class="nav-btn wave-hover" data-target="stays-card">Stays</button>
            <button class="nav-btn wave-hover" data-target="contact-card">Contact</button>
        </div>

        <p class="mb-0 mt-3">&copy; {$currentYear} The Dive Village. All rights reserved.</p>
    </footer>

    <!-- Bootstrap JS Bundle (with Popper) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="script.js"></script>

    <script>
      function toggleMenu() {
        document.getElementById("footerNav").classList.toggle("active");
      }
    </script>
    </body>
    </html>
    HTML;
}


