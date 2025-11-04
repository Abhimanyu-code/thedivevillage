<?php 
include "includes/components.php"; 
renderHeader("Courses - The Dive Village");  
?>

<body class="courses-body overlay">

  <div class="caro1">
    <div class="carousel" data-card-width="18vw" 
         data-card-height="45vh" 
         data-radius="30vw"
         data-bg-offset="0.2vw"
         data-top="1vh">

        <!-- Card 1 -->
        <div class="card c1">
            <video class="videol" muted loop playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Skin Diver</p>
            <span>Intro to safe shallow-water diving and snorkeling skills — great for confident swimmers wanting basics.</span>
            <a href="coursedetails.php?id=skin-diver" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb1"></div>

        <!-- Card 2 -->
        <div class="card c2">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Scuba Diver</p>
            <span>A shorter certification than Open Water — classroom, pool and limited open-water dives under instructor supervision.</span>
            <a href="coursedetails.php?id=scuba-diver" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb2"></div>

        <!-- Card 3 -->
        <div class="card c3">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Open Water Diver</p>
            <span>Full beginner certification: theory, pool skills and open-water dives — dive independently to recreational limits.</span>
            <a href="coursedetails.php?id=open-water" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb3"></div>

        <!-- Card 4 -->
        <div class="card c4">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Adventure Diver</p>
            <span>Pick three adventure dives (e.g. deep, navigation) to build skills and decide if you want Advanced training.</span>
            <a href="coursedetails.php?id=adventure-diver" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb4"></div>

        <!-- Card 5 -->
        <div class="card c5">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Advanced Open Water</p>
            <span>Five adventure dives that expand experience — deep, navigation and other specialty dives to boost confidence.</span>
            <a href="coursedetails.php?id=advanced-open-water" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb5"></div>

        <!-- Card 6 -->
        <div class="card c6">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>EFR Primary & Secondary Care</p>
            <span>Essential CPR and first-aid training — practical, hands-on life-saving skills required for some PADI courses.</span>
            <a href="coursedetails.php?id=efr" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb6"></div>

        <!-- Card 7 -->
        <div class="card c7">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Rescue Diver</p>
            <span>Focus on self-rescue, recognizing stress in others and rescuing divers — one of the most rewarding courses.</span>
            <a href="coursedetails.php?id=rescue-diver" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb7"></div>

        <!-- Card 8 -->
        <div class="card c8">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>PADI Reactivate (w/ 1 OW dive)</p>
            <span>Refresher program that includes one supervised open-water dive to restore skills and confidence after inactivity.</span>
            <a href="coursedetails.php?id=reactivate" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb8"></div>

        <!-- Card 9 -->
        <div class="card c9">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>Full Refresher (1 OW dive)</p>
            <span>Comprehensive refresher including confined skills and one open-water dive — for divers needing a full skill brush-up.</span>
            <a href="coursedetails.php?id=full-refresher" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb9"></div>

        <!-- Card 10 -->
        <div class="card c10">
            <video class="videol" muted playsinline>
                <source src="assets/bg-video.mp4" type="video/mp4">
                Your browser does not support the video tag.
            </video>
            <p>Lite Refresher (confined only)</p>
            <span>Quick confined-water session to revisit key skills without open-water dives — ideal for short confidence boosts.</span>
            <a href="coursedetails.php?id=lite-refresher" class="btn btn-primary">Explore</a>
        </div>
        <div class="cardb cb10"></div>

    </div>
  </div>

  <?php 

  renderFooter(); 
  ?>

</body>
</html>
