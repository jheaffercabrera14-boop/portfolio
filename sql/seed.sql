-- =====================================================================
--  portfolio / sql/seed.sql   --  TAILORED DATA FOR KERT'S PORTFOLIO
--  Run sql/schema.sql FIRST, then run this script in Supabase SQL Editor.
-- =====================================================================

SET search_path TO portfolio, public;
BEGIN;

-- ---------------------------------------------------------------------
-- 1) COURSES
--    course_code : 2-8 CAPITAL letters + 1-4 digits (unique, no spaces/dashes)
--    units       : 1..6
-- ---------------------------------------------------------------------
INSERT INTO portfolio.course (course_code, course_title, description, units, academic_term, image_url)
VALUES
  ('CAPSTONE2', 'Software Engineering and Capstone Project',
   'Full-stack web and mobile engineering, database architecture, and compliance-aware system design.',
   3, '1st Sem 2026-2027',
   'https://picsum.photos/seed/capstone2/800/450'),
  ('WEBDEV3', 'Enterprise Web and Database Systems',
   'Relational schema design, SQL transactions, and server-side web applications.',
   3, '1st Sem 2026-2027',
   'https://picsum.photos/seed/webdev3/800/450'),
  ('IOTLAB2', 'Embedded Systems and IoT Prototyping',
   'Microcontroller firmware, sensors, OLED displays, and I2S audio hardware prototypes.',
   3, '2nd Sem 2025-2026',
   NULL),
  ('TECHPREN1', 'Technopreneurship and Product Pitching',
   'Problem discovery, business model validation, and digital payment workflows.',
   3, '1st Sem 2026-2027',
   NULL);

-- ---------------------------------------------------------------------
-- 2) PROJECTS
--    course_id      : looked up by course_code
--    completed_year : 2000..2100
--    video_url      : NULL or YouTube URL with an exact 11-character video ID
-- ---------------------------------------------------------------------
INSERT INTO portfolio.project (course_id, title, description, tech_stack, completed_year, project_url, video_url)
VALUES
  ((SELECT course_id FROM portfolio.course WHERE course_code = 'CAPSTONE2'),
   'Tsekin Transient and Boarding Platform',
   'Booking and escrow-protected check-in platform for Baguio City transient homes and boarding houses featuring GPS geofencing, rotating QR check-in codes, and RA 10173 compliance.',
   'Next.js, React Native, Angular 17, Node.js, Express, Supabase',
   2026,
   'https://github.com/jheaffercabrera14-boop/tsekin',
   'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),

  ((SELECT course_id FROM portfolio.course WHERE course_code = 'WEBDEV3'),
   'DATC Student Enrollment Portal',
   'Dynamic student enrollment and scholarship/voucher record portal built for portal.mydatc.com.',
   'Next.js, Supabase, PostgreSQL',
   2026,
   'https://portal.mydatc.com',
   NULL),

  ((SELECT course_id FROM portfolio.course WHERE course_code = 'WEBDEV3'),
   'Baguio MedLink Clinic Finder',
   'Mobile-first clinic availability and HMO filter web application for college students in Baguio City.',
   'Next.js, Node.js, Express, Supabase',
   2026,
   'https://github.com/jheaffercabrera14-boop/baguio-medlink',
   NULL),

  ((SELECT course_id FROM portfolio.course WHERE course_code = 'IOTLAB2'),
   'The Mochi Project Desktop Companion',
   'DIY desktop companion robot built on ESP32-C3 SuperMini with a 0.96-inch U8g2 OLED display, MAX98357A I2S amplifier, TTP223 touch sensor, DHT11 sensor, and Dino jump game.',
   'ESP32-C3, C++, PlatformIO, U8g2, I2S',
   2026,
   'https://github.com/jheaffercabrera14-boop/mochi-companion',
   'https://youtu.be/dQw4w9WgXcQ'),

  ((SELECT course_id FROM portfolio.course WHERE course_code = 'TECHPREN1'),
   'Bayad Match Order-to-Payment Verifier',
   'GCash for Business order-to-payment verification concept pitched with Team Query at the University of Baguio.',
   'Web Prototype, PostgreSQL, Payment Verification Flow',
   2026,
   NULL,
   NULL);

-- ---------------------------------------------------------------------
-- 3) PROJECT IMAGES
--    sort_order 1 = cover image on project card
--    image_url must be unique per project and start with http:// or https://
-- ---------------------------------------------------------------------
INSERT INTO portfolio.project_image (project_id, image_url, sort_order)
VALUES
  ((SELECT p.project_id
      FROM portfolio.project p
      JOIN portfolio.course c ON c.course_id = p.course_id
     WHERE c.course_code = 'CAPSTONE2' AND p.title = 'Tsekin Transient and Boarding Platform'),
   'https://picsum.photos/seed/tsekin-1/1200/800', 1),
  ((SELECT p.project_id
      FROM portfolio.project p
      JOIN portfolio.course c ON c.course_id = p.course_id
     WHERE c.course_code = 'CAPSTONE2' AND p.title = 'Tsekin Transient and Boarding Platform'),
   'https://picsum.photos/seed/tsekin-2/1200/800', 2),

  ((SELECT p.project_id
      FROM portfolio.project p
      JOIN portfolio.course c ON c.course_id = p.course_id
     WHERE c.course_code = 'WEBDEV3' AND p.title = 'DATC Student Enrollment Portal'),
   'https://picsum.photos/seed/mydatc-1/1200/800', 1),

  ((SELECT p.project_id
      FROM portfolio.project p
      JOIN portfolio.course c ON c.course_id = p.course_id
     WHERE c.course_code = 'WEBDEV3' AND p.title = 'Baguio MedLink Clinic Finder'),
   'https://picsum.photos/seed/medlink-1/1200/800', 1),

  ((SELECT p.project_id
      FROM portfolio.project p
      JOIN portfolio.course c ON c.course_id = p.course_id
     WHERE c.course_code = 'IOTLAB2' AND p.title = 'The Mochi Project Desktop Companion