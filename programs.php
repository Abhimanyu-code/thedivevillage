<?php 
include "includes/components.php"; 
include "includes/db.php"; 

renderHeader("Programs - The Dive Village");  

// Fetch all Programs from DB
$stmt = $pdo->prepare("SELECT * FROM courses WHERE category = 'Programs'");
$stmt->execute();
$programs = $stmt->fetchAll();
?>

<body class="courses-body overlay">

  <div class="caro1">
    <div class="carousel" data-card-width="30vw" 
         data-card-height="45vh" 
         data-radius="25vw"
         data-bg-offset="0.2vw">

      <?php foreach ($programs as $index => $course): ?>
        <div class="card c<?php echo $index + 1; ?>">
            <video class="videol" muted playsinline loop>
                <source src="<?php echo htmlspecialchars($course['banner']); ?>" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p><?php echo htmlspecialchars($course['title']); ?></p>

            <?php if (!empty($course['min_age'])): ?>
              <span class="badge"><?php echo $course['min_age']; ?>+ years</span>
            <?php endif; ?>

            <span><?php echo htmlspecialchars($course['short_desc']); ?></span>
            <a href="coursedetails.php?id=<?php echo htmlspecialchars($course['slug']); ?>" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb<?php echo $index + 1; ?>"></div>
      <?php endforeach; ?>

    </div>
  </div>

  <?php renderFooter(); ?>

</body>
</html>
