
DROP TABLE IF EXISTS courses;
CREATE TABLE courses (
  id INT(11) AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL,
  category VARCHAR(100) NOT NULL,
  short_desc TEXT,
  long_desc TEXT,
  price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  banner VARCHAR(255) DEFAULT 'assets/bg-video.mp4',
  highlights TEXT,
  days_min INT(11),
  days_max INT(11),
  min_age INT(11)
);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Scuba', 'scuba', 'Top Caro', 'Scuba overview', 'Explore Scuba at The Dive Village', 0.00, 'assets/bg-video.mp4', '["Navigate to scuba.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Free Diving', 'free-diving', 'Top Caro', 'Free Diving overview', 'Explore Free Diving at The Dive Village', 0.00, 'assets/bg-video.mp4', '["Navigate to freedive.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Snorkeling', 'snorkeling', 'Top Caro', 'Snorkeling overview', 'Explore Snorkeling at The Dive Village', 0.00, 'assets/bg-video.mp4', '["Navigate to snorkel.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Programs', 'programs', 'Scuba Caro', 'Programs overview', 'Explore scuba Programs', 0.00, 'assets/bg-video.mp4', '["Navigate to programs.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Courses', 'courses', 'Scuba Caro', 'Courses overview', 'Explore scuba Courses', 0.00, 'assets/bg-video.mp4', '["Navigate to courses.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Specialities', 'specialities', 'Scuba Caro', 'Specialities overview', 'Explore scuba Specialities', 0.00, 'assets/bg-video.mp4', '["Navigate to specialities.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Fun Dives', 'fun-dives', 'Scuba Caro', 'Fun Dives overview', 'Explore scuba Fun Dives', 0.00, 'assets/bg-video.mp4', '["Navigate to fun-dives.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Combos', 'combos', 'Scuba Caro', 'Combos overview', 'Explore scuba Combos', 0.00, 'assets/bg-video.mp4', '["Navigate to combos.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights) VALUES 
('Pro Courses', 'pro-courses', 'Scuba Caro', 'Pro Courses overview', 'Explore scuba Pro Courses', 0.00, 'assets/bg-video.mp4', '["Navigate to pro-courses.php"]');
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Try Dive', 'try-dive', 'Programs', 'Short intro dive', 'Experience scuba safely in shallow water.', 3490, 'assets/videos/try-dive.mp4', '['Max Depth: 4m','Dive Time: 10 mins','Total Time: 45 mins']', NULL, NULL, 8);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('DSD Lite', 'dsd-lite', 'Programs', 'Light Discover Scuba', 'Shallow dive for cautious learners.', 3990, 'assets/videos/dsd-lite.mp4', '['Max Depth: 12m','Dive Time: 20 mins','Total Time: 1 hr']', NULL, NULL, 10);