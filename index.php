<?php 
include "includes/components.php"; 
renderHeader("Home Page"); 
?>

<div class="hero-section">
    <div class="container mt-5">
        <video autoplay muted loop id="bg-video">
            <source src="assets/bg-video.mp4" type="video/mp4">
        </video>
    </div>

    <div class="heroLogo">
        <img src="assets/tdvw.svg" alt="Company Logo">
        <a href="thedivevillagecourses.php" class="scuba-button">Explore Under The Sea</a>
    </div>
</div>

<?php 

renderFooter(); 
?>
