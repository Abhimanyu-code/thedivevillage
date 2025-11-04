<?php 
include "includes/components.php"; 
include "includes/db.php"; 
renderHeader("Courses - The Dive Village");  
?>

<body class="courses-body overlay">

  <div class="caro1">
    <div class="carousel" data-card-width="18vw" 
         data-card-height="45vh" 
         data-radius="30vw"
         data-bg-offset="0.2vw"
         data-top="1vh"
         data-speed="30s">
         
             <?php

        
        // Fetch all "Courses" category
        $stmt = $pdo->prepare("SELECT * FROM courses WHERE category = 'Courses' ORDER BY id ASC");
        $stmt->execute();
        $courses = $stmt->fetchAll();

        $i = 1;
        foreach ($courses as $course): ?>
            <!-- Card <?php echo $i; ?> -->
            <div class="card c<?php echo $i; ?>">
                <video class="videol" muted playsinline>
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
