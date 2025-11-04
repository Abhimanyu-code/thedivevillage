<?php 
include "includes/components.php"; 
include "includes/db.php";
renderHeader("Specialities - The Dive Village");  
?>

<body class="courses-body overlay">

  <div class="caro1">
    <div class="carousel" data-card-width="26vw" 
         data-card-height="45vh" 
         data-radius="25vw"
         data-bg-offset="0.2vw">
        <?php
         // Fetch all "Courses" category
        $stmt = $pdo->prepare("SELECT * FROM courses WHERE category = 'Specialities' ORDER BY id ASC");
        $stmt->execute();
        $courses = $stmt->fetchAll();

        $i = 1;
        ?>

         
        <!-- Card Generator -->
             <?php foreach ($courses as $index => $course): ?>
      <div class="card c<?php echo $index+1; ?>">
        <video class="videol" muted playsinline loop>
            <source src="<?php echo htmlspecialchars($course['banner']); ?>" type="video/mp4">
            Your browser does not support the video tag.
        </video>
        <p><?php echo htmlspecialchars($course['title']); ?></p>
        <span><?php echo htmlspecialchars($course['short_desc']); ?></span>
        <a href="coursedetails.php?id=<?php echo htmlspecialchars($course['slug']); ?>" class="btn btn-primary">Explore</a>
      </div>
      <div class="cardb cb<?php echo $index+1; ?>"></div>
    <?php endforeach; ?>


    </div>
  </div>

  <?php 
  
  renderFooter(); 
  ?>

</body>
</html>
