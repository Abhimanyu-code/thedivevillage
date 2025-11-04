<?php
include "includes/components.php";
include "includes/db.php";
renderHeader("Book Your Dive"); 

$course_id = $_GET['course_id'] ?? null;

// Get selected course
$stmt = $pdo->prepare("SELECT * FROM courses WHERE id = ?");
$stmt->execute([$course_id]);
$course = $stmt->fetch();

// Get all courses for dropdown
$courses = $pdo->query("SELECT id, title, price FROM courses ORDER BY title")->fetchAll();
?>

<body class="booking-body overlay">

  <div class="booking-banner">
    <video autoplay muted loop playsinline>
      <source src="assets/bg-video.mp4" type="video/mp4">
    </video>
    <div class="banner-overlay">
      <h1>Book Your Adventure</h1>
      <p>Secure your spot for <?php echo htmlspecialchars($course['title']); ?></p>
    </div>
  </div>

  <div class="container my-5">
    <div class="row justify-content-center">
      <div class="col-lg-8">

        <div class="card shadow booking-card">
          <div class="card-body">
            <h3 class="card-title text-info mb-4">Booking Details</h3>

            <form action="process_booking.php" method="POST">
              <input type="hidden" name="course_id" value="<?php echo $course['id']; ?>">

              <!-- Course dropdown -->
              <div class="mb-3">
                <label class="form-label">Course</label>
                <select class="form-select" name="course_id">
                  <?php foreach ($courses as $c): ?>
                    <option value="<?php echo $c['id']; ?>" 
                      <?php if ($c['id'] == $course['id']) echo 'selected'; ?>>
                      <?php echo htmlspecialchars($c['title']); ?> - ₹<?php echo $c['price']; ?>
                    </option>
                  <?php endforeach; ?>
                </select>
              </div>

              <!-- Dates -->
              <div class="row">
                <div class="col-md-6 mb-3">
                  <label class="form-label">Start Date</label>
                  <input type="date" name="start_date" class="form-control">
                </div>
                <div class="col-md-6 mb-3">
                  <label class="form-label">End Date</label>
                  <input type="date" name="end_date" class="form-control">
                </div>
              </div>

              <!-- Personal Info -->
              <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="full_name" class="form-control" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-control">
              </div>

              <div class="mb-3">
                <label class="form-label">Notes</label>
                <textarea name="notes" class="form-control"></textarea>
              </div>

              <!-- Payment -->
              <div class="text-center mt-4">
                <button type="submit" class="btn btn-success btn-lg">Pay Now & Confirm</button>
                <p>Terms and conditions applied.</p>
              </div>
            </form>

          </div>
        </div>

      </div>
    </div>
  </div>

  <?php renderFooter(); ?>
</body>
</html>
