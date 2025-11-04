<?php 
include "includes/components.php"; 
include "includes/db.php"; 

$slug = $_GET['id'] ?? '';
if (!$slug) {
    die("Course not specified.");
}

$stmt = $pdo->prepare("SELECT * FROM courses WHERE slug = ?");
$stmt->execute([$slug]);
$course = $stmt->fetch();

if (!$course) {
    die("Course not found.");
}

renderHeader($course['title'] . " - The Dive Village"); 
?>

<body class="overlay">

<!-- =======================
     Banner Section
======================= -->
<div class="course-banner position-relative">
  <video autoplay muted loop playsinline class="w-100">
    <source src="<?php echo htmlspecialchars($course['banner'] ?? 'assets/bg-video.mp4'); ?>" type="video/mp4">
    Your browser does not support the video tag.
  </video>
  <div class="banner-overlay d-flex flex-column align-items-center justify-content-center">
    <h1 class="display-3 fw-bold text-white"><?php echo htmlspecialchars($course['title']); ?></h1>
    <?php if (!empty($course['min_age'])): ?>
      <span class="badge bg-info fs-6"><?php echo (int)$course['min_age']; ?>+ years</span>
    <?php endif; ?>
  </div>
</div>



<!-- =======================
     Course Details Section
======================= -->
<div class="container my-5">
  <div class="row justify-content-center">
    <div class="col-lg-10">

      <!-- Course Info Card -->
<!-- Course Info Card -->
<div class="card bg-dark text-light shadow mb-5">
  <div class="card-body">

    <!-- Title -->
    <h2 class="card-title text-info mb-3">
      <?php echo htmlspecialchars($course['short_desc']); ?>
    </h2>

    <!-- Long Description -->
    <p class="card-text lead mb-4">
      <?php echo nl2br(htmlspecialchars($course['long_desc'])); ?>
    </p>

    <!-- Price + Duration -->
    <div class="mb-3">
      <span class="fs-4 fw-bold text-warning">
        ₹<?php echo number_format($course['price']); ?>
      </span>
      <?php if (!empty($course['days_min']) && !empty($course['days_max'])): ?>
        <span class="text-light ms-2">
          (<?php echo $course['days_min']; ?>–<?php echo $course['days_max']; ?> days)
        </span>
      <?php endif; ?>
    </div>

    <!-- Highlights -->
    <?php 
    $highlights = $course['highlights']; 
    $decoded = json_decode($highlights, true); 
    $points = is_array($decoded) ? $decoded : explode('|', $highlights); 
    ?>
    <?php if (!empty($points)): ?>
    <h5 class="text-info mt-3">Highlights</h5>
    <ul class="list-group list-group-flush mb-4">
      <?php foreach ($points as $point): ?>
        <?php if (trim($point) !== ''): ?>
          <li class="list-group-item bg-dark text-light">
            <i class="bi bi-check-circle-fill text-info me-2"></i>
            <?php echo htmlspecialchars($point); ?>
          </li>
        <?php endif; ?>
      <?php endforeach; ?>
    </ul>
    <?php endif; ?>

    <!-- Booking Button -->
    <a href="booking.php?course_id=<?php echo $course['id']; ?>" class="btn btn-lg btn-primary">
      Book Now
    </a>

  </div>
</div>

      <!-- Stay Options -->
      <div class="my-5">
        <h2 class="text-center text-light mb-4">Stay Options</h2>
        <div class="row">
          <div class="col-md-4 mb-4">
            <div class="card bg-dark text-light shadow">
              <img src="assets/lakhsa.jpg" class="card-img-top" alt="Radhanagar Beach">
              <div class="card-body">
                <h5 class="card-title">Radhanagar Beach Stay</h5>
                <p class="card-text">Stay near the world-famous Radhanagar Beach. Perfect sunsets, calm waters, and eco huts just steps from the shore.</p>
                <a href="stays.php#radhanagar" class="btn btn-primary">Explore More</a>
              </div>
            </div>
          </div>
          <div class="col-md-4 mb-4">
            <div class="card bg-dark text-light shadow">
              <img src="assets/lakhsa2.jpg" class="card-img-top" alt="Elephant Beach">
              <div class="card-body">
                <h5 class="card-title">Elephant Beach Stay</h5>
                <p class="card-text">Snorkel-friendly Elephant Beach is right at your doorstep — coral gardens, water sports, and vibrant island life.</p>
                <a href="stays.php#elephant" class="btn btn-primary">Explore More</a>
              </div>
            </div>
          </div>
          <div class="col-md-4 mb-4">
            <div class="card bg-dark text-light shadow">
              <img src="assets/lakhsa3.jpg" class="card-img-top" alt="Kalapathar Beach">
              <div class="card-body">
                <h5 class="card-title">Kalapathar Beach Stay</h5>
                <p class="card-text">Relax in quiet resorts near Kalapathar Beach — turquoise waters, black rocks, and a peaceful retreat from crowds.</p>
                <a href="stays.php#kalapathar" class="btn btn-primary">Explore More</a>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Terms -->
      <div class="card bg-dark text-light shadow mb-5">
        <div class="card-body text-center">
          <a href="terms.php" class="card-link text-info">View Terms & Conditions</a>
        </div>
      </div>

    </div>
  </div>
</div>

<?php renderFooter(); ?>  
</body>
</html>
