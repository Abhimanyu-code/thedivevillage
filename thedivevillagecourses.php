<?php 
include "includes/components.php"; 
include "includes/db.php";
renderHeader("Courses The dive village"); 
?>

<body class="courses-body overlay">

<div class="caro1">

    <div class="carousel" data-card-width="35vw" 
         data-card-height="45vh" 
         data-radius="25vw"
         data-bg-offset="0.2vw"
         data-top="5vh">
         
                 <?php
        // Fetch all top-level scuba cards
        $stmt = $pdo->prepare("SELECT * FROM courses WHERE category = 'Top caro' ORDER BY id ASC");
        $stmt->execute();
        $sections = $stmt->fetchAll();

        $i = 1;
        foreach ($sections as $section): ?>
            <!-- Card <?php echo $i; ?> -->
            <div class="card c<?php echo $i; ?>">
                <video class="videol" muted loop playsinline>
                    <source src="<?php echo htmlspecialchars($section['banner']); ?>" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
                <p><?php echo htmlspecialchars($section['title']); ?></p>
                <span><?php echo htmlspecialchars($section['short_desc']); ?></span>
                <a href="<?php echo htmlspecialchars($section['slug']); ?>.php" class="btn btn-primary">Explore</a>
            </div>
            <div class="cardb cb<?php echo $i; ?>"></div>
        <?php 
        $i++;
        endforeach; 
        ?>

    </div>
</div>


    <?php 

    renderFooter(); 
    ?>

</body>

</html>