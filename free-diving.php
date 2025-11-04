<?php 
include "includes/components.php"; 
include "includes/db.php"; 
renderHeader("Freediving Courses - The Dive Village");  
?>

<body class="courses-body overlay">

  <div class="caro1">
    <div class="carousel" data-card-width="30vw" 
         data-card-height="45vh" 
         data-radius="25vw"
         data-bg-offset="0.2vw">

        <?php
        // Fetch all Freediving courses
        $stmt = $pdo->prepare("SELECT * FROM courses WHERE category = 'Free Dive' ORDER BY id ASC");
        $stmt->execute();
        $courses = $stmt->fetchAll();

        $i = 1;
        foreach ($courses as $course): ?>
            <!-- Card <?php echo $i; ?> -->
            <div class="card c<?php echo $i; ?>">
                <video class="videol" autoplay muted loop playsinline>
                    <source src="<?php echo htmlspecialchars($course['banner']); ?>" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
                <p><?php echo htmlspecialchars($course['title']); ?></p>
                <span><?php echo htmlspecialchars($course['short_desc']); ?></span>
                <a href="coursedetails.php?id=<?php echo htmlspecialchars($course['slug']); ?>" class="btn btn-primary">Explore</a>
            </div>
            <div class="cardb cb<?php echo $i; ?>"></div>
        <?php 
        $i++;
        endforeach; 
        ?>

    </div>
  </div>

  <?php renderFooter(); ?>
</body>
</html>
