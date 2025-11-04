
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
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Scuba', 'scuba', 'Top Caro', 'Learn scuba diving', 'Explore scuba diving with us.', 0, 'assets/videos/scuba.mp4', '["Navigate to scuba.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Free Diving', 'free-diving', 'Top Caro', 'Learn free diving', 'Explore free diving with us.', 0, 'assets/videos/free-diving.mp4', '["Navigate to freedive.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Snorkeling', 'snorkeling', 'Top Caro', 'Snorkeling adventures', 'Discover snorkeling at The Dive Village.', 0, 'assets/videos/snorkeling.mp4', '["Navigate to snorkel.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Programs', 'programs', 'Scuba Caro', 'Programs overview', 'Explore scuba Programs.', 0, 'assets/videos/programs.mp4', '["Navigate to programs.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Courses', 'courses', 'Scuba Caro', 'Courses overview', 'Explore scuba Courses.', 0, 'assets/videos/courses.mp4', '["Navigate to courses.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Specialities', 'specialities', 'Scuba Caro', 'Specialities overview', 'Explore scuba Specialities.', 0, 'assets/videos/specialities.mp4', '["Navigate to specialities.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Fun Dives', 'fun-dives', 'Scuba Caro', 'Fun Dives overview', 'Explore scuba Fun Dives.', 0, 'assets/videos/fun-dives.mp4', '["Navigate to fun-dives.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Combos', 'combos', 'Scuba Caro', 'Combos overview', 'Explore scuba Combos.', 0, 'assets/videos/combos.mp4', '["Navigate to combos.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Pro Courses', 'pro-courses', 'Scuba Caro', 'Pro Courses overview', 'Explore scuba Pro Courses.', 0, 'assets/videos/pro-courses.mp4', '["Navigate to pro-courses.php"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Try Dive', 'try-dive', 'Programs', 'Short intro dive', 'Experience scuba safely in shallow water.', 3490, 'assets/videos/try-dive.mp4', '["Max Depth: 4m","Dive Time: 10 mins","Total Time: 45 mins","Photos & videos included"]', NULL, NULL, 8);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('DSD Lite', 'dsd-lite', 'Programs', 'Light Discover Scuba', 'Shallow dive for cautious learners.', 3990, 'assets/videos/dsd-lite.mp4', '["Max Depth: 12m","Dive Time: 20 mins","Total Time: 1 hr","Photos & videos included"]', NULL, NULL, 10);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Discover Scuba Dive', 'padi-discover-scuba-dive', 'Programs', 'PADI intro scuba', 'PADI Discover Scuba program with instructor supervision.', 6490, 'assets/videos/padi-discover-scuba-dive.mp4', '["Max Depth: 12m","Dive Time: 45 mins","Total Time: 3 hrs","Photos & videos included"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Bubblemaker', 'padi-bubblemaker', 'Programs', 'Fun scuba for kids', 'Pool-based scuba fun for kids (8–10 yrs).', 6990, 'assets/videos/padi-bubblemaker.mp4', '["Max Depth: 2m","Dive Time: 30 mins","PADI registration"]', NULL, NULL, 8);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Additional Dive after DSD', 'additional-dive-after-dsd', 'Programs', 'Extra supervised dive', 'Book an extra supervised dive to practice skills.', 6490, 'assets/videos/additional-dive-after-dsd.mp4', '["Dive Time: 45 mins","Photos & videos may be included"]', NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Skin Diver', 'padi-skin-diver', 'Courses', 'PADI Skin Diver', 'PADI Skin Diver full course training.', 7990, 'assets/videos/padi-skin-diver.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Scuba Diver', 'padi-scuba-diver', 'Courses', 'PADI Scuba Diver', 'PADI Scuba Diver full course training.', 17990, 'assets/videos/padi-scuba-diver.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Open Water Diver', 'padi-open-water-diver', 'Courses', 'PADI Open Water Diver', 'PADI Open Water Diver full course training.', 29990, 'assets/videos/padi-open-water-diver.mp4', NULL, 3, 4, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Adventure Diver', 'padi-adventure-diver', 'Courses', 'PADI Adventure Diver', 'PADI Adventure Diver full course training.', 17990, 'assets/videos/padi-adventure-diver.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Advanced Open Water', 'padi-advanced-open-water', 'Courses', 'PADI Advanced Open Water', 'PADI Advanced Open Water full course training.', 21990, 'assets/videos/padi-advanced-open-water.mp4', NULL, 2, 3, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('EFR Primary and Secondary Care', 'efr-primary-and-secondary-care', 'Courses', 'EFR Primary and Secondary Care', 'EFR Primary and Secondary Care full course training.', 8990, 'assets/videos/efr-primary-and-secondary-care.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Rescue Diver', 'padi-rescue-diver', 'Courses', 'PADI Rescue Diver', 'PADI Rescue Diver full course training.', 24990, 'assets/videos/padi-rescue-diver.mp4', NULL, 3, 4, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Reactivate', 'padi-reactivate', 'Courses', 'PADI Reactivate', 'PADI Reactivate full course training.', 11990, 'assets/videos/padi-reactivate.mp4', NULL, 1, 1, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Full Refresher', 'full-refresher', 'Courses', 'Full Refresher', 'Full Refresher full course training.', 7990, 'assets/videos/full-refresher.mp4', NULL, 1, 1, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Lite Refresher', 'lite-refresher', 'Courses', 'Lite Refresher', 'Lite Refresher full course training.', 5990, 'assets/videos/lite-refresher.mp4', NULL, 1, 1, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Peak Performance Bouyancy', 'peak-performance-bouyancy', 'Specialities', 'Peak Performance Bouyancy', 'Peak Performance Bouyancy specialty training.', 16490, 'assets/videos/peak-performance-bouyancy.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Project AWARE', 'project-aware', 'Specialities', 'Project AWARE', 'Project AWARE specialty training.', 16490, 'assets/videos/project-aware.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Deep Diver', 'deep-diver', 'Specialities', 'Deep Diver', 'Deep Diver specialty training.', 16990, 'assets/videos/deep-diver.mp4', NULL, 2, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Wreck Diver', 'wreck-diver', 'Specialities', 'Wreck Diver', 'Wreck Diver specialty training.', 16490, 'assets/videos/wreck-diver.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Night Diver', 'night-diver', 'Specialities', 'Night Diver', 'Night Diver specialty training.', 16990, 'assets/videos/night-diver.mp4', NULL, 2, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Enriched Air Nitrox', 'enriched-air-nitrox', 'Specialities', 'Enriched Air Nitrox', 'Enriched Air Nitrox specialty training.', 12490, 'assets/videos/enriched-air-nitrox.mp4', NULL, 1, 1, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('1 Dive', '1-dive', 'Fun Dives', '1 Dive', '1 Dive fun diving package.', 6490, 'assets/videos/1-dive.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('2 Dives', '2-dives', 'Fun Dives', '2 Dives', '2 Dives fun diving package.', 11690, 'assets/videos/2-dives.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('4 Dives', '4-dives', 'Fun Dives', '4 Dives', '4 Dives fun diving package.', 21090, 'assets/videos/4-dives.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('6 Dives', '6-dives', 'Fun Dives', '6 Dives', '6 Dives fun diving package.', 31590, 'assets/videos/6-dives.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('8 Dives', '8-dives', 'Fun Dives', '8 Dives', '8 Dives fun diving package.', 37890, 'assets/videos/8-dives.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('10 Dives', '10-dives', 'Fun Dives', '10 Dives', '10 Dives fun diving package.', 47390, 'assets/videos/10-dives.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('12 Dives', '12-dives', 'Fun Dives', '12 Dives', '12 Dives fun diving package.', 56790, 'assets/videos/12-dives.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Post 12 dives (extra 2)', 'post-12-dives-extra-2', 'Fun Dives', 'Post 12 dives (extra 2)', 'Post 12 dives (extra 2) fun diving package.', 4590, 'assets/videos/post-12-dives-extra-2.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Night Dive', 'night-dive', 'Fun Dives', 'Night Dive', 'Night Dive fun diving package.', 7500, 'assets/videos/night-dive.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Dawn Dive', 'dawn-dive', 'Fun Dives', 'Dawn Dive', 'Dawn Dive fun diving package.', 7500, 'assets/videos/dawn-dive.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI DSD + Open Water', 'padi-dsd-plus-open-water', 'Combos', 'PADI DSD + Open Water', 'PADI DSD + Open Water combo training.', 33490, 'assets/videos/padi-dsd-plus-open-water.mp4', NULL, 3, 4, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Open Water & Advanced Open Water', 'padi-open-water-&-advanced-open-water', 'Combos', 'PADI Open Water & Advanced Open Water', 'PADI Open Water & Advanced Open Water combo training.', 48990, 'assets/videos/padi-open-water-&-advanced-open-water.mp4', NULL, 5, 7, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('EFR + PADI Rescue Diver', 'efr-plus-padi-rescue-diver', 'Combos', 'EFR + PADI Rescue Diver', 'EFR + PADI Rescue Diver combo training.', 30990, 'assets/videos/efr-plus-padi-rescue-diver.mp4', NULL, 4, 6, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Zero to Hero Combo', 'zero-to-hero-combo', 'Combos', 'Zero to Hero Combo', 'Zero to Hero Combo combo training.', 169990, 'assets/videos/zero-to-hero-combo.mp4', NULL, 90, 120, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Divemaster', 'padi-divemaster', 'Pro Courses', 'PADI Divemaster', 'PADI Divemaster professional training.', 64990, 'assets/videos/padi-divemaster.mp4', NULL, 20, 25, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('EFR + Rescue + DiveMaster', 'efr-plus-rescue-plus-divemaster', 'Pro Courses', 'EFR + Rescue + DiveMaster', 'EFR + Rescue + DiveMaster professional training.', 92990, 'assets/videos/efr-plus-rescue-plus-divemaster.mp4', NULL, 24, 31, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('EFR + Rescue + DiveMaster (with prereqs)', 'efr-plus-rescue-plus-divemaster-with-prereqs', 'Pro Courses', 'EFR + Rescue + DiveMaster (with prereqs)', 'EFR + Rescue + DiveMaster (with prereqs) professional training.', 122990, 'assets/videos/efr-plus-rescue-plus-divemaster-with-prereqs.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Zero to Hero (OW to DM)', 'zero-to-hero-ow-to-dm', 'Pro Courses', 'Zero to Hero (OW to DM)', 'Zero to Hero (OW to DM) professional training.', 169990, 'assets/videos/zero-to-hero-ow-to-dm.mp4', NULL, 90, 120, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Basic Freediver', 'padi-basic-freediver', 'Free Dive', 'PADI Basic Freediver', 'PADI Basic Freediver freediving program.', 11990, 'assets/videos/padi-basic-freediver.mp4', NULL, 1, 2, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('PADI Freediver', 'padi-freediver', 'Free Dive', 'PADI Freediver', 'PADI Freediver freediving program.', 24990, 'assets/videos/padi-freediver.mp4', NULL, 2, 3, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Free Dive Intense', 'free-dive-intense', 'Free Dive', 'Free Dive Intense', 'Free Dive Intense freediving program.', 15990, 'assets/videos/free-dive-intense.mp4', NULL, 3, 5, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Free Dive Ocean', 'free-dive-ocean', 'Free Dive', 'Free Dive Ocean', 'Free Dive Ocean freediving program.', 19990, 'assets/videos/free-dive-ocean.mp4', NULL, 4, 6, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Reef Explorer', 'reef-explorer', 'Snorkeling', 'Reef Explorer', 'Reef Explorer snorkeling adventure.', 2999, 'assets/videos/reef-explorer.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Ocean Explorer', 'ocean-explorer', 'Snorkeling', 'Ocean Explorer', 'Ocean Explorer snorkeling adventure.', 3999, 'assets/videos/ocean-explorer.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Discover Snorkeling', 'discover-snorkeling', 'Snorkeling', 'Discover Snorkeling', 'Discover Snorkeling snorkeling adventure.', 2990, 'assets/videos/discover-snorkeling.mp4', NULL, NULL, NULL, NULL);
INSERT INTO courses 
(title, slug, category, short_desc, long_desc, price, banner, highlights, days_min, days_max, min_age) VALUES 
('Little Bubbler', 'little-bubbler', 'Snorkeling', 'Little Bubbler', 'Little Bubbler snorkeling adventure.', 1990, 'assets/videos/little-bubbler.mp4', NULL, NULL, NULL, NULL);