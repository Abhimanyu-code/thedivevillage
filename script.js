document.addEventListener("DOMContentLoaded", () => {
  const navButtons = document.querySelectorAll(".nav-btn"); 
  const cards = document.querySelectorAll(".content-card");

  navButtons.forEach(btn => {
    btn.addEventListener("click", () => {
      const targetId = btn.getAttribute("data-target");

      // hide all
      cards.forEach(card => card.classList.remove("active"));

      // show the clicked one
      document.getElementById(targetId).classList.add("active");
    });
  });

  // Video play on hover
  document.querySelectorAll('.carousel .card').forEach(card => {
    const video = card.querySelector('video');
    if (!video) return;

    // Play video on mouse enter
    card.addEventListener('mouseenter', () => {
      video.currentTime = 0;
      video.play().catch(err => console.warn('play blocked', err));
    });

    // Pause and reset video on mouse leave
    card.addEventListener('mouseleave', () => {
      video.pause();
      video.currentTime = 0;
    });
  });

});


// ----------------------------
// Carousel setup
// ----------------------------
// function initCarousel(carouselOrSelector) {
//   const carousel = (typeof carouselOrSelector === 'string')
//     ? document.querySelector(carouselOrSelector)
//     : carouselOrSelector;

//   if (!carousel) return;

//   // optional: support data-top to tweak vertical offset per page
//   const rawTop = carousel.dataset.top || null;
//   if (rawTop) carousel.style.top = rawTop;

//   const cards = carousel.querySelectorAll('.card');
//   const total = cards.length;
//   if (!total) return;
//   // speed
//   const speed = carousel.dataset.speed || "18s";
//   carousel.style.setProperty("--spin-speed", speed);

//   // sizes
//   let rawWidth = (carousel.dataset.cardWidth || '200px').toString().trim();
//   let rawHeight = (carousel.dataset.cardHeight || '300px').toString().trim();

//   // radius (ensure unit)
//   let rawRadius = (carousel.dataset.radius || '30vw').toString().trim();
//   if (/^\d+(\.\d+)?$/.test(rawRadius)) rawRadius = rawRadius + 'vw';

//   const bgOffset = carousel.dataset.bgOffset || '0.1vw';

//   // apply sizes to card + shadow
//   cards.forEach((card) => {
//     card.style.width = rawWidth;
//     card.style.height = rawHeight;

//     const bg = card.nextElementSibling;
//     if (bg && bg.classList.contains('cardb')) {
//       bg.style.width = rawWidth;
//       bg.style.height = rawHeight;
//     }
//   });

//   // set transforms (NO translateY)
//   cards.forEach((card, i) => {
//     const angle = (360 / total) * i;

//     // main card -> orbit by translateZ only
//     card.style.transform = `
//       rotateZ(${angle}deg)
//       rotateX(90deg)
//       translateZ(${rawRadius})
//       rotateZ(180deg)
//     `;

//     // background shadow card: slightly closer
//     const bg = card.nextElementSibling;
//     if (bg && bg.classList.contains('cardb')) {
//       bg.style.transform = `
//         rotateZ(${angle}deg)
//         rotateX(90deg)
//         translateZ(calc(${rawRadius} - ${bgOffset}))
//         rotateZ(180deg)
//       `;
//     }
//   });
// }

function initCarousel(carouselOrSelector) {
  const carousel = (typeof carouselOrSelector === 'string')
    ? document.querySelector(carouselOrSelector)
    : carouselOrSelector;

  if (!carousel) return;

  // mobile fallback
  if (window.innerWidth < 768) {
    // remove inline transforms applied before
    carousel.querySelectorAll('.card, .cardb').forEach(card => {
      card.style.transform = "none";
    });
    return; // skip 3D setup
  }

  // existing desktop logic...
  const cards = carousel.querySelectorAll('.card');
  const total = cards.length;
  if (!total) return;

  let rawWidth  = carousel.dataset.cardWidth  || '200px';
  let rawHeight = carousel.dataset.cardHeight || '300px';
  let rawRadius = carousel.dataset.radius     || '30vw';
  const bgOffset = carousel.dataset.bgOffset  || '0.1vw';

  if (/^\d+(\.\d+)?$/.test(rawRadius)) rawRadius += 'vw';

  cards.forEach((card) => {
    card.style.width = rawWidth;
    card.style.height = rawHeight;
    const bg = card.nextElementSibling;
    if (bg && bg.classList.contains('cardb')) {
      bg.style.width = rawWidth;
      bg.style.height = rawHeight;
    }
  });

  cards.forEach((card, i) => {
    const angle = (360 / total) * i;
    card.style.transform = `
      rotateZ(${angle}deg)
      rotateX(90deg)
      translateZ(${rawRadius})
      rotateZ(180deg)
    `;

    const bg = card.nextElementSibling;
    if (bg && bg.classList.contains('cardb')) {
      bg.style.transform = `
        rotateZ(${angle}deg)
        rotateX(90deg)
        translateZ(calc(${rawRadius} - ${bgOffset}))
        rotateZ(180deg)
      `;
    }
  });
}


document.querySelectorAll('.carousel').forEach(initCarousel);

document.addEventListener("DOMContentLoaded", () => {
  const hamburger = document.querySelector(".hamburger");
  const navbar = document.querySelector(".dive-navbar");

  if (hamburger && navbar) {
    hamburger.addEventListener("click", () => {
      navbar.classList.toggle("active");
    });
  }
});
