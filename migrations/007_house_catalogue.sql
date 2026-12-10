-- Alqoud house catalogue. Each SKU represents one individually priced item, set or pack.
-- Reapplying this migration preserves existing product edits, images and order references.
USE shop;
SET NAMES utf8mb4;

DROP TEMPORARY TABLE IF EXISTS house_products;
DROP TEMPORARY TABLE IF EXISTS house_gallery;
CREATE TEMPORARY TABLE house_products (
  sku VARCHAR(64) PRIMARY KEY, slug VARCHAR(180) NOT NULL UNIQUE,
  category_slug VARCHAR(160) NOT NULL, name VARCHAR(200) NOT NULL,
  summary VARCHAR(500) NOT NULL, description TEXT NOT NULL, specs TEXT NOT NULL,
  price DECIMAL(10,3) NOT NULL, image_path VARCHAR(255) NOT NULL,
  has_sizes TINYINT NOT NULL, featured_new TINYINT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TEMPORARY TABLE house_gallery (
  sku VARCHAR(64) NOT NULL, position INT UNSIGNED NOT NULL,
  image_path VARCHAR(255) NOT NULL, alt_text VARCHAR(200) NOT NULL,
  PRIMARY KEY (sku, position)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO house_products (sku, slug, category_slug, name, summary, description, specs, price, image_path, has_sizes, featured_new) VALUES
('ALG-321', 'cork-cable-wrap-trio', 'eco-friendly-and-sustainable-gifts', 'Cork Cable Wrap Trio', 'Three tan cork straps with brass snap fasteners bundle separate charging cables for travel.', 'Three tan cork straps with brass snap fasteners bundle separate charging cables for travel. A reusable addition to kitchen, desk or travel gifts.', 'Contents: Three cable wraps', '2.400', 'assets/retail/alg-321.webp', '0', '1'),
('ALG-322', 'beech-dish-brush-with-replaceable-head', 'eco-friendly-and-sustainable-gifts', 'Beech Dish Brush with Replaceable Head', 'A beech-handled dish brush with a detachable round bristle head for a shared kitchen.', 'A beech-handled dish brush with a detachable round bristle head for a shared kitchen. A reusable addition to kitchen, desk or travel gifts.', 'Material: Beech and plant-fibre bristles', '3.200', 'assets/retail/alg-322.webp', '0', '0'),
('ALG-323', 'fold-flat-silicone-lunch-bowl', 'eco-friendly-and-sustainable-gifts', 'Fold-Flat Silicone Lunch Bowl', 'A reusable lidded bowl folds down between lunches and fits into a work bag.', 'A reusable lidded bowl folds down between lunches and fits into a work bag. A reusable addition to kitchen, desk or travel gifts.', 'Capacity: 650 ml', '4.800', 'assets/retail/alg-323.webp', '0', '0'),
('ALG-324', 'farmers-market-produce-kit', 'eco-friendly-and-sustainable-gifts', 'Farmers Market Produce Kit', 'Carry loose produce in washable bags and pack the shopping in a jute tote.', 'Carry loose produce in washable bags and pack the shopping in a jute tote. Each set includes Jute Shopping Bag and Reusable Produce Bag Set.', 'Sold as: One set
Contents: Jute Shopping Bag; Reusable Produce Bag Set', '6.450', 'assets/retail/alg-324.webp', '0', '0'),
('ALG-325', 'desk-lunch-cutlery-kit', 'eco-friendly-and-sustainable-gifts', 'Desk Lunch Cutlery Kit', 'Pack lunch and a reusable utensil set together for the office.', 'Pack lunch and a reusable utensil set together for the office. Each set includes Bamboo Cutlery Travel Set and Wheat Straw Lunch Box.', 'Sold as: One set
Contents: Bamboo Cutlery Travel Set; Wheat Straw Lunch Box', '7.150', 'assets/retail/alg-325.webp', '0', '0'),
('ALG-326', 'refill-commute-kit', 'eco-friendly-and-sustainable-gifts', 'Refill Commute Kit', 'Keep a refillable bottle with the cotton tote used for the daily commute.', 'Keep a refillable bottle with the cotton tote used for the daily commute. Each set includes Recycled Aluminium Bottle and Recycled Cotton Tote.', 'Sold as: One set
Contents: Recycled Aluminium Bottle; Recycled Cotton Tote', '7.800', 'assets/retail/alg-326.webp', '0', '0'),
('ALG-327', 'plantable-notes-set', 'eco-friendly-and-sustainable-gifts', 'Plantable Notes Set', 'Pair a seed-paper notebook with plantable pencils for a workshop.', 'Pair a seed-paper notebook with plantable pencils for a workshop. Each set includes Seed Paper Notebook and Plantable Pencil Set.', 'Sold as: One set
Contents: Seed Paper Notebook; Plantable Pencil Set', '3.150', 'assets/retail/alg-327.webp', '0', '0'),
('ALG-328', 'cork-workstation-pair', 'eco-friendly-and-sustainable-gifts', 'Cork Workstation Pair', 'Match the cork mouse mat with a cork-covered notebook for a desk setup.', 'Match the cork mouse mat with a cork-covered notebook for a desk setup. Each set includes Cork Mouse Mat and Cork Notebook Set.', 'Sold as: One set
Contents: Cork Mouse Mat; Cork Notebook Set', '6.650', 'assets/retail/alg-328.webp', '0', '0'),
('ALG-329', 'reusable-coffee-break-set', 'eco-friendly-and-sustainable-gifts', 'Reusable Coffee Break Set', 'Carry a rice-husk coffee cup and keep small extras in a cotton pouch.', 'Carry a rice-husk coffee cup and keep small extras in a cotton pouch. Each set includes Rice Husk Coffee Cup and Organic Cotton Pouch.', 'Sold as: One set
Contents: Rice Husk Coffee Cup; Organic Cotton Pouch', '6.250', 'assets/retail/alg-329.webp', '0', '0'),
('ALG-330', 'bamboo-phone-desk-pair', 'eco-friendly-and-sustainable-gifts', 'Bamboo Phone Desk Pair', 'Keep a phone on its stand and loose desk items in a bamboo organiser.', 'Keep a phone on its stand and loose desk items in a bamboo organiser. Each set includes Bamboo Phone Stand and Bamboo Desk Organiser.', 'Sold as: One set
Contents: Bamboo Phone Stand; Bamboo Desk Organiser', '6.850', 'assets/retail/alg-330.webp', '0', '0'),
('ALG-331', 'low-waste-lunch-bag-set', 'eco-friendly-and-sustainable-gifts', 'Low-Waste Lunch Bag Set', 'Carry a packed lunch and cutlery in a reusable cotton bag.', 'Carry a packed lunch and cutlery in a reusable cotton bag. Each set includes Recycled Cotton Tote, Bamboo Cutlery Travel Set and Wheat Straw Lunch Box.', 'Sold as: One set
Contents: Recycled Cotton Tote; Bamboo Cutlery Travel Set; Wheat Straw Lunch Box', '10.000', 'assets/retail/alg-331.webp', '0', '0'),
('ALG-332', 'park-picnic-table-set', 'eco-friendly-and-sustainable-gifts', 'Park Picnic Table Set', 'Roll out the linen runner and serve lunch with reusable utensils.', 'Roll out the linen runner and serve lunch with reusable utensils. Each set includes Linen Table Runner and Bamboo Cutlery Travel Set.', 'Sold as: One set
Contents: Linen Table Runner; Bamboo Cutlery Travel Set', '12.350', 'assets/retail/alg-332.webp', '0', '0'),
('ALG-333', 'refill-and-sip-set', 'eco-friendly-and-sustainable-gifts', 'Refill and Sip Set', 'Pair an aluminium refill bottle with a stainless steel straw set.', 'Pair an aluminium refill bottle with a stainless steel straw set. Each set includes Recycled Aluminium Bottle and Stainless Steel Straw Set.', 'Sold as: One set
Contents: Recycled Aluminium Bottle; Stainless Steel Straw Set', '7.600', 'assets/retail/alg-333.webp', '0', '0'),
('ALG-334', 'grow-and-sketch-pouch', 'eco-friendly-and-sustainable-gifts', 'Grow and Sketch Pouch', 'Pack plantable pencils and a seed-paper notebook in a small cotton pouch.', 'Pack plantable pencils and a seed-paper notebook in a small cotton pouch. Each set includes Organic Cotton Pouch, Plantable Pencil Set and Seed Paper Notebook.', 'Sold as: One set
Contents: Organic Cotton Pouch; Plantable Pencil Set; Seed Paper Notebook', '5.800', 'assets/retail/alg-334.webp', '0', '0'),
('ALG-335', 'refill-backpack-set', 'eco-friendly-and-sustainable-gifts', 'Refill Backpack Set', 'Keep a refill bottle with a commuter backpack made from recycled PET.', 'Keep a refill bottle with a commuter backpack made from recycled PET. Each set includes Recycled PET Backpack and Recycled Aluminium Bottle.', 'Sold as: One set
Contents: Recycled PET Backpack; Recycled Aluminium Bottle', '15.850', 'assets/retail/alg-335.webp', '0', '0'),
('ALG-336', 'cork-cable-desk-set', 'eco-friendly-and-sustainable-gifts', 'Cork Cable Desk Set', 'Store spare charging cords beside a matching cork mouse mat.', 'Store spare charging cords beside a matching cork mouse mat. Each set includes Cork Cable Wrap Trio and Cork Mouse Mat.', 'Sold as: One set
Contents: Cork Cable Wrap Trio; Cork Mouse Mat', '4.650', 'assets/retail/alg-336.webp', '0', '0'),
('ALG-337', 'home-dish-care-pair', 'eco-friendly-and-sustainable-gifts', 'Home Dish Care Pair', 'Pair a replaceable-head dish brush with a linen table runner for a kitchen gift.', 'Pair a replaceable-head dish brush with a linen table runner for a kitchen gift. Each set includes Beech Dish Brush with Replaceable Head and Linen Table Runner.', 'Sold as: One set
Contents: Beech Dish Brush with Replaceable Head; Linen Table Runner', '11.600', 'assets/retail/alg-337.webp', '0', '0'),
('ALG-338', 'collapsible-bowl-lunch-set', 'eco-friendly-and-sustainable-gifts', 'Collapsible Bowl Lunch Set', 'A fold-flat bowl and reusable cutlery fit into a work lunch routine.', 'A fold-flat bowl and reusable cutlery fit into a work lunch routine. Each set includes Fold-Flat Silicone Lunch Bowl and Bamboo Cutlery Travel Set.', 'Sold as: One set
Contents: Fold-Flat Silicone Lunch Bowl; Bamboo Cutlery Travel Set', '8.350', 'assets/retail/alg-338.webp', '0', '0'),
('ALG-339', 'produce-and-pantry-set', 'eco-friendly-and-sustainable-gifts', 'Produce and Pantry Set', 'Separate fresh produce from small pantry items with two reusable bag styles.', 'Separate fresh produce from small pantry items with two reusable bag styles. Each set includes Reusable Produce Bag Set and Organic Cotton Pouch.', 'Sold as: One set
Contents: Reusable Produce Bag Set; Organic Cotton Pouch', '5.150', 'assets/retail/alg-339.webp', '0', '0'),
('ALG-340', 'cork-study-pair', 'eco-friendly-and-sustainable-gifts', 'Cork Study Pair', 'Take meeting notes with a cork notebook and recycled-paper pens.', 'Take meeting notes with a cork notebook and recycled-paper pens. Each set includes Cork Notebook Set and Recycled Paper Pen Set.', 'Sold as: One set
Contents: Cork Notebook Set; Recycled Paper Pen Set', '5.400', 'assets/retail/alg-340.webp', '0', '0'),
('ALG-341', 'seed-paper-desk-set', 'eco-friendly-and-sustainable-gifts', 'Seed Paper Desk Set', 'Keep the desk calendar beside a seed-paper notebook for daily planning.', 'Keep the desk calendar beside a seed-paper notebook for daily planning. Each set includes Seed Paper Notebook and Eco Desk Calendar.', 'Sold as: One set
Contents: Seed Paper Notebook; Eco Desk Calendar', '4.750', 'assets/retail/alg-341.webp', '0', '0'),
('ALG-342', 'solar-commuter-pack', 'eco-friendly-and-sustainable-gifts', 'Solar Commuter Pack', 'Carry a portable solar power bank in a recycled PET backpack.', 'Carry a portable solar power bank in a recycled PET backpack. Each set includes Solar Power Bank and Recycled PET Backpack.', 'Sold as: One set
Contents: Solar Power Bank; Recycled PET Backpack', '20.900', 'assets/retail/alg-342.webp', '0', '0'),
('ALG-343', 'bamboo-digital-desk-set', 'eco-friendly-and-sustainable-gifts', 'Bamboo Digital Desk Set', 'Prop a phone upright and keep its charging cable neatly coiled.', 'Prop a phone upright and keep its charging cable neatly coiled. Each set includes Bamboo Phone Stand and Cork Cable Wrap Trio.', 'Sold as: One set
Contents: Bamboo Phone Stand; Cork Cable Wrap Trio', '4.350', 'assets/retail/alg-343.webp', '0', '0'),
('ALG-344', 'coffee-and-notes-tote', 'eco-friendly-and-sustainable-gifts', 'Coffee and Notes Tote', 'A cotton tote carries the cup and notebook between meetings.', 'A cotton tote carries the cup and notebook between meetings. Each set includes Recycled Cotton Tote, Rice Husk Coffee Cup and Cork Notebook Set.', 'Sold as: One set
Contents: Recycled Cotton Tote; Rice Husk Coffee Cup; Cork Notebook Set', '10.750', 'assets/retail/alg-344.webp', '0', '0'),
('ALG-345', 'glass-refill-and-straw-kit', 'eco-friendly-and-sustainable-gifts', 'Glass Refill and Straw Kit', 'Take a sleeved glass bottle and reusable steel straws on the move.', 'Take a sleeved glass bottle and reusable steel straws on the move. Each set includes Glass Water Bottle with Sleeve and Stainless Steel Straw Set.', 'Sold as: One set
Contents: Glass Water Bottle with Sleeve; Stainless Steel Straw Set', '7.600', 'assets/retail/alg-345.webp', '0', '0'),
('ALG-346', 'morning-market-pack', 'eco-friendly-and-sustainable-gifts', 'Morning Market Pack', 'Bring a drink and separate produce bags along on a shopping trip.', 'Bring a drink and separate produce bags along on a shopping trip. Each set includes Jute Shopping Bag, Recycled Aluminium Bottle and Reusable Produce Bag Set.', 'Sold as: One set
Contents: Jute Shopping Bag; Recycled Aluminium Bottle; Reusable Produce Bag Set', '11.400', 'assets/retail/alg-346.webp', '0', '0'),
('ALG-347', 'reusable-snack-break-kit', 'eco-friendly-and-sustainable-gifts', 'Reusable Snack Break Kit', 'A collapsible bowl and a washable pouch keep break-time items together.', 'A collapsible bowl and a washable pouch keep break-time items together. Each set includes Fold-Flat Silicone Lunch Bowl and Organic Cotton Pouch.', 'Sold as: One set
Contents: Fold-Flat Silicone Lunch Bowl; Organic Cotton Pouch', '7.200', 'assets/retail/alg-347.webp', '0', '0'),
('ALG-348', 'bamboo-welcome-desk-kit', 'eco-friendly-and-sustainable-gifts', 'Bamboo Welcome Desk Kit', 'Set up a new desk with a bamboo organiser, phone stand and paper pens.', 'Set up a new desk with a bamboo organiser, phone stand and paper pens. Each set includes Bamboo Desk Organiser, Bamboo Phone Stand and Recycled Paper Pen Set.', 'Sold as: One set
Contents: Bamboo Desk Organiser; Bamboo Phone Stand; Recycled Paper Pen Set', '8.000', 'assets/retail/alg-348.webp', '0', '0'),
('ALG-349', 'cork-cable-travel-pouch', 'eco-friendly-and-sustainable-gifts', 'Cork Cable Travel Pouch', 'Keep wrapped charging leads together inside a cotton pouch.', 'Keep wrapped charging leads together inside a cotton pouch. Each set includes Cork Cable Wrap Trio and Organic Cotton Pouch.', 'Sold as: One set
Contents: Cork Cable Wrap Trio; Organic Cotton Pouch', '4.950', 'assets/retail/alg-349.webp', '0', '0'),
('ALG-350', 'linen-lunch-table-set', 'eco-friendly-and-sustainable-gifts', 'Linen Lunch Table Set', 'A runner, collapsible bowl and cutlery set suit a shared lunch table.', 'A runner, collapsible bowl and cutlery set suit a shared lunch table. Each set includes Linen Table Runner, Fold-Flat Silicone Lunch Bowl and Bamboo Cutlery Travel Set.', 'Sold as: One set
Contents: Linen Table Runner; Fold-Flat Silicone Lunch Bowl; Bamboo Cutlery Travel Set', '16.900', 'assets/retail/alg-350.webp', '0', '0'),
('ALG-351', 'acrylic-tent-card-holder-a6', 'exhibition-and-conference', 'Acrylic Tent Card Holder A6', 'A clear, double-sided tabletop holder keeps an A6 insert upright at a registration desk.', 'A clear, double-sided tabletop holder keeps an A6 insert upright at a registration desk. Order for visitor desks, reception areas and event booths.', 'Insert size: A6 landscape', '1.900', 'assets/retail/alg-351.webp', '0', '1'),
('ALG-352', 'countertop-suggestion-box', 'exhibition-and-conference', 'Countertop Suggestion Box', 'Collect feedback cards at the booth in a clear acrylic box with a narrow top slot.', 'Collect feedback cards at the booth in a clear acrylic box with a narrow top slot. Order for visitor desks, reception areas and event booths.', 'Size: 18 × 18 × 18 cm', '8.600', 'assets/retail/alg-352.webp', '0', '0'),
('ALG-353', 'retractable-queue-belt-post', 'exhibition-and-conference', 'Retractable Queue Belt Post', 'A freestanding post with a retractable belt helps guide visitors to a check-in counter.', 'A freestanding post with a retractable belt helps guide visitors to a check-in counter. Order for visitor desks, reception areas and event booths.', 'Belt length: 2 m', '16.500', 'assets/retail/alg-353.webp', '0', '0'),
('ALG-354', 'registration-counter-kit', 'exhibition-and-conference', 'Registration Counter Kit', 'Display welcome instructions beside visitor lanyards and magnetic badges.', 'Display welcome instructions beside visitor lanyards and magnetic badges. Each set includes Custom Lanyard 20mm, Name Badge with Magnet and Acrylic Tent Card Holder A6.', 'Sold as: One set
Contents: Custom Lanyard 20mm; Name Badge with Magnet; Acrylic Tent Card Holder A6', '4.650', 'assets/retail/alg-354.webp', '0', '0'),
('ALG-355', 'speaker-ready-set', 'exhibition-and-conference', 'Speaker Ready Set', 'Keep a presentation remote and conference papers together for a speaker.', 'Keep a presentation remote and conference papers together for a speaker. Each set includes Wireless Presenter Pointer and Conference Folder.', 'Sold as: One set
Contents: Wireless Presenter Pointer; Conference Folder', '7.300', 'assets/retail/alg-355.webp', '0', '0'),
('ALG-356', 'delegate-note-taking-pack', 'exhibition-and-conference', 'Delegate Note-Taking Pack', 'A visitor tote carries the notebook and roller pen between talks.', 'A visitor tote carries the notebook and roller pen between talks. Each set includes Tote Bag for Visitors, A5 Notebook with Pen Loop and Metal Roller Pen.', 'Sold as: One set
Contents: Tote Bag for Visitors; A5 Notebook with Pen Loop; Metal Roller Pen', '7.250', 'assets/retail/alg-356.webp', '0', '0'),
('ALG-357', 'badge-pickup-station', 'exhibition-and-conference', 'Badge Pickup Station', 'Mark a badge collection point and issue magnetic badges or retractable reels.', 'Mark a badge collection point and issue magnetic badges or retractable reels. Each set includes Acrylic Tent Card Holder A6, Retractable Badge Reel and Name Badge with Magnet.', 'Sold as: One set
Contents: Acrylic Tent Card Holder A6; Retractable Badge Reel; Name Badge with Magnet', '4.550', 'assets/retail/alg-357.webp', '0', '0'),
('ALG-358', 'feedback-counter-kit', 'exhibition-and-conference', 'Feedback Counter Kit', 'Provide a suggestion box, small note paper and a pen at the exit.', 'Provide a suggestion box, small note paper and a pen at the exit. Each set includes Countertop Suggestion Box, Sticky Notes and Flag Set and Brass Ballpoint Pen.', 'Sold as: One set
Contents: Countertop Suggestion Box; Sticky Notes and Flag Set; Brass Ballpoint Pen', '12.650', 'assets/retail/alg-358.webp', '0', '0'),
('ALG-359', 'booth-signage-pair', 'exhibition-and-conference', 'Booth Signage Pair', 'Use a freestanding tabletop sign and a poster frame for two reading heights.', 'Use a freestanding tabletop sign and a poster frame for two reading heights. Each set includes Table Top Display Stand and Pull-Up Poster Frame.', 'Sold as: One set
Contents: Table Top Display Stand; Pull-Up Poster Frame', '18.050', 'assets/retail/alg-359.webp', '0', '0'),
('ALG-360', 'exhibitor-table-setup', 'exhibition-and-conference', 'Exhibitor Table Setup', 'Equip a folding booth table with a sign stand and brochure holder.', 'Equip a folding booth table with a sign stand and brochure holder. Each set includes Folding Exhibition Table, Table Top Display Stand and Brochure Stand.', 'Sold as: One set
Contents: Folding Exhibition Table; Table Top Display Stand; Brochure Stand', '64.150', 'assets/retail/alg-360.webp', '0', '0'),
('ALG-361', 'visitor-queue-kit', 'exhibition-and-conference', 'Visitor Queue Kit', 'Pair a queue post with an instruction card holder at check-in.', 'Pair a queue post with an instruction card holder at check-in. Each set includes Retractable Queue Belt Post and Acrylic Tent Card Holder A6.', 'Sold as: One set
Contents: Retractable Queue Belt Post; Acrylic Tent Card Holder A6', '17.500', 'assets/retail/alg-361.webp', '0', '0'),
('ALG-362', 'event-crew-identity-kit', 'exhibition-and-conference', 'Event Crew Identity Kit', 'Give event crew a cotton cap and a matching-purpose badge set.', 'Give event crew a cotton cap and a matching-purpose badge set. Each set includes Lanyard and Badge Set and Cotton Cap.', 'Sold as: One set
Contents: Lanyard and Badge Set; Cotton Cap', '4.750', 'assets/retail/alg-362.webp', '0', '0'),
('ALG-363', 'outdoor-event-flag-set', 'exhibition-and-conference', 'Outdoor Event Flag Set', 'Identify an outdoor booth with a feather flag and floor banner stand.', 'Identify an outdoor booth with a feather flag and floor banner stand. Each set includes Feather Flag and Exhibition Floor Banner Stand.', 'Sold as: One set
Contents: Feather Flag; Exhibition Floor Banner Stand', '47.500', 'assets/retail/alg-363.webp', '0', '0'),
('ALG-364', 'breakout-host-kit', 'exhibition-and-conference', 'Breakout Host Kit', 'Keep the breakout agenda, presentation remote and notes together.', 'Keep the breakout agenda, presentation remote and notes together. Each set includes Conference Folder, Wireless Presenter Pointer and A5 Notebook with Pen Loop.', 'Sold as: One set
Contents: Conference Folder; Wireless Presenter Pointer; A5 Notebook with Pen Loop', '10.950', 'assets/retail/alg-364.webp', '0', '0'),
('ALG-365', 'press-check-in-pack', 'exhibition-and-conference', 'Press Check-In Pack', 'Equip visiting press with a tote, lanyard and hardcover journal.', 'Equip visiting press with a tote, lanyard and hardcover journal. Each set includes Tote Bag for Visitors, Custom Lanyard 20mm and Hardcover Journal.', 'Sold as: One set
Contents: Tote Bag for Visitors; Custom Lanyard 20mm; Hardcover Journal', '4.700', 'assets/retail/alg-365.webp', '0', '0'),
('ALG-366', 'show-floor-cooling-pack', 'exhibition-and-conference', 'Show Floor Cooling Pack', 'Hand visitors a tote and a compact fan for a warm exhibition hall.', 'Hand visitors a tote and a compact fan for a warm exhibition hall. Each set includes Tote Bag for Visitors and Mini Hand Fan.', 'Sold as: One set
Contents: Tote Bag for Visitors; Mini Hand Fan', '1.050', 'assets/retail/alg-366.webp', '0', '0'),
('ALG-367', 'volunteer-shift-kit', 'exhibition-and-conference', 'Volunteer Shift Kit', 'Issue a cap, badge set and hand fan at the volunteer counter.', 'Issue a cap, badge set and hand fan at the volunteer counter. Each set includes Lanyard and Badge Set, Mini Hand Fan and Cotton Cap.', 'Sold as: One set
Contents: Lanyard and Badge Set; Mini Hand Fan; Cotton Cap', '5.200', 'assets/retail/alg-367.webp', '0', '0'),
('ALG-368', 'brochure-display-pair', 'exhibition-and-conference', 'Brochure Display Pair', 'Stand brochures beside a matching-size information card.', 'Stand brochures beside a matching-size information card. Each set includes Brochure Stand and Acrylic Tent Card Holder A6.', 'Sold as: One set
Contents: Brochure Stand; Acrylic Tent Card Holder A6', '17.950', 'assets/retail/alg-368.webp', '0', '0'),
('ALG-369', 'presentation-backdrop-kit', 'exhibition-and-conference', 'Presentation Backdrop Kit', 'Frame the presentation area with a backdrop stand and roll-up banner.', 'Frame the presentation area with a backdrop stand and roll-up banner. Each set includes Backdrop Stand Frame and Roll-Up Banner 85 x 200.', 'Sold as: One set
Contents: Backdrop Stand Frame; Roll-Up Banner 85 x 200', '40.850', 'assets/retail/alg-369.webp', '0', '0'),
('ALG-370', 'attendee-entry-set', 'exhibition-and-conference', 'Attendee Entry Set', 'Combine wristbands and lanyards for event check-in.', 'Combine wristbands and lanyards for event check-in. Each set includes Event Wristbands and Custom Lanyard 20mm.', 'Sold as: One set
Contents: Event Wristbands; Custom Lanyard 20mm', '0.950', 'assets/retail/alg-370.webp', '0', '0'),
('ALG-371', 'meeting-room-markers', 'exhibition-and-conference', 'Meeting Room Markers', 'Identify a meeting room and its host with two desk signs.', 'Identify a meeting room and its host with two desk signs. Each set includes Table Top Display Stand and Desk Name Plate.', 'Sold as: One set
Contents: Table Top Display Stand; Desk Name Plate', '11.400', 'assets/retail/alg-371.webp', '0', '0'),
('ALG-372', 'reception-feedback-pair', 'exhibition-and-conference', 'Reception Feedback Pair', 'Collect comments beside a sign explaining where to leave a card.', 'Collect comments beside a sign explaining where to leave a card. Each set includes Countertop Suggestion Box and Acrylic Tent Card Holder A6.', 'Sold as: One set
Contents: Countertop Suggestion Box; Acrylic Tent Card Holder A6', '10.000', 'assets/retail/alg-372.webp', '0', '0'),
('ALG-373', 'exhibitor-document-pack', 'exhibition-and-conference', 'Exhibitor Document Pack', 'Carry exhibitor paperwork in a document folder with a roller pen.', 'Carry exhibitor paperwork in a document folder with a roller pen. Each set includes Leather Document Folder and Metal Roller Pen.', 'Sold as: One set
Contents: Leather Document Folder; Metal Roller Pen', '13.000', 'assets/retail/alg-373.webp', '0', '0'),
('ALG-374', 'workshop-participant-set', 'exhibition-and-conference', 'Workshop Participant Set', 'Pack a notebook and highlighters in a visitor tote for hands-on sessions.', 'Pack a notebook and highlighters in a visitor tote for hands-on sessions. Each set includes A5 Notebook with Pen Loop, Highlighter Set and Tote Bag for Visitors.', 'Sold as: One set
Contents: A5 Notebook with Pen Loop; Highlighter Set; Tote Bag for Visitors', '5.950', 'assets/retail/alg-374.webp', '0', '0'),
('ALG-375', 'conference-cable-pouch', 'exhibition-and-conference', 'Conference Cable Pouch', 'Keep a USB drive and cable organiser in a small delegate pouch.', 'Keep a USB drive and cable organiser in a small delegate pouch. Each set includes Organic Cotton Pouch, Cable Organiser Set and Metal USB Flash Drive.', 'Sold as: One set
Contents: Organic Cotton Pouch; Cable Organiser Set; Metal USB Flash Drive', '8.550', 'assets/retail/alg-375.webp', '0', '0'),
('ALG-376', 'stand-staff-uniform-pair', 'exhibition-and-conference', 'Stand Staff Uniform Pair', 'A polo shirt and magnetic name badge identify stand staff.', 'A polo shirt and magnetic name badge identify stand staff. Each set includes Classic Polo Shirt and Name Badge with Magnet.', 'Sold as: One set
Contents: Classic Polo Shirt; Name Badge with Magnet', '9.700', 'assets/retail/alg-376.webp', '1', '0'),
('ALG-377', 'poster-session-kit', 'exhibition-and-conference', 'Poster Session Kit', 'Pair a poster frame with a presenter lanyard.', 'Pair a poster frame with a presenter lanyard. Each set includes Pull-Up Poster Frame and Custom Lanyard 20mm.', 'Sold as: One set
Contents: Pull-Up Poster Frame; Custom Lanyard 20mm', '13.600', 'assets/retail/alg-377.webp', '0', '0'),
('ALG-378', 'expo-directions-station', 'exhibition-and-conference', 'Expo Directions Station', 'Place a queue post beside a changeable poster for visitor directions.', 'Place a queue post beside a changeable poster for visitor directions. Each set includes Retractable Queue Belt Post and Pull-Up Poster Frame.', 'Sold as: One set
Contents: Retractable Queue Belt Post; Pull-Up Poster Frame', '28.500', 'assets/retail/alg-378.webp', '0', '0'),
('ALG-379', 'seminar-desk-set', 'exhibition-and-conference', 'Seminar Desk Set', 'Use the A6 holder for a session card and keep writing materials beside it.', 'Use the A6 holder for a session card and keep writing materials beside it. Each set includes Acrylic Tent Card Holder A6, A5 Notebook with Pen Loop and Brass Ballpoint Pen.', 'Sold as: One set
Contents: Acrylic Tent Card Holder A6; A5 Notebook with Pen Loop; Brass Ballpoint Pen', '8.750', 'assets/retail/alg-379.webp', '0', '0'),
('ALG-380', 'delegate-folder-and-badge-set', 'exhibition-and-conference', 'Delegate Folder and Badge Set', 'Keep a conference folder, badge set and page flags together.', 'Keep a conference folder, badge set and page flags together. Each set includes Conference Folder, Lanyard and Badge Set and Sticky Notes and Flag Set.', 'Sold as: One set
Contents: Conference Folder; Lanyard and Badge Set; Sticky Notes and Flag Set', '3.900', 'assets/retail/alg-380.webp', '0', '0'),
('ALG-381', 'slim-jewellery-travel-case', 'personal-accessories', 'Slim Jewellery Travel Case', 'A zipped case keeps rings and small jewellery together in hand luggage.', 'A zipped case keeps rings and small jewellery together in hand luggage. Sized for everyday carry or a small personal gift.', 'Size: 10 × 10 × 5 cm', '5.700', 'assets/retail/alg-381.webp', '0', '1'),
('ALG-382', 'felt-eyeglass-slip-sleeve', 'personal-accessories', 'Felt Eyeglass Slip Sleeve', 'A soft felt sleeve slips around folded glasses for the commute.', 'A soft felt sleeve slips around folded glasses for the commute. Sized for everyday carry or a small personal gift.', 'Material: Charcoal felt', '2.200', 'assets/retail/alg-382.webp', '0', '0'),
('ALG-383', 'loop-handle-coin-purse', 'personal-accessories', 'Loop Handle Coin Purse', 'A small zipped pouch with a wrist loop keeps coins and a locker key within reach.', 'A small zipped pouch with a wrist loop keeps coins and a locker key within reach. Sized for everyday carry or a small personal gift.', 'Size: 11 × 7 cm', '3.400', 'assets/retail/alg-383.webp', '0', '0'),
('ALG-384', 'pocket-valet-set', 'personal-accessories', 'Pocket Valet Set', 'Keep keys and business cards in two compact leather accessories.', 'Keep keys and business cards in two compact leather accessories. Each set includes Leather Key Holder and Leather Card Holder.', 'Sold as: One set
Contents: Leather Key Holder; Leather Card Holder', '7.150', 'assets/retail/alg-384.webp', '0', '0'),
('ALG-385', 'glasses-care-pouch-set', 'personal-accessories', 'Glasses Care Pouch Set', 'Pair a felt eyeglass sleeve with a screen-cleaning sticker for a day bag.', 'Pair a felt eyeglass sleeve with a screen-cleaning sticker for a day bag. Each set includes Felt Eyeglass Slip Sleeve and Phone Screen Cleaner Sticker.', 'Sold as: One set
Contents: Felt Eyeglass Slip Sleeve; Phone Screen Cleaner Sticker', '2.400', 'assets/retail/alg-385.webp', '0', '0'),
('ALG-386', 'travel-jewellery-and-mirror-pair', 'personal-accessories', 'Travel Jewellery and Mirror Pair', 'Check jewellery in a folding mirror and store it in its zipped case.', 'Check jewellery in a folding mirror and store it in its zipped case. Each set includes Slim Jewellery Travel Case and Foldable Mirror Compact.', 'Sold as: One set
Contents: Slim Jewellery Travel Case; Foldable Mirror Compact', '7.150', 'assets/retail/alg-386.webp', '0', '0'),
('ALG-387', 'coin-and-card-carry-set', 'personal-accessories', 'Coin and Card Carry Set', 'Carry coins and cards in separate pockets.', 'Carry coins and cards in separate pockets. Each set includes Loop Handle Coin Purse and Leather Card Holder.', 'Sold as: One set
Contents: Loop Handle Coin Purse; Leather Card Holder', '7.050', 'assets/retail/alg-387.webp', '0', '0'),
('ALG-388', 'daily-grooming-pouch', 'personal-accessories', 'Daily Grooming Pouch', 'Pack a folding brush and compact mirror in a cotton pouch.', 'Pack a folding brush and compact mirror in a cotton pouch. Each set includes Organic Cotton Pouch, Folding Hairbrush and Foldable Mirror Compact.', 'Sold as: One set
Contents: Organic Cotton Pouch; Folding Hairbrush; Foldable Mirror Compact', '6.450', 'assets/retail/alg-388.webp', '0', '0'),
('ALG-389', 'commuter-key-and-tag-set', 'personal-accessories', 'Commuter Key and Tag Set', 'Keep a leather key holder with a tracker tag for the commute.', 'Keep a leather key holder with a tracker tag for the commute. Each set includes Leather Key Holder and Bluetooth Tracker Tag.', 'Sold as: One set
Contents: Leather Key Holder; Bluetooth Tracker Tag', '8.550', 'assets/retail/alg-389.webp', '0', '0'),
('ALG-390', 'rainy-commute-pair', 'personal-accessories', 'Rainy Commute Pair', 'Carry the compact umbrella and everyday essentials in a cotton tote.', 'Carry the compact umbrella and everyday essentials in a cotton tote. Each set includes Compact Umbrella and Recycled Cotton Tote.', 'Sold as: One set
Contents: Compact Umbrella; Recycled Cotton Tote', '6.200', 'assets/retail/alg-390.webp', '0', '0'),
('ALG-391', 'passport-and-luggage-pair', 'personal-accessories', 'Passport and Luggage Pair', 'Match a passport wallet with luggage tags for a business trip.', 'Match a passport wallet with luggage tags for a business trip. Each set includes RFID Passport Wallet and Luggage Tag Set.', 'Sold as: One set
Contents: RFID Passport Wallet; Luggage Tag Set', '6.950', 'assets/retail/alg-391.webp', '0', '0'),
('ALG-392', 'wrist-and-pocket-set', 'personal-accessories', 'Wrist and Pocket Set', 'Pair a silicone wristband with a loop-handled coin purse.', 'Pair a silicone wristband with a loop-handled coin purse. Each set includes Silicone Wristband and Loop Handle Coin Purse.', 'Sold as: One set
Contents: Silicone Wristband; Loop Handle Coin Purse', '3.400', 'assets/retail/alg-392.webp', '0', '0'),
('ALG-393', 'travel-rest-pouch', 'personal-accessories', 'Travel Rest Pouch', 'Keep the eye mask and ear plugs in a separate cotton pouch.', 'Keep the eye mask and ear plugs in a separate cotton pouch. Each set includes Eye Mask and Ear Plug Set and Organic Cotton Pouch.', 'Sold as: One set
Contents: Eye Mask and Ear Plug Set; Organic Cotton Pouch', '4.950', 'assets/retail/alg-393.webp', '0', '0'),
('ALG-394', 'wallet-and-keyring-duo', 'personal-accessories', 'Wallet and Keyring Duo', 'Combine a bifold wallet with a bottle-opener keyring.', 'Combine a bifold wallet with a bottle-opener keyring. Each set includes Bifold Wallet and Metal Keyring Bottle Opener.', 'Sold as: One set
Contents: Bifold Wallet; Metal Keyring Bottle Opener', '8.250', 'assets/retail/alg-394.webp', '0', '0'),
('ALG-395', 'desk-to-dinner-grooming-set', 'personal-accessories', 'Desk-to-Dinner Grooming Set', 'Keep a nail care set and folding mirror together for travel.', 'Keep a nail care set and folding mirror together for travel. Each set includes Metal Nail Care Set and Foldable Mirror Compact.', 'Sold as: One set
Contents: Metal Nail Care Set; Foldable Mirror Compact', '5.300', 'assets/retail/alg-395.webp', '0', '0'),
('ALG-396', 'daily-reading-set', 'personal-accessories', 'Daily Reading Set', 'Carry glasses in felt and mark the current page with a metal bookmark.', 'Carry glasses in felt and mark the current page with a metal bookmark. Each set includes Felt Eyeglass Slip Sleeve and Engraved Metal Bookmark.', 'Sold as: One set
Contents: Felt Eyeglass Slip Sleeve; Engraved Metal Bookmark', '4.450', 'assets/retail/alg-396.webp', '0', '0'),
('ALG-397', 'pocket-tech-pair', 'personal-accessories', 'Pocket Tech Pair', 'Add a phone ring holder and a cleaning sticker to a device gift.', 'Add a phone ring holder and a cleaning sticker to a device gift. Each set includes Phone Ring Holder and Phone Screen Cleaner Sticker.', 'Sold as: One set
Contents: Phone Ring Holder; Phone Screen Cleaner Sticker', '1.150', 'assets/retail/alg-397.webp', '0', '0'),
('ALG-398', 'cabin-essentials-pair', 'personal-accessories', 'Cabin Essentials Pair', 'Combine a travel neck pillow with an eye mask and ear plugs.', 'Combine a travel neck pillow with an eye mask and ear plugs. Each set includes Travel Neck Pillow and Eye Mask and Ear Plug Set.', 'Sold as: One set
Contents: Travel Neck Pillow; Eye Mask and Ear Plug Set', '8.450', 'assets/retail/alg-398.webp', '0', '0'),
('ALG-399', 'travel-purse-organiser', 'personal-accessories', 'Travel Purse Organiser', 'Keep small change in a zipped purse and identify a bag with luggage tags.', 'Keep small change in a zipped purse and identify a bag with luggage tags. Each set includes Loop Handle Coin Purse and Luggage Tag Set.', 'Sold as: One set
Contents: Loop Handle Coin Purse; Luggage Tag Set', '5.900', 'assets/retail/alg-399.webp', '0', '0'),
('ALG-400', 'bag-strap-and-tag-duo', 'personal-accessories', 'Bag Strap and Tag Duo', 'Match a luggage strap with a pair of identification tags.', 'Match a luggage strap with a pair of identification tags. Each set includes Leather Luggage Strap and Luggage Tag Set.', 'Sold as: One set
Contents: Leather Luggage Strap; Luggage Tag Set', '5.150', 'assets/retail/alg-400.webp', '0', '0'),
('ALG-401', 'jewellery-travel-pouch-set', 'personal-accessories', 'Jewellery Travel Pouch Set', 'Separate jewellery from toiletries when packing an overnight bag.', 'Separate jewellery from toiletries when packing an overnight bag. Each set includes Slim Jewellery Travel Case and Toiletry Bag.', 'Sold as: One set
Contents: Slim Jewellery Travel Case; Toiletry Bag', '10.950', 'assets/retail/alg-401.webp', '0', '0'),
('ALG-402', 'hands-and-lips-pocket-kit', 'personal-accessories', 'Hands and Lips Pocket Kit', 'Keep sanitiser, lip balm and tissues together for the working day.', 'Keep sanitiser, lip balm and tissues together for the working day. Each set includes Hand Sanitiser Spray, Lip Balm Tube and Pocket Tissue Pack.', 'Sold as: One set
Contents: Hand Sanitiser Spray; Lip Balm Tube; Pocket Tissue Pack', '1.550', 'assets/retail/alg-402.webp', '0', '0'),
('ALG-403', 'handbag-mirror-set', 'personal-accessories', 'Handbag Mirror Set', 'A compact mirror and zipped coin purse fit into a small handbag.', 'A compact mirror and zipped coin purse fit into a small handbag. Each set includes Foldable Mirror Compact and Loop Handle Coin Purse.', 'Sold as: One set
Contents: Foldable Mirror Compact; Loop Handle Coin Purse', '4.950', 'assets/retail/alg-403.webp', '0', '0'),
('ALG-404', 'commuter-card-and-keys-pouch', 'personal-accessories', 'Commuter Card and Keys Pouch', 'Keep a card holder and key holder inside a cotton pouch.', 'Keep a card holder and key holder inside a cotton pouch. Each set includes Leather Card Holder, Leather Key Holder and Organic Cotton Pouch.', 'Sold as: One set
Contents: Leather Card Holder; Leather Key Holder; Organic Cotton Pouch', '9.800', 'assets/retail/alg-404.webp', '0', '0'),
('ALG-405', 'weekender-packing-pair', 'personal-accessories', 'Weekender Packing Pair', 'Separate clothes and toiletries inside a weekend bag.', 'Separate clothes and toiletries inside a weekend bag. Each set includes Packing Cube Set and Toiletry Bag.', 'Sold as: One set
Contents: Packing Cube Set; Toiletry Bag', '10.750', 'assets/retail/alg-405.webp', '0', '0'),
('ALG-406', 'keys-and-commute-umbrella-set', 'personal-accessories', 'Keys and Commute Umbrella Set', 'Pair a compact umbrella with a leather key holder for an everyday gift.', 'Pair a compact umbrella with a leather key holder for an everyday gift. Each set includes Leather Key Holder and Compact Umbrella.', 'Sold as: One set
Contents: Leather Key Holder; Compact Umbrella', '6.650', 'assets/retail/alg-406.webp', '0', '0'),
('ALG-407', 'travel-glasses-case-pair', 'personal-accessories', 'Travel Glasses Case Pair', 'Give sunglasses with their case and a separate felt sleeve for reading glasses.', 'Give sunglasses with their case and a separate felt sleeve for reading glasses. Each set includes Sunglasses with Case and Felt Eyeglass Slip Sleeve.', 'Sold as: One set
Contents: Sunglasses with Case; Felt Eyeglass Slip Sleeve', '7.300', 'assets/retail/alg-407.webp', '0', '0'),
('ALG-408', 'personal-cable-carry-kit', 'personal-accessories', 'Personal Cable Carry Kit', 'Carry cable ties and an organiser in a small pocket pouch.', 'Carry cable ties and an organiser in a small pocket pouch. Each set includes Cork Cable Wrap Trio, Cable Organiser Set and Organic Cotton Pouch.', 'Sold as: One set
Contents: Cork Cable Wrap Trio; Cable Organiser Set; Organic Cotton Pouch', '8.000', 'assets/retail/alg-408.webp', '0', '0'),
('ALG-409', 'leather-travel-document-set', 'personal-accessories', 'Leather Travel Document Set', 'Match a passport wallet and luggage strap for business travellers.', 'Match a passport wallet and luggage strap for business travellers. Each set includes RFID Passport Wallet and Leather Luggage Strap.', 'Sold as: One set
Contents: RFID Passport Wallet; Leather Luggage Strap', '6.750', 'assets/retail/alg-409.webp', '0', '0'),
('ALG-410', 'small-essentials-belt-set', 'personal-accessories', 'Small Essentials Belt Set', 'A money belt and coin purse keep travel cash organised.', 'A money belt and coin purse keep travel cash organised. Each set includes Money Belt and Loop Handle Coin Purse.', 'Sold as: One set
Contents: Money Belt; Loop Handle Coin Purse', '6.250', 'assets/retail/alg-410.webp', '0', '0'),
('ALG-411', 'brass-crescent-bookmark', 'thematic-and-seasonal-gifts', 'Brass Crescent Bookmark', 'A polished crescent clips over the edge of a book as a small Ramadan or Eid gift.', 'A polished crescent clips over the edge of a book as a small Ramadan or Eid gift. Pair with a gift or use on a seasonal display.', 'Finish: Brushed brass', '1.750', 'assets/retail/alg-411.webp', '0', '1'),
('ALG-412', 'palm-frond-ornament-pair', 'thematic-and-seasonal-gifts', 'Palm Frond Ornament Pair', 'Two palm-frond ornaments hang from ribbon loops for seasonal table and gift displays.', 'Two palm-frond ornaments hang from ribbon loops for seasonal table and gift displays. Pair with a gift or use on a seasonal display.', 'Contents: Two hanging ornaments', '3.600', 'assets/retail/alg-412.webp', '0', '0'),
('ALG-413', 'lantern-pattern-tealight-holder', 'thematic-and-seasonal-gifts', 'Lantern Pattern Tealight Holder', 'A pierced metal holder casts a geometric pattern from a single tealight.', 'A pierced metal holder casts a geometric pattern from a single tealight. Pair with a gift or use on a seasonal display.', 'Finish: Satin brass tone', '4.400', 'assets/retail/alg-413.webp', '0', '0'),
('ALG-414', 'ramadan-reading-gift', 'thematic-and-seasonal-gifts', 'Ramadan Reading Gift', 'Mark a reading journal with a brass crescent during Ramadan.', 'Mark a reading journal with a brass crescent during Ramadan. Each set includes Brass Crescent Bookmark and Hardcover Journal.', 'Sold as: One set
Contents: Brass Crescent Bookmark; Hardcover Journal', '5.000', 'assets/retail/alg-414.webp', '0', '0'),
('ALG-415', 'iftar-table-lantern-set', 'thematic-and-seasonal-gifts', 'Iftar Table Lantern Set', 'Set a lantern on a linen runner for an evening table.', 'Set a lantern on a linen runner for an evening table. Each set includes Ramadan Lantern and Linen Table Runner.', 'Sold as: One set
Contents: Ramadan Lantern; Linen Table Runner', '20.450', 'assets/retail/alg-415.webp', '0', '0'),
('ALG-416', 'eid-coffee-service-pair', 'thematic-and-seasonal-gifts', 'Eid Coffee Service Pair', 'Give Arabic coffee cups with Eid greeting cards.', 'Give Arabic coffee cups with Eid greeting cards. Each set includes Arabic Coffee Cup Set and Eid Mubarak Greeting Card Set.', 'Sold as: One set
Contents: Arabic Coffee Cup Set; Eid Mubarak Greeting Card Set', '14.750', 'assets/retail/alg-416.webp', '0', '0'),
('ALG-417', 'eid-dates-and-cards-set', 'thematic-and-seasonal-gifts', 'Eid Dates and Cards Set', 'Pair a dates and chocolate box with cards for Eid visits.', 'Pair a dates and chocolate box with cards for Eid visits. Each set includes Dates and Chocolate Gift Box and Eid Mubarak Greeting Card Set.', 'Sold as: One set
Contents: Dates and Chocolate Gift Box; Eid Mubarak Greeting Card Set', '14.250', 'assets/retail/alg-417.webp', '0', '0'),
('ALG-418', 'ramadan-evening-lights', 'thematic-and-seasonal-gifts', 'Ramadan Evening Lights', 'Pair a lantern with a smaller pierced tealight holder.', 'Pair a lantern with a smaller pierced tealight holder. Each set includes Ramadan Lantern and Lantern Pattern Tealight Holder.', 'Sold as: One set
Contents: Ramadan Lantern; Lantern Pattern Tealight Holder', '16.050', 'assets/retail/alg-418.webp', '0', '0'),
('ALG-419', 'palm-celebration-table-set', 'thematic-and-seasonal-gifts', 'Palm Celebration Table Set', 'Lay palm ornaments along a linen runner for a festive table.', 'Lay palm ornaments along a linen runner for a festive table. Each set includes Palm Frond Ornament Pair and Linen Table Runner.', 'Sold as: One set
Contents: Palm Frond Ornament Pair; Linen Table Runner', '11.950', 'assets/retail/alg-419.webp', '0', '0'),
('ALG-420', 'winter-tea-break-set', 'thematic-and-seasonal-gifts', 'Winter Tea Break Set', 'Pair an infuser mug with a knitted beanie for a winter giveaway.', 'Pair an infuser mug with a knitted beanie for a winter giveaway. Each set includes Tea Infuser Mug and Winter Beanie.', 'Sold as: One set
Contents: Tea Infuser Mug; Winter Beanie', '7.400', 'assets/retail/alg-420.webp', '0', '0'),
('ALG-421', 'summer-picnic-cooler-kit', 'thematic-and-seasonal-gifts', 'Summer Picnic Cooler Kit', 'Carry refreshments in a cooler bag with a beach towel for the outing.', 'Carry refreshments in a cooler bag with a beach towel for the outing. Each set includes Cabin Cooler Bag and Beach Towel.', 'Sold as: One set
Contents: Cabin Cooler Bag; Beach Towel', '11.400', 'assets/retail/alg-421.webp', '0', '0'),
('ALG-422', 'spring-sowing-notes-kit', 'thematic-and-seasonal-gifts', 'Spring Sowing Notes Kit', 'Pair a spring seed gift with a seed-paper notebook for planting notes.', 'Pair a spring seed gift with a seed-paper notebook for planting notes. Each set includes Spring Seed Gift Set and Seed Paper Notebook.', 'Sold as: One set
Contents: Spring Seed Gift Set; Seed Paper Notebook', '9.300', 'assets/retail/alg-422.webp', '0', '0'),
('ALG-423', 'graduation-keepsake-pair', 'thematic-and-seasonal-gifts', 'Graduation Keepsake Pair', 'Frame a graduation photo beside a commemorative pin.', 'Frame a graduation photo beside a commemorative pin. Each set includes Graduation Season Pin Set and Photo Frame with Plate.', 'Sold as: One set
Contents: Graduation Season Pin Set; Photo Frame with Plate', '10.000', 'assets/retail/alg-423.webp', '0', '0'),
('ALG-424', 'teacher-appreciation-desk-set', 'thematic-and-seasonal-gifts', 'Teacher Appreciation Desk Set', 'Give a teacher a notebook, brass pen and plantable pencils.', 'Give a teacher a notebook, brass pen and plantable pencils. Each set includes A5 Notebook with Pen Loop, Brass Ballpoint Pen and Plantable Pencil Set.', 'Sold as: One set
Contents: A5 Notebook with Pen Loop; Brass Ballpoint Pen; Plantable Pencil Set', '8.350', 'assets/retail/alg-424.webp', '0', '0'),
('ALG-425', 'year-end-reflection-set', 'thematic-and-seasonal-gifts', 'Year-End Reflection Set', 'Pair a hardcover journal with a New Year desk calendar.', 'Pair a hardcover journal with a New Year desk calendar. Each set includes Hardcover Journal and New Year Desk Calendar Set.', 'Sold as: One set
Contents: Hardcover Journal; New Year Desk Calendar Set', '11.900', 'assets/retail/alg-425.webp', '0', '0'),
('ALG-426', 'festive-candle-table-pair', 'thematic-and-seasonal-gifts', 'Festive Candle Table Pair', 'Set an autumn candle gift on a neutral linen runner.', 'Set an autumn candle gift on a neutral linen runner. Each set includes Autumn Candle Gift Box and Linen Table Runner.', 'Sold as: One set
Contents: Autumn Candle Gift Box; Linen Table Runner', '19.950', 'assets/retail/alg-426.webp', '0', '0'),
('ALG-427', 'family-eid-lantern-box', 'thematic-and-seasonal-gifts', 'Family Eid Lantern Box', 'Pair a decorative lantern with an Eid cookie and date tin.', 'Pair a decorative lantern with an Eid cookie and date tin. Each set includes Ramadan Lantern and Eid Cookie and Date Tin.', 'Sold as: One set
Contents: Ramadan Lantern; Eid Cookie and Date Tin', '19.950', 'assets/retail/alg-427.webp', '0', '0'),
('ALG-428', 'new-school-term-set', 'thematic-and-seasonal-gifts', 'New School Term Set', 'Give a student a notebook, wooden pencils and highlighters.', 'Give a student a notebook, wooden pencils and highlighters. Each set includes A5 Notebook with Pen Loop, Wooden Pencil Set and Highlighter Set.', 'Sold as: One set
Contents: A5 Notebook with Pen Loop; Wooden Pencil Set; Highlighter Set', '6.850', 'assets/retail/alg-428.webp', '0', '0'),
('ALG-429', 'valentine-tea-pair', 'thematic-and-seasonal-gifts', 'Valentine Tea Pair', 'Combine a rose gift box with a tea infuser mug.', 'Combine a rose gift box with a tea infuser mug. Each set includes Valentine Rose Gift Box and Tea Infuser Mug.', 'Sold as: One set
Contents: Valentine Rose Gift Box; Tea Infuser Mug', '15.500', 'assets/retail/alg-429.webp', '0', '0'),
('ALG-430', 'national-day-supporter-pack', 'thematic-and-seasonal-gifts', 'National Day Supporter Pack', 'Pair the National Day gift set with a cotton cap for an outdoor event.', 'Pair the National Day gift set with a cotton cap for an outdoor event. Each set includes National Day Gift Set and Cotton Cap.', 'Sold as: One set
Contents: National Day Gift Set; Cotton Cap', '7.400', 'assets/retail/alg-430.webp', '0', '0'),
('ALG-431', 'long-service-keepsake-set', 'thematic-and-seasonal-gifts', 'Long-Service Keepsake Set', 'Match a service pin with a frame for the anniversary photograph.', 'Match a service pin with a frame for the anniversary photograph. Each set includes Years of Service Pin and Photo Frame with Plate.', 'Sold as: One set
Contents: Years of Service Pin; Photo Frame with Plate', '8.100', 'assets/retail/alg-431.webp', '0', '0'),
('ALG-432', 'graduation-notes-set', 'thematic-and-seasonal-gifts', 'Graduation Notes Set', 'Add a journal and brass pen to a graduation pin gift.', 'Add a journal and brass pen to a graduation pin gift. Each set includes Graduation Season Pin Set, Hardcover Journal and Brass Ballpoint Pen.', 'Sold as: One set
Contents: Graduation Season Pin Set; Hardcover Journal; Brass Ballpoint Pen', '10.000', 'assets/retail/alg-432.webp', '0', '0'),
('ALG-433', 'holiday-baking-host-set', 'thematic-and-seasonal-gifts', 'Holiday Baking Host Set', 'A kitchen apron and table runner suit a seasonal host gift.', 'A kitchen apron and table runner suit a seasonal host gift. Each set includes Event Staff Apron and Linen Table Runner.', 'Sold as: One set
Contents: Event Staff Apron; Linen Table Runner', '13.100', 'assets/retail/alg-433.webp', '0', '0'),
('ALG-434', 'crescent-and-dates-pair', 'thematic-and-seasonal-gifts', 'Crescent and Dates Pair', 'Tuck a brass crescent bookmark alongside a dates and chocolate box.', 'Tuck a brass crescent bookmark alongside a dates and chocolate box. Each set includes Brass Crescent Bookmark and Dates and Chocolate Gift Box.', 'Sold as: One set
Contents: Brass Crescent Bookmark; Dates and Chocolate Gift Box', '11.650', 'assets/retail/alg-434.webp', '0', '0'),
('ALG-435', 'summer-sports-day-pack', 'thematic-and-seasonal-gifts', 'Summer Sports Day Pack', 'Bring a visor, cooling towel and sports bottle to summer sports day.', 'Bring a visor, cooling towel and sports bottle to summer sports day. Each set includes Visor Cap, Cooling Neck Towel and Stainless Sports Bottle.', 'Sold as: One set
Contents: Visor Cap; Cooling Neck Towel; Stainless Sports Bottle', '7.600', 'assets/retail/alg-435.webp', '0', '0'),
('ALG-436', 'new-year-planning-pair', 'thematic-and-seasonal-gifts', 'New Year Planning Pair', 'Start a new planning diary with a metal roller pen.', 'Start a new planning diary with a metal roller pen. Each set includes Planner Diary 2027 and Metal Roller Pen.', 'Sold as: One set
Contents: Planner Diary 2027; Metal Roller Pen', '8.250', 'assets/retail/alg-436.webp', '0', '0'),
('ALG-437', 'festive-coffee-table-trio', 'thematic-and-seasonal-gifts', 'Festive Coffee Table Trio', 'Combine coffee cups, palm ornaments and a tealight holder for a festive table.', 'Combine coffee cups, palm ornaments and a tealight holder for a festive table. Each set includes Arabic Coffee Cup Set, Palm Frond Ornament Pair and Lantern Pattern Tealight Holder.', 'Sold as: One set
Contents: Arabic Coffee Cup Set; Palm Frond Ornament Pair; Lantern Pattern Tealight Holder', '18.050', 'assets/retail/alg-437.webp', '0', '0'),
('ALG-438', 'winter-walk-gift', 'thematic-and-seasonal-gifts', 'Winter Walk Gift', 'Pack a beanie and a flask with cups for a cool-weather outing.', 'Pack a beanie and a flask with cups for a cool-weather outing. Each set includes Winter Beanie and Thermos Flask with Cups.', 'Sold as: One set
Contents: Winter Beanie; Thermos Flask with Cups', '14.750', 'assets/retail/alg-438.webp', '0', '0'),
('ALG-439', 'ramadan-host-thank-you-set', 'thematic-and-seasonal-gifts', 'Ramadan Host Thank-You Set', 'Give a host coffee cups, a crescent bookmark and Eid greetings.', 'Give a host coffee cups, a crescent bookmark and Eid greetings. Each set includes Arabic Coffee Cup Set, Brass Crescent Bookmark and Eid Mubarak Greeting Card Set.', 'Sold as: One set
Contents: Arabic Coffee Cup Set; Brass Crescent Bookmark; Eid Mubarak Greeting Card Set', '16.400', 'assets/retail/alg-439.webp', '0', '0'),
('ALG-440', 'seasonal-memory-set', 'thematic-and-seasonal-gifts', 'Seasonal Memory Set', 'Give an anniversary frame with a metal bookmark as a small keepsake.', 'Give an anniversary frame with a metal bookmark as a small keepsake. Each set includes Anniversary Gift Frame and Engraved Metal Bookmark.', 'Sold as: One set
Contents: Anniversary Gift Frame; Engraved Metal Bookmark', '11.400', 'assets/retail/alg-440.webp', '0', '0'),
('ALG-441', 'magnetic-parts-bowl', 'safety-gear-and-utility-tools', 'Magnetic Parts Bowl', 'A shallow magnetic bowl keeps small screws together while assembling a stand or a display.', 'A shallow magnetic bowl keeps small screws together while assembling a stand or a display. A practical addition to a team equipment station.', 'Diameter: 10 cm', '3.200', 'assets/retail/alg-441.webp', '0', '1'),
('ALG-442', 'pocket-spirit-level', 'safety-gear-and-utility-tools', 'Pocket Spirit Level', 'A compact level with horizontal and vertical vials helps align shelves and display signs.', 'A compact level with horizontal and vertical vials helps align shelves and display signs. A practical addition to a team equipment station.', 'Length: 10 cm', '2.600', 'assets/retail/alg-442.webp', '0', '0'),
('ALG-443', 'canvas-tool-roll', 'safety-gear-and-utility-tools', 'Canvas Tool Roll', 'Six stitched pockets hold small tools and roll up with two fabric ties.', 'Six stitched pockets hold small tools and roll up with two fabric ties. A practical addition to a team equipment station.', 'Material: Cotton canvas', '6.800', 'assets/retail/alg-443.webp', '0', '0'),
('ALG-444', 'bench-measuring-pair', 'safety-gear-and-utility-tools', 'Bench Measuring Pair', 'Pair a tape measure with a pocket level for setting out displays.', 'Pair a tape measure with a pocket level for setting out displays. Each set includes Tape Measure 5m and Pocket Spirit Level.', 'Sold as: One set
Contents: Tape Measure 5m; Pocket Spirit Level', '4.200', 'assets/retail/alg-444.webp', '0', '0'),
('ALG-445', 'workshop-parts-catcher-kit', 'safety-gear-and-utility-tools', 'Workshop Parts Catcher Kit', 'Keep small fixings in a magnetic dish and leather gloves close at hand.', 'Keep small fixings in a magnetic dish and leather gloves close at hand. Each set includes Magnetic Parts Bowl and Work Gloves Leather.', 'Sold as: One set
Contents: Magnetic Parts Bowl; Work Gloves Leather', '6.350', 'assets/retail/alg-445.webp', '1', '0'),
('ALG-446', 'display-install-tool-roll', 'safety-gear-and-utility-tools', 'Display Install Tool Roll', 'Carry measuring tools together when setting up display stands.', 'Carry measuring tools together when setting up display stands. Each set includes Canvas Tool Roll, Tape Measure 5m and Pocket Spirit Level.', 'Sold as: One set
Contents: Canvas Tool Roll; Tape Measure 5m; Pocket Spirit Level', '10.650', 'assets/retail/alg-446.webp', '0', '0'),
('ALG-447', 'hands-free-work-light-set', 'safety-gear-and-utility-tools', 'Hands-Free Work Light Set', 'Combine a headlamp with a hand torch for flexible task lighting.', 'Combine a headlamp with a hand torch for flexible task lighting. Each set includes Torch Headlamp and Pocket Torch Aluminium.', 'Sold as: One set
Contents: Torch Headlamp; Pocket Torch Aluminium', '6.250', 'assets/retail/alg-447.webp', '0', '0'),
('ALG-448', 'workshop-eye-and-ear-pair', 'safety-gear-and-utility-tools', 'Workshop Eye and Ear Pair', 'Keep clear goggles and ear defenders together in the workshop.', 'Keep clear goggles and ear defenders together in the workshop. Each set includes Safety Goggles Clear and Ear Defenders.', 'Sold as: One set
Contents: Safety Goggles Clear; Ear Defenders', '5.700', 'assets/retail/alg-448.webp', '0', '0'),
('ALG-449', 'outdoor-crew-visibility-set', 'safety-gear-and-utility-tools', 'Outdoor Crew Visibility Set', 'Issue a reflective vest with a wearable LED armband.', 'Issue a reflective vest with a wearable LED armband. Each set includes Reflective Safety Vest and LED Safety Armband.', 'Sold as: One set
Contents: Reflective Safety Vest; LED Safety Armband', '4.750', 'assets/retail/alg-449.webp', '1', '0'),
('ALG-450', 'work-glove-care-kit', 'safety-gear-and-utility-tools', 'Work Glove Care Kit', 'Pair leather work gloves with a hand cleaner pump for the workshop sink.', 'Pair leather work gloves with a hand cleaner pump for the workshop sink. Each set includes Work Gloves Leather and Hand Cleaner Gel Pump.', 'Sold as: One set
Contents: Work Gloves Leather; Hand Cleaner Gel Pump', '5.700', 'assets/retail/alg-450.webp', '1', '0'),
('ALG-451', 'site-measure-and-mark-set', 'safety-gear-and-utility-tools', 'Site Measure and Mark Set', 'Use a tape measure and wooden pencils for marking lengths.', 'Use a tape measure and wooden pencils for marking lengths. Each set includes Tape Measure 5m and Wooden Pencil Set.', 'Sold as: One set
Contents: Tape Measure 5m; Wooden Pencil Set', '3.250', 'assets/retail/alg-451.webp', '0', '0'),
('ALG-452', 'workshop-inspection-pouch', 'safety-gear-and-utility-tools', 'Workshop Inspection Pouch', 'Carry a level and pocket torch in a cotton pouch for routine checks.', 'Carry a level and pocket torch in a cotton pouch for routine checks. Each set includes Organic Cotton Pouch, Pocket Spirit Level and Pocket Torch Aluminium.', 'Sold as: One set
Contents: Organic Cotton Pouch; Pocket Spirit Level; Pocket Torch Aluminium', '7.800', 'assets/retail/alg-452.webp', '0', '0'),
('ALG-453', 'small-fixings-station', 'safety-gear-and-utility-tools', 'Small Fixings Station', 'A magnetic bowl and organiser tray keep bench parts in separate places.', 'A magnetic bowl and organiser tray keep bench parts in separate places. Each set includes Magnetic Parts Bowl and Desk Organiser Tray.', 'Sold as: One set
Contents: Magnetic Parts Bowl; Desk Organiser Tray', '11.100', 'assets/retail/alg-453.webp', '0', '0'),
('ALG-454', 'field-notes-tool-set', 'safety-gear-and-utility-tools', 'Field Notes Tool Set', 'Write measurements into a notebook with a brass ballpoint.', 'Write measurements into a notebook with a brass ballpoint. Each set includes A5 Notebook with Pen Loop, Tape Measure 5m and Brass Ballpoint Pen.', 'Sold as: One set
Contents: A5 Notebook with Pen Loop; Tape Measure 5m; Brass Ballpoint Pen', '8.650', 'assets/retail/alg-454.webp', '0', '0'),
('ALG-455', 'crew-check-in-utility-pack', 'safety-gear-and-utility-tools', 'Crew Check-In Utility Pack', 'Combine a reflective vest with an identification badge set.', 'Combine a reflective vest with an identification badge set. Each set includes Reflective Safety Vest and Lanyard and Badge Set.', 'Sold as: One set
Contents: Reflective Safety Vest; Lanyard and Badge Set', '5.250', 'assets/retail/alg-455.webp', '1', '0'),
('ALG-456', 'workshop-roll-and-light-pair', 'safety-gear-and-utility-tools', 'Workshop Roll and Light Pair', 'Keep a pocket torch beside the ties of a canvas tool roll.', 'Keep a pocket torch beside the ties of a canvas tool roll. Each set includes Canvas Tool Roll and Pocket Torch Aluminium.', 'Sold as: One set
Contents: Canvas Tool Roll; Pocket Torch Aluminium', '9.100', 'assets/retail/alg-456.webp', '0', '0'),
('ALG-457', 'jobsite-hydration-pair', 'safety-gear-and-utility-tools', 'Jobsite Hydration Pair', 'Pack a cooling neck towel and a sports bottle for a work break.', 'Pack a cooling neck towel and a sports bottle for a work break. Each set includes Cooling Neck Towel and Stainless Sports Bottle.', 'Sold as: One set
Contents: Cooling Neck Towel; Stainless Sports Bottle', '5.500', 'assets/retail/alg-457.webp', '0', '0'),
('ALG-458', 'clear-view-bench-kit', 'safety-gear-and-utility-tools', 'Clear View Bench Kit', 'Use clear goggles at a bench with a magnetic parts dish.', 'Use clear goggles at a bench with a magnetic parts dish. Each set includes Safety Goggles Clear and Magnetic Parts Bowl.', 'Sold as: One set
Contents: Safety Goggles Clear; Magnetic Parts Bowl', '4.750', 'assets/retail/alg-458.webp', '0', '0'),
('ALG-459', 'first-aid-station-marker-set', 'safety-gear-and-utility-tools', 'First Aid Station Marker Set', 'Pair a compact first aid kit with a holder for station information.', 'Pair a compact first aid kit with a holder for station information. Each set includes First Aid Kit Compact and Acrylic Tent Card Holder A6.', 'Sold as: One set
Contents: First Aid Kit Compact; Acrylic Tent Card Holder A6', '7.050', 'assets/retail/alg-459.webp', '0', '0'),
('ALG-460', 'event-steward-visibility-kit', 'safety-gear-and-utility-tools', 'Event Steward Visibility Kit', 'Equip a steward with a high-visibility polo and a whistle on a lanyard.', 'Equip a steward with a high-visibility polo and a whistle on a lanyard. Each set includes Hi-Vis Polo Shirt and Safety Whistle and Lanyard.', 'Sold as: One set
Contents: Hi-Vis Polo Shirt; Safety Whistle and Lanyard', '6.950', 'assets/retail/alg-460.webp', '1', '0'),
('ALG-461', 'pocket-measuring-trio', 'safety-gear-and-utility-tools', 'Pocket Measuring Trio', 'Combine a level, tape measure and folding ruler in a measuring gift.', 'Combine a level, tape measure and folding ruler in a measuring gift. Each set includes Pocket Spirit Level, Tape Measure 5m and Folding Ruler and Pen.', 'Sold as: One set
Contents: Pocket Spirit Level; Tape Measure 5m; Folding Ruler and Pen', '6.250', 'assets/retail/alg-461.webp', '0', '0'),
('ALG-462', 'hands-and-eyes-kit', 'safety-gear-and-utility-tools', 'Hands and Eyes Kit', 'Keep clear goggles and leather work gloves together.', 'Keep clear goggles and leather work gloves together. Each set includes Safety Goggles Clear and Work Gloves Leather.', 'Sold as: One set
Contents: Safety Goggles Clear; Work Gloves Leather', '5.050', 'assets/retail/alg-462.webp', '1', '0'),
('ALG-463', 'van-tool-storage-pair', 'safety-gear-and-utility-tools', 'Van Tool Storage Pair', 'Unroll tool pockets and use a magnetic dish for small parts.', 'Unroll tool pockets and use a magnetic dish for small parts. Each set includes Canvas Tool Roll and Magnetic Parts Bowl.', 'Sold as: One set
Contents: Canvas Tool Roll; Magnetic Parts Bowl', '9.500', 'assets/retail/alg-463.webp', '0', '0'),
('ALG-464', 'night-shift-carry-set', 'safety-gear-and-utility-tools', 'Night Shift Carry Set', 'Combine a reflective vest, headlamp and hand torch for a night shift.', 'Combine a reflective vest, headlamp and hand torch for a night shift. Each set includes Reflective Safety Vest, Torch Headlamp and Pocket Torch Aluminium.', 'Sold as: One set
Contents: Reflective Safety Vest; Torch Headlamp; Pocket Torch Aluminium', '9.600', 'assets/retail/alg-464.webp', '1', '0'),
('ALG-465', 'tool-bench-marking-set', 'safety-gear-and-utility-tools', 'Tool Bench Marking Set', 'Keep a pocket level, wooden ruler and pencils together at the bench.', 'Keep a pocket level, wooden ruler and pencils together at the bench. Each set includes Pocket Spirit Level, Wooden Ruler 30 cm and Wooden Pencil Set.', 'Sold as: One set
Contents: Pocket Spirit Level; Wooden Ruler 30 cm; Wooden Pencil Set', '4.400', 'assets/retail/alg-465.webp', '0', '0'),
('ALG-466', 'crew-wash-station-pair', 'safety-gear-and-utility-tools', 'Crew Wash Station Pair', 'Set out a cleaner pump and towel for the team wash station.', 'Set out a cleaner pump and towel for the team wash station. Each set includes Hand Cleaner Gel Pump and Embroidered Towel.', 'Sold as: One set
Contents: Hand Cleaner Gel Pump; Embroidered Towel', '9.050', 'assets/retail/alg-466.webp', '0', '0'),
('ALG-467', 'pocket-light-and-measure-set', 'safety-gear-and-utility-tools', 'Pocket Light and Measure Set', 'Carry a pocket torch and tape measure for site visits.', 'Carry a pocket torch and tape measure for site visits. Each set includes Pocket Torch Aluminium and Tape Measure 5m.', 'Sold as: One set
Contents: Pocket Torch Aluminium; Tape Measure 5m', '4.350', 'assets/retail/alg-467.webp', '0', '0'),
('ALG-468', 'workshop-kit-bag', 'safety-gear-and-utility-tools', 'Workshop Kit Bag', 'Pack a canvas tool roll with separate goggles and work gloves.', 'Pack a canvas tool roll with separate goggles and work gloves. Each set includes Canvas Tool Roll, Safety Goggles Clear and Work Gloves Leather.', 'Sold as: One set
Contents: Canvas Tool Roll; Safety Goggles Clear; Work Gloves Leather', '11.500', 'assets/retail/alg-468.webp', '1', '0'),
('ALG-469', 'outdoor-shift-break-kit', 'safety-gear-and-utility-tools', 'Outdoor Shift Break Kit', 'Pair a cooling neck towel with a flask and cups for shift breaks.', 'Pair a cooling neck towel with a flask and cups for shift breaks. Each set includes Cooling Neck Towel and Thermos Flask with Cups.', 'Sold as: One set
Contents: Cooling Neck Towel; Thermos Flask with Cups', '13.600', 'assets/retail/alg-469.webp', '0', '0'),
('ALG-470', 'event-route-crew-set', 'safety-gear-and-utility-tools', 'Event Route Crew Set', 'Give route stewards an LED armband and a whistle with a lanyard.', 'Give route stewards an LED armband and a whistle with a lanyard. Each set includes LED Safety Armband and Safety Whistle and Lanyard.', 'Sold as: One set
Contents: LED Safety Armband; Safety Whistle and Lanyard', '2.200', 'assets/retail/alg-470.webp', '0', '0'),
('ALG-471', 'cork-yoga-block', 'active-lifestyle-and-sports-gear', 'Cork Yoga Block', 'A firm cork block gives yoga groups a compact prop for studio sessions.', 'A firm cork block gives yoga groups a compact prop for studio sessions. Order as a giveaway for studio sessions, pool days or team activities.', 'Size: 23 × 15 × 8 cm', '3.900', 'assets/retail/alg-471.webp', '0', '1'),
('ALG-472', 'mesh-ball-carry-sack', 'active-lifestyle-and-sports-gear', 'Mesh Ball Carry Sack', 'A drawcord mesh sack carries team balls between the equipment store and the pitch.', 'A drawcord mesh sack carries team balls between the equipment store and the pitch. Order as a giveaway for studio sessions, pool days or team activities.', 'Closure: Drawstring', '3.500', 'assets/retail/alg-472.webp', '0', '0'),
('ALG-473', 'silicone-swim-cap', 'active-lifestyle-and-sports-gear', 'Silicone Swim Cap', 'A smooth silicone swimming cap packs flat in a pool or training bag.', 'A smooth silicone swimming cap packs flat in a pool or training bag. Order as a giveaway for studio sessions, pool days or team activities.', 'Size: Adult', '2.400', 'assets/retail/alg-473.webp', '0', '0'),
('ALG-474', 'studio-stretch-pair', 'active-lifestyle-and-sports-gear', 'Studio Stretch Pair', 'Pair a yoga mat with a cork block for studio classes.', 'Pair a yoga mat with a cork block for studio classes. Each set includes Yoga Mat and Cork Yoga Block.', 'Sold as: One set
Contents: Yoga Mat; Cork Yoga Block', '12.250', 'assets/retail/alg-474.webp', '0', '0'),
('ALG-475', 'pool-session-kit', 'active-lifestyle-and-sports-gear', 'Pool Session Kit', 'Pack a silicone swim cap with a gym towel set for the pool.', 'Pack a silicone swim cap with a gym towel set for the pool. Each set includes Silicone Swim Cap and Gym Towel Set.', 'Sold as: One set
Contents: Silicone Swim Cap; Gym Towel Set', '8.000', 'assets/retail/alg-475.webp', '0', '0'),
('ALG-476', 'training-bands-and-bag', 'active-lifestyle-and-sports-gear', 'Training Bands and Bag', 'Carry resistance bands to training in a drawstring gym bag.', 'Carry resistance bands to training in a drawstring gym bag. Each set includes Resistance Bands Set and Gym Drawstring Bag.', 'Sold as: One set
Contents: Resistance Bands Set; Gym Drawstring Bag', '7.600', 'assets/retail/alg-476.webp', '0', '0'),
('ALG-477', 'match-day-ball-kit', 'active-lifestyle-and-sports-gear', 'Match Day Ball Kit', 'Carry a football to the pitch in a mesh ball sack.', 'Carry a football to the pitch in a mesh ball sack. Each set includes Mesh Ball Carry Sack and Football.', 'Sold as: One set
Contents: Mesh Ball Carry Sack; Football', '8.550', 'assets/retail/alg-477.webp', '0', '0'),
('ALG-478', 'court-practice-ball-set', 'active-lifestyle-and-sports-gear', 'Court Practice Ball Set', 'Pair a basketball with a mesh carry sack for court sessions.', 'Pair a basketball with a mesh carry sack for court sessions. Each set includes Mesh Ball Carry Sack and Basketball.', 'Sold as: One set
Contents: Mesh Ball Carry Sack; Basketball', '9.500', 'assets/retail/alg-478.webp', '0', '0'),
('ALG-479', 'trail-walk-hydration-set', 'active-lifestyle-and-sports-gear', 'Trail Walk Hydration Set', 'Carry an insulated gym bottle in a walking backpack.', 'Carry an insulated gym bottle in a walking backpack. Each set includes Walking Backpack 15L and Insulated Gym Bottle 750ml.', 'Sold as: One set
Contents: Walking Backpack 15L; Insulated Gym Bottle 750ml', '14.250', 'assets/retail/alg-479.webp', '0', '0'),
('ALG-480', 'running-rhythm-kit', 'active-lifestyle-and-sports-gear', 'Running Rhythm Kit', 'Keep a phone in an armband and hair in place with a sports headband.', 'Keep a phone in an armband and hair in place with a sports headband. Each set includes Running Armband and Sports Headband.', 'Sold as: One set
Contents: Running Armband; Sports Headband', '4.200', 'assets/retail/alg-480.webp', '0', '0'),
('ALG-481', 'skipping-session-set', 'active-lifestyle-and-sports-gear', 'Skipping Session Set', 'Pack a skipping rope and a cooling towel for a gym session.', 'Pack a skipping rope and a cooling towel for a gym session. Each set includes Skipping Rope and Cooling Towel.', 'Sold as: One set
Contents: Skipping Rope; Cooling Towel', '4.750', 'assets/retail/alg-481.webp', '0', '0'),
('ALG-482', 'poolside-towel-bag', 'active-lifestyle-and-sports-gear', 'Poolside Towel Bag', 'Carry a swim cap and beach towel in a drawstring bag.', 'Carry a swim cap and beach towel in a drawstring bag. Each set includes Silicone Swim Cap, Beach Towel and Gym Drawstring Bag.', 'Sold as: One set
Contents: Silicone Swim Cap; Beach Towel; Gym Drawstring Bag', '10.350', 'assets/retail/alg-482.webp', '0', '0'),
('ALG-483', 'warm-up-band-set', 'active-lifestyle-and-sports-gear', 'Warm-Up Band Set', 'Combine resistance bands with a cork block for warm-up routines.', 'Combine resistance bands with a cork block for warm-up routines. Each set includes Resistance Bands Set and Cork Yoga Block.', 'Sold as: One set
Contents: Resistance Bands Set; Cork Yoga Block', '8.950', 'assets/retail/alg-483.webp', '0', '0'),
('ALG-484', 'desk-break-training-kit', 'active-lifestyle-and-sports-gear', 'Desk Break Training Kit', 'Keep a grip strengthener and resistance bands at hand for short breaks.', 'Keep a grip strengthener and resistance bands at hand for short breaks. Each set includes Hand Grip Strengthener and Resistance Bands Set.', 'Sold as: One set
Contents: Hand Grip Strengthener; Resistance Bands Set', '7.600', 'assets/retail/alg-484.webp', '0', '0'),
('ALG-485', 'recovery-mat-and-roller', 'active-lifestyle-and-sports-gear', 'Recovery Mat and Roller', 'Pair a mat with a foam roller for post-session stretching.', 'Pair a mat with a foam roller for post-session stretching. Each set includes Yoga Mat and Foam Roller.', 'Sold as: One set
Contents: Yoga Mat; Foam Roller', '15.700', 'assets/retail/alg-485.webp', '0', '0'),
('ALG-486', 'court-hydration-pair', 'active-lifestyle-and-sports-gear', 'Court Hydration Pair', 'Bring a sports water bottle with a pair of badminton rackets.', 'Bring a sports water bottle with a pair of badminton rackets. Each set includes Badminton Racket Pair and Sports Water Bottle with Handle.', 'Sold as: One set
Contents: Badminton Racket Pair; Sports Water Bottle with Handle', '13.600', 'assets/retail/alg-486.webp', '0', '0'),
('ALG-487', 'walkathon-crew-set', 'active-lifestyle-and-sports-gear', 'Walkathon Crew Set', 'Issue a pedometer watch, visor and steel bottle for a group walk.', 'Issue a pedometer watch, visor and steel bottle for a group walk. Each set includes Pedometer Watch, Visor Cap and Stainless Sports Bottle.', 'Sold as: One set
Contents: Pedometer Watch; Visor Cap; Stainless Sports Bottle', '9.200', 'assets/retail/alg-487.webp', '0', '0'),
('ALG-488', 'team-pitch-carry-kit', 'active-lifestyle-and-sports-gear', 'Team Pitch Carry Kit', 'Pack a football in a mesh sack and add a cotton sweatband.', 'Pack a football in a mesh sack and add a cotton sweatband. Each set includes Mesh Ball Carry Sack, Football and Cotton Wristband Sweatband.', 'Sold as: One set
Contents: Mesh Ball Carry Sack; Football; Cotton Wristband Sweatband', '9.300', 'assets/retail/alg-488.webp', '0', '0'),
('ALG-489', 'indoor-cycle-towel-set', 'active-lifestyle-and-sports-gear', 'Indoor Cycle Towel Set', 'Place gym towels beside a shaker bottle for indoor training.', 'Place gym towels beside a shaker bottle for indoor training. Each set includes Gym Towel Set and Shaker Bottle.', 'Sold as: One set
Contents: Gym Towel Set; Shaker Bottle', '8.350', 'assets/retail/alg-489.webp', '0', '0'),
('ALG-490', 'studio-class-bag', 'active-lifestyle-and-sports-gear', 'Studio Class Bag', 'Bring a drawstring bag alongside a yoga mat and cork block.', 'Bring a drawstring bag alongside a yoga mat and cork block. Each set includes Yoga Mat, Gym Drawstring Bag and Cork Yoga Block.', 'Sold as: One set
Contents: Yoga Mat; Gym Drawstring Bag; Cork Yoga Block', '14.650', 'assets/retail/alg-490.webp', '0', '0'),
('ALG-491', 'runners-refill-pair', 'active-lifestyle-and-sports-gear', 'Runners Refill Pair', 'Pair a running armband with a handled sports bottle.', 'Pair a running armband with a handled sports bottle. Each set includes Running Armband and Sports Water Bottle with Handle.', 'Sold as: One set
Contents: Running Armband; Sports Water Bottle with Handle', '6.650', 'assets/retail/alg-491.webp', '0', '0'),
('ALG-492', 'weekend-pool-set', 'active-lifestyle-and-sports-gear', 'Weekend Pool Set', 'Keep a cap, cooling towel and toiletry bag together for swim days.', 'Keep a cap, cooling towel and toiletry bag together for swim days. Each set includes Silicone Swim Cap, Cooling Towel and Toiletry Bag.', 'Sold as: One set
Contents: Silicone Swim Cap; Cooling Towel; Toiletry Bag', '9.900', 'assets/retail/alg-492.webp', '0', '0'),
('ALG-493', 'sports-day-officials-kit', 'active-lifestyle-and-sports-gear', 'Sports Day Officials Kit', 'Equip an official with a whistle on a lanyard and a sun visor.', 'Equip an official with a whistle on a lanyard and a sun visor. Each set includes Safety Whistle and Lanyard and Visor Cap.', 'Sold as: One set
Contents: Safety Whistle and Lanyard; Visor Cap', '2.850', 'assets/retail/alg-493.webp', '0', '0'),
('ALG-494', 'strength-circuit-pack', 'active-lifestyle-and-sports-gear', 'Strength Circuit Pack', 'Pack resistance bands and a grip strengthener in a gym bag.', 'Pack resistance bands and a grip strengthener in a gym bag. Each set includes Resistance Bands Set, Hand Grip Strengthener and Gym Drawstring Bag.', 'Sold as: One set
Contents: Resistance Bands Set; Hand Grip Strengthener; Gym Drawstring Bag', '10.000', 'assets/retail/alg-494.webp', '0', '0'),
('ALG-495', 'beach-games-duffel', 'active-lifestyle-and-sports-gear', 'Beach Games Duffel', 'Pack a beach towel and football in a sports duffel.', 'Pack a beach towel and football in a sports duffel. Each set includes Sports Duffel Bag, Beach Towel and Football.', 'Sold as: One set
Contents: Sports Duffel Bag; Beach Towel; Football', '19.950', 'assets/retail/alg-495.webp', '0', '0'),
('ALG-496', 'match-day-cooldown-set', 'active-lifestyle-and-sports-gear', 'Match Day Cooldown Set', 'Pair a cooling towel and sports headband with an insulated bottle.', 'Pair a cooling towel and sports headband with an insulated bottle. Each set includes Cooling Towel, Sports Headband and Insulated Gym Bottle 750ml.', 'Sold as: One set
Contents: Cooling Towel; Sports Headband; Insulated Gym Bottle 750ml', '9.400', 'assets/retail/alg-496.webp', '0', '0'),
('ALG-497', 'group-walk-essentials', 'active-lifestyle-and-sports-gear', 'Group Walk Essentials', 'Carry a neck towel and visor with a walking backpack.', 'Carry a neck towel and visor with a walking backpack. Each set includes Walking Backpack 15L, Cooling Neck Towel and Visor Cap.', 'Sold as: One set
Contents: Walking Backpack 15L; Cooling Neck Towel; Visor Cap', '11.900', 'assets/retail/alg-497.webp', '0', '0'),
('ALG-498', 'gym-locker-pair', 'active-lifestyle-and-sports-gear', 'Gym Locker Pair', 'Keep towels and a small coin purse with locker essentials.', 'Keep towels and a small coin purse with locker essentials. Each set includes Gym Towel Set and Loop Handle Coin Purse.', 'Sold as: One set
Contents: Gym Towel Set; Loop Handle Coin Purse', '8.950', 'assets/retail/alg-498.webp', '0', '0'),
('ALG-499', 'court-practice-duffel', 'active-lifestyle-and-sports-gear', 'Court Practice Duffel', 'Pack badminton rackets and gym towels with a sports duffel.', 'Pack badminton rackets and gym towels with a sports duffel. Each set includes Sports Duffel Bag, Badminton Racket Pair and Gym Towel Set.', 'Sold as: One set
Contents: Sports Duffel Bag; Badminton Racket Pair; Gym Towel Set', '24.700', 'assets/retail/alg-499.webp', '0', '0'),
('ALG-500', 'outdoor-stretch-kit', 'active-lifestyle-and-sports-gear', 'Outdoor Stretch Kit', 'Bring a mat, resistance bands and a steel bottle to outdoor sessions.', 'Bring a mat, resistance bands and a steel bottle to outdoor sessions. Each set includes Yoga Mat, Resistance Bands Set and Stainless Sports Bottle.', 'Sold as: One set
Contents: Yoga Mat; Resistance Bands Set; Stainless Sports Bottle', '17.600', 'assets/retail/alg-500.webp', '0', '0'),
('ALG-501', 'meeting-table-still-water', 'custom-bottled-water', 'Meeting Table Still Water', 'Case of 24 small still-water bottles for meetings and registration tables.', 'Case of 24 small still-water bottles for meetings and registration tables. The photograph shows one sample bottle. Each order unit is a complete case.', 'Case: 24 × 330 ml', '5.400', 'assets/retail/alg-501.webp', '0', '1'),
('ALG-502', 'glass-dining-still-water', 'custom-bottled-water', 'Glass Dining Still Water', 'Case of 12 glass still-water bottles for table service.', 'Case of 12 glass still-water bottles for table service. The photograph shows one sample bottle. Each order unit is a complete case.', 'Case: 12 × 500 ml', '7.800', 'assets/retail/alg-502.webp', '0', '0'),
('ALG-503', 'sparkling-reception-water', 'custom-bottled-water', 'Sparkling Reception Water', 'Case of 12 green-glass sparkling-water bottles for receptions.', 'Case of 12 green-glass sparkling-water bottles for receptions. The photograph shows one sample bottle. Each order unit is a complete case.', 'Case: 12 × 330 ml', '7.200', 'assets/retail/alg-503.webp', '0', '0'),
('ALG-504', 'palm-court-glass-still-water-case', 'custom-bottled-water', 'Palm Court Glass Still Water Case', 'Palm Court label design for a dining room, supplied as a case of 12 × 500 ml.', 'Palm Court label design for a dining room, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Palm Court
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-504.webp', '0', '0'),
('ALG-505', 'tide-line-sparkling-water-case', 'custom-bottled-water', 'Tide Line Sparkling Water Case', 'Tide Line label design for a coastal reception, supplied as a case of 12 × 330 ml.', 'Tide Line label design for a coastal reception, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Tide Line
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-505.webp', '0', '0'),
('ALG-506', 'workshop-grid-still-water-case', 'custom-bottled-water', 'Workshop Grid Still Water Case', 'Workshop Grid label design for a team workshop, supplied as a case of 24 × 330 ml.', 'Workshop Grid label design for a team workshop, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Workshop Grid
Water: 330 ml still water', '6.000', 'assets/retail/alg-506.webp', '0', '0'),
('ALG-507', 'sandstone-arch-glass-still-water-case', 'custom-bottled-water', 'Sandstone Arch Glass Still Water Case', 'Sandstone Arch label design for a gallery opening, supplied as a case of 12 × 500 ml.', 'Sandstone Arch label design for a gallery opening, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Sandstone Arch
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-507.webp', '0', '0'),
('ALG-508', 'night-garden-sparkling-water-case', 'custom-bottled-water', 'Night Garden Sparkling Water Case', 'Night Garden label design for a evening reception, supplied as a case of 12 × 330 ml.', 'Night Garden label design for a evening reception, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Night Garden
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-508.webp', '0', '0'),
('ALG-509', 'track-day-still-water-case', 'custom-bottled-water', 'Track Day Still Water Case', 'Track Day label design for a sports day, supplied as a case of 24 × 330 ml.', 'Track Day label design for a sports day, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Track Day
Water: 330 ml still water', '6.000', 'assets/retail/alg-509.webp', '0', '0'),
('ALG-510', 'pearl-dot-glass-still-water-case', 'custom-bottled-water', 'Pearl Dot Glass Still Water Case', 'Pearl Dot label design for a guest suite, supplied as a case of 12 × 500 ml.', 'Pearl Dot label design for a guest suite, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Pearl Dot
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-510.webp', '0', '0'),
('ALG-511', 'olive-branch-glass-still-water-case', 'custom-bottled-water', 'Olive Branch Glass Still Water Case', 'Olive Branch label design for a wedding table, supplied as a case of 12 × 500 ml.', 'Olive Branch label design for a wedding table, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Olive Branch
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-511.webp', '0', '0'),
('ALG-512', 'lantern-light-still-water-case', 'custom-bottled-water', 'Lantern Light Still Water Case', 'Lantern Light label design for a iftar table, supplied as a case of 24 × 330 ml.', 'Lantern Light label design for a iftar table, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Lantern Light
Water: 330 ml still water', '6.000', 'assets/retail/alg-512.webp', '0', '0'),
('ALG-513', 'courtyard-tile-still-water-case', 'custom-bottled-water', 'Courtyard Tile Still Water Case', 'Courtyard Tile label design for a conference lunch, supplied as a case of 24 × 330 ml.', 'Courtyard Tile label design for a conference lunch, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Courtyard Tile
Water: 330 ml still water', '6.000', 'assets/retail/alg-513.webp', '0', '0'),
('ALG-514', 'soft-horizon-still-water-case', 'custom-bottled-water', 'Soft Horizon Still Water Case', 'Soft Horizon label design for a morning briefing, supplied as a case of 24 × 330 ml.', 'Soft Horizon label design for a morning briefing, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Soft Horizon
Water: 330 ml still water', '6.000', 'assets/retail/alg-514.webp', '0', '0'),
('ALG-515', 'copper-arc-sparkling-water-case', 'custom-bottled-water', 'Copper Arc Sparkling Water Case', 'Copper Arc label design for a awards dinner, supplied as a case of 12 × 330 ml.', 'Copper Arc label design for a awards dinner, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Copper Arc
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-515.webp', '0', '0'),
('ALG-516', 'field-notes-still-water-case', 'custom-bottled-water', 'Field Notes Still Water Case', 'Field Notes label design for a outdoor workshop, supplied as a case of 24 × 330 ml.', 'Field Notes label design for a outdoor workshop, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Field Notes
Water: 330 ml still water', '6.000', 'assets/retail/alg-516.webp', '0', '0'),
('ALG-517', 'ribbon-run-still-water-case', 'custom-bottled-water', 'Ribbon Run Still Water Case', 'Ribbon Run label design for a race finish, supplied as a case of 24 × 330 ml.', 'Ribbon Run label design for a race finish, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Ribbon Run
Water: 330 ml still water', '6.000', 'assets/retail/alg-517.webp', '0', '0'),
('ALG-518', 'open-studio-glass-still-water-case', 'custom-bottled-water', 'Open Studio Glass Still Water Case', 'Open Studio label design for a design showcase, supplied as a case of 12 × 500 ml.', 'Open Studio label design for a design showcase, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Open Studio
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-518.webp', '0', '0'),
('ALG-519', 'citrus-grove-sparkling-water-case', 'custom-bottled-water', 'Citrus Grove Sparkling Water Case', 'Citrus Grove label design for a summer lunch, supplied as a case of 12 × 330 ml.', 'Citrus Grove label design for a summer lunch, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Citrus Grove
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-519.webp', '0', '0'),
('ALG-520', 'indigo-night-sparkling-water-case', 'custom-bottled-water', 'Indigo Night Sparkling Water Case', 'Indigo Night label design for a evening gala, supplied as a case of 12 × 330 ml.', 'Indigo Night label design for a evening gala, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Indigo Night
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-520.webp', '0', '0'),
('ALG-521', 'welcome-wave-still-water-case', 'custom-bottled-water', 'Welcome Wave Still Water Case', 'Welcome Wave label design for a visitor welcome, supplied as a case of 24 × 330 ml.', 'Welcome Wave label design for a visitor welcome, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Welcome Wave
Water: 330 ml still water', '6.000', 'assets/retail/alg-521.webp', '0', '0'),
('ALG-522', 'stone-steps-glass-still-water-case', 'custom-bottled-water', 'Stone Steps Glass Still Water Case', 'Stone Steps label design for a architecture tour, supplied as a case of 12 × 500 ml.', 'Stone Steps label design for a architecture tour, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Stone Steps
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-522.webp', '0', '0'),
('ALG-523', 'island-sail-sparkling-water-case', 'custom-bottled-water', 'Island Sail Sparkling Water Case', 'Island Sail label design for a marina reception, supplied as a case of 12 × 330 ml.', 'Island Sail label design for a marina reception, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Island Sail
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-523.webp', '0', '0'),
('ALG-524', 'petal-fold-glass-still-water-case', 'custom-bottled-water', 'Petal Fold Glass Still Water Case', 'Petal Fold label design for a spring celebration, supplied as a case of 12 × 500 ml.', 'Petal Fold label design for a spring celebration, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Petal Fold
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-524.webp', '0', '0'),
('ALG-525', 'sand-dune-still-water-case', 'custom-bottled-water', 'Sand Dune Still Water Case', 'Sand Dune label design for a desert retreat, supplied as a case of 24 × 330 ml.', 'Sand Dune label design for a desert retreat, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Sand Dune
Water: 330 ml still water', '6.000', 'assets/retail/alg-525.webp', '0', '0'),
('ALG-526', 'finish-line-still-water-case', 'custom-bottled-water', 'Finish Line Still Water Case', 'Finish Line label design for a team relay, supplied as a case of 24 × 330 ml.', 'Finish Line label design for a team relay, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Finish Line
Water: 330 ml still water', '6.000', 'assets/retail/alg-526.webp', '0', '0'),
('ALG-527', 'winter-pines-sparkling-water-case', 'custom-bottled-water', 'Winter Pines Sparkling Water Case', 'Winter Pines label design for a year-end lunch, supplied as a case of 12 × 330 ml.', 'Winter Pines label design for a year-end lunch, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 330 ml
Label design: Winter Pines
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-527.webp', '0', '0'),
('ALG-528', 'woven-line-glass-still-water-case', 'custom-bottled-water', 'Woven Line Glass Still Water Case', 'Woven Line label design for a craft market, supplied as a case of 12 × 500 ml.', 'Woven Line label design for a craft market, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Woven Line
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-528.webp', '0', '0'),
('ALG-529', 'sunrise-band-still-water-case', 'custom-bottled-water', 'Sunrise Band Still Water Case', 'Sunrise Band label design for a breakfast meeting, supplied as a case of 24 × 330 ml.', 'Sunrise Band label design for a breakfast meeting, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 24 × 330 ml
Label design: Sunrise Band
Water: 330 ml still water', '6.000', 'assets/retail/alg-529.webp', '0', '0'),
('ALG-530', 'harbour-blue-glass-still-water-case', 'custom-bottled-water', 'Harbour Blue Glass Still Water Case', 'Harbour Blue label design for a client dinner, supplied as a case of 12 × 500 ml.', 'Harbour Blue label design for a client dinner, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. The unit price covers one case.', 'Case: 12 × 500 ml
Label design: Harbour Blue
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-530.webp', '0', '0'),
('ALG-531', 'oxford-button-down-shirt', 'apparel-and-headwear', 'Oxford Button-Down Shirt', 'A light blue long-sleeve Oxford shirt with a button-down collar and a chest pocket.', 'A light blue long-sleeve Oxford shirt with a button-down collar and a chest pocket. Select a garment size for each order line.', 'Fabric: Cotton Oxford', '12.500', 'assets/retail/alg-531.webp', '1', '1'),
('ALG-532', 'cotton-twill-overshirt', 'apparel-and-headwear', 'Cotton Twill Overshirt', 'An olive twill overshirt with two chest pockets layers over a team T-shirt.', 'An olive twill overshirt with two chest pockets layers over a team T-shirt. Select a garment size for each order line.', 'Fabric: Cotton twill', '16.000', 'assets/retail/alg-532.webp', '1', '0'),
('ALG-533', 'ribbed-knit-polo', 'apparel-and-headwear', 'Ribbed Knit Polo', 'A short-sleeve sand knit polo pairs a textured body with a soft open collar.', 'A short-sleeve sand knit polo pairs a textured body with a soft open collar. Select a garment size for each order line.', 'Fabric: Ribbed cotton blend', '11.750', 'assets/retail/alg-533.webp', '1', '0'),
('ALG-534', 'kraft-bottle-carry-carton', 'product-packaging', 'Kraft Bottle Carry Carton', 'A single-bottle folding carton has a die-cut carry handle and a tall rectangular profile.', 'A single-bottle folding carton has a die-cut carry handle and a tall rectangular profile. Supplied empty for filling with your own gift.', 'Format: Single bottle', '1.350', 'assets/retail/alg-534.webp', '0', '1'),
('ALG-535', 'sliding-drawer-gift-box', 'product-packaging', 'Sliding Drawer Gift Box', 'A rigid drawer slides from a navy sleeve using a small ribbon pull.', 'A rigid drawer slides from a navy sleeve using a small ribbon pull. Supplied empty for filling with your own gift.', 'Size: 20 × 12 × 5 cm', '2.800', 'assets/retail/alg-535.webp', '0', '0'),
('ALG-536', 'pillow-favour-carton', 'product-packaging', 'Pillow Favour Carton', 'A small curved kraft carton folds around an event favour without a separate lid.', 'A small curved kraft carton folds around an event favour without a separate lid. Supplied empty for filling with your own gift.', 'Size: 12 × 8 cm', '0.420', 'assets/retail/alg-536.webp', '0', '0'),
('ALG-537', 'tissue-wrap-sheet-pack', 'product-packaging', 'Tissue Wrap Sheet Pack', 'Ten translucent ivory sheets wrap small gifts or line a presentation box.', 'Ten translucent ivory sheets wrap small gifts or line a presentation box. Supplied empty for filling with your own gift.', 'Pack: 10 sheets', '0.950', 'assets/retail/alg-537.webp', '0', '0'),
('ALG-538', 'cotton-bottle-gift-sleeve', 'product-packaging', 'Cotton Bottle Gift Sleeve', 'An unbleached cotton sleeve closes around a single bottle with a drawstring.', 'An unbleached cotton sleeve closes around a single bottle with a drawstring. Supplied empty for filling with your own gift.', 'Format: Single bottle', '1.900', 'assets/retail/alg-538.webp', '0', '0'),
('ALG-539', 'board-meeting-agenda-pad', 'printed-stationery', 'Board Meeting Agenda Pad', 'A4 pad of 25 tear-off agenda sheets with space for topics, owners and decisions.', 'A4 pad of 25 tear-off agenda sheets with space for topics, owners and decisions. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A4 portrait
Pack: 25 sheets', '2.450', 'assets/retail/alg-539.webp', '0', '1'),
('ALG-540', 'guest-place-cards', 'printed-stationery', 'Guest Place Cards', 'A set of ten folded place cards with a write-in guest name panel.', 'A set of ten folded place cards with a write-in guest name panel. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 90 × 55 mm folded
Pack: 10 cards', '1.600', 'assets/retail/alg-540.webp', '0', '0'),
('ALG-541', 'conference-badge-inserts', 'printed-stationery', 'Conference Badge Inserts', 'Ten landscape paper inserts with room for a name, role and organisation.', 'Ten landscape paper inserts with room for a name, role and organisation. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 90 × 60 mm
Pack: 10 inserts', '1.400', 'assets/retail/alg-541.webp', '0', '0'),
('ALG-542', 'botanical-thank-you-cards', 'printed-stationery', 'Botanical Thank-You Cards', 'Ten A6 flat correspondence cards with a botanical detail and an open writing area.', 'Ten A6 flat correspondence cards with a botanical detail and an open writing area. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 landscape
Pack: 10 cards', '2.200', 'assets/retail/alg-542.webp', '0', '0'),
('ALG-543', 'arch-table-number-cards', 'printed-stationery', 'Arch Table Number Cards', 'Ten numbered table cards for placing beside reception centrepieces.', 'Ten numbered table cards for placing beside reception centrepieces. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 portrait
Pack: 10 cards, numbered 1–10', '1.750', 'assets/retail/alg-543.webp', '0', '0'),
('ALG-544', 'open-house-invitation-cards', 'printed-stationery', 'Open House Invitation Cards', 'Ten portrait invitations with fields for the event date, venue and RSVP.', 'Ten portrait invitations with fields for the event date, venue and RSVP. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 portrait
Pack: 10 cards', '2.600', 'assets/retail/alg-544.webp', '0', '0'),
('ALG-545', 'dinner-menu-cards', 'printed-stationery', 'Dinner Menu Cards', 'Ten slim menu cards with spaces for three courses at a hosted meal.', 'Ten slim menu cards with spaces for three courses at a hosted meal. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 99 × 210 mm
Pack: 10 cards', '2.800', 'assets/retail/alg-545.webp', '0', '0'),
('ALG-546', 'prize-draw-ticket-books', 'printed-stationery', 'Prize Draw Ticket Books', 'A book of fifty sequentially numbered draw tickets with a matching tear-off stub.', 'A book of fifty sequentially numbered draw tickets with a matching tear-off stub. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 140 × 55 mm
Pack: 50 tickets', '3.650', 'assets/retail/alg-546.webp', '0', '0'),
('ALG-547', 'appointment-reminder-cards', 'printed-stationery', 'Appointment Reminder Cards', 'A pack of twenty pocket-size appointment cards with date and time fields.', 'A pack of twenty pocket-size appointment cards with date and time fields. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 85 × 55 mm
Pack: 20 cards', '1.450', 'assets/retail/alg-547.webp', '0', '0'),
('ALG-548', 'visitor-sign-in-sheets', 'printed-stationery', 'Visitor Sign-In Sheets', 'A pad of twenty-five sheets for a reception desk with name, time and host columns.', 'A pad of twenty-five sheets for a reception desk with name, time and host columns. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A4 portrait
Pack: 25 sheets', '2.100', 'assets/retail/alg-548.webp', '0', '0'),
('ALG-549', 'event-feedback-cards', 'printed-stationery', 'Event Feedback Cards', 'A pack of twenty short feedback cards for attendees to complete after a session.', 'A pack of twenty short feedback cards for attendees to complete after a session. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 landscape
Pack: 20 cards', '1.950', 'assets/retail/alg-549.webp', '0', '0'),
('ALG-550', 'hotel-welcome-note-cards', 'printed-stationery', 'Hotel Welcome Note Cards', 'Ten guest welcome cards with a blank message area for the front desk.', 'Ten guest welcome cards with a blank message area for the front desk. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 landscape
Pack: 10 cards', '2.200', 'assets/retail/alg-550.webp', '0', '0'),
('ALG-551', 'workshop-action-pads', 'printed-stationery', 'Workshop Action Pads', 'A thirty-sheet action pad with separate spaces for the next step, owner and deadline.', 'A thirty-sheet action pad with separate spaces for the next step, owner and deadline. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A5 portrait
Pack: 30 sheets', '2.350', 'assets/retail/alg-551.webp', '0', '0'),
('ALG-552', 'loyalty-stamp-cards', 'printed-stationery', 'Loyalty Stamp Cards', 'Twenty wallet-size cards with eight stamp spaces and a write-in customer line.', 'Twenty wallet-size cards with eight stamp spaces and a write-in customer line. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 85 × 55 mm
Pack: 20 cards', '1.350', 'assets/retail/alg-552.webp', '0', '0'),
('ALG-553', 'gift-enclosure-cards', 'printed-stationery', 'Gift Enclosure Cards', 'Ten small flat gift notes with a line for the recipient and sender.', 'Ten small flat gift notes with a line for the recipient and sender. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 85 × 55 mm
Pack: 10 cards', '1.500', 'assets/retail/alg-553.webp', '0', '0'),
('ALG-554', 'exhibitor-booth-cards', 'printed-stationery', 'Exhibitor Booth Cards', 'Ten portrait information cards for an exhibitor name, stand number and contact details.', 'Ten portrait information cards for an exhibitor name, stand number and contact details. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 portrait
Pack: 10 cards', '2.250', 'assets/retail/alg-554.webp', '0', '0'),
('ALG-555', 'crescent-eid-greeting-cards', 'printed-stationery', 'Crescent Eid Greeting Cards', 'Ten folded greeting cards with a crescent cover and a blank inside for a personal message.', 'Ten folded greeting cards with a crescent cover and a blank inside for a personal message. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 folded
Pack: 10 cards', '2.850', 'assets/retail/alg-555.webp', '0', '0'),
('ALG-556', 'graduation-announcement-cards', 'printed-stationery', 'Graduation Announcement Cards', 'Ten announcements with spaces for the graduate, ceremony date and venue.', 'Ten announcements with spaces for the graduate, ceremony date and venue. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 landscape
Pack: 10 cards', '2.650', 'assets/retail/alg-556.webp', '0', '0'),
('ALG-557', 'workshop-attendance-certificates', 'printed-stationery', 'Workshop Attendance Certificates', 'Ten landscape certificates with space for the attendee name, event and signature.', 'Ten landscape certificates with space for the attendee name, event and signature. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A4 landscape
Pack: 10 sheets', '3.100', 'assets/retail/alg-557.webp', '0', '0'),
('ALG-558', 'weekly-desk-planner-pad', 'printed-stationery', 'Weekly Desk Planner Pad', 'A fifty-sheet landscape pad with five weekday columns and a notes area.', 'A fifty-sheet landscape pad with five weekday columns and a notes area. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A4 landscape
Pack: 50 sheets', '3.250', 'assets/retail/alg-558.webp', '0', '0'),
('ALG-559', 'packing-list-notepad', 'printed-stationery', 'Packing List Notepad', 'A pocket notepad with forty tear-off travel checklists.', 'A pocket notepad with forty tear-off travel checklists. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: A6 portrait
Pack: 40 sheets', '2.150', 'assets/retail/alg-559.webp', '0', '0'),
('ALG-560', 'library-loan-bookmarks', 'printed-stationery', 'Library Loan Bookmarks', 'Twenty slim bookmarks with space for a book title, return date and reading notes.', 'Twenty slim bookmarks with space for a book title, return date and reading notes. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 50 × 150 mm
Pack: 20 bookmarks', '1.650', 'assets/retail/alg-560.webp', '0', '0'),
('ALG-561', 'gift-voucher-cards', 'printed-stationery', 'Gift Voucher Cards', 'Ten landscape voucher cards with write-in value, recipient and redemption fields.', 'Ten landscape voucher cards with write-in value, recipient and redemption fields. The image shows the sample front artwork. Supply your event or business details for printing.', 'Format: 148 × 70 mm
Pack: 10 cards', '2.050', 'assets/retail/alg-561.webp', '0', '0');

INSERT INTO house_gallery (sku, position, image_path, alt_text) VALUES
('ALG-324', '1', 'assets/retail/alg-052.webp', 'Jute Shopping Bag'),
('ALG-324', '2', 'assets/retail/alg-055.webp', 'Reusable Produce Bag Set'),
('ALG-325', '1', 'assets/retail/alg-041.webp', 'Bamboo Cutlery Travel Set'),
('ALG-325', '2', 'assets/retail/alg-043.webp', 'Wheat Straw Lunch Box'),
('ALG-326', '1', 'assets/retail/alg-050.webp', 'Recycled Aluminium Bottle'),
('ALG-326', '2', 'assets/catalogue/recycled-cotton-tote.webp', 'Recycled Cotton Tote'),
('ALG-327', '1', 'assets/retail/alg-044.webp', 'Seed Paper Notebook'),
('ALG-327', '2', 'assets/retail/alg-053.webp', 'Plantable Pencil Set'),
('ALG-328', '1', 'assets/retail/alg-048.webp', 'Cork Mouse Mat'),
('ALG-328', '2', 'assets/catalogue/cork-notebook-set.webp', 'Cork Notebook Set'),
('ALG-329', '1', 'assets/retail/alg-049.webp', 'Rice Husk Coffee Cup'),
('ALG-329', '2', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-330', '1', 'assets/retail/alg-051.webp', 'Bamboo Phone Stand'),
('ALG-330', '2', 'assets/catalogue/bamboo-desk-organiser.webp', 'Bamboo Desk Organiser'),
('ALG-331', '1', 'assets/catalogue/recycled-cotton-tote.webp', 'Recycled Cotton Tote'),
('ALG-331', '2', 'assets/retail/alg-041.webp', 'Bamboo Cutlery Travel Set'),
('ALG-331', '3', 'assets/retail/alg-043.webp', 'Wheat Straw Lunch Box'),
('ALG-332', '1', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-332', '2', 'assets/retail/alg-041.webp', 'Bamboo Cutlery Travel Set'),
('ALG-333', '1', 'assets/retail/alg-050.webp', 'Recycled Aluminium Bottle'),
('ALG-333', '2', 'assets/retail/alg-089.webp', 'Stainless Steel Straw Set'),
('ALG-334', '1', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-334', '2', 'assets/retail/alg-053.webp', 'Plantable Pencil Set'),
('ALG-334', '3', 'assets/retail/alg-044.webp', 'Seed Paper Notebook'),
('ALG-335', '1', 'assets/retail/alg-042.webp', 'Recycled PET Backpack'),
('ALG-335', '2', 'assets/retail/alg-050.webp', 'Recycled Aluminium Bottle'),
('ALG-336', '1', 'assets/retail/alg-321.webp', 'Cork Cable Wrap Trio'),
('ALG-336', '2', 'assets/retail/alg-048.webp', 'Cork Mouse Mat'),
('ALG-337', '1', 'assets/retail/alg-322.webp', 'Beech Dish Brush with Replaceable Head'),
('ALG-337', '2', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-338', '1', 'assets/retail/alg-323.webp', 'Fold-Flat Silicone Lunch Bowl'),
('ALG-338', '2', 'assets/retail/alg-041.webp', 'Bamboo Cutlery Travel Set'),
('ALG-339', '1', 'assets/retail/alg-055.webp', 'Reusable Produce Bag Set'),
('ALG-339', '2', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-340', '1', 'assets/catalogue/cork-notebook-set.webp', 'Cork Notebook Set'),
('ALG-340', '2', 'assets/retail/alg-045.webp', 'Recycled Paper Pen Set'),
('ALG-341', '1', 'assets/retail/alg-044.webp', 'Seed Paper Notebook'),
('ALG-341', '2', 'assets/retail/alg-054.webp', 'Eco Desk Calendar'),
('ALG-342', '1', 'assets/retail/alg-046.webp', 'Solar Power Bank'),
('ALG-342', '2', 'assets/retail/alg-042.webp', 'Recycled PET Backpack'),
('ALG-343', '1', 'assets/retail/alg-051.webp', 'Bamboo Phone Stand'),
('ALG-343', '2', 'assets/retail/alg-321.webp', 'Cork Cable Wrap Trio'),
('ALG-344', '1', 'assets/catalogue/recycled-cotton-tote.webp', 'Recycled Cotton Tote'),
('ALG-344', '2', 'assets/retail/alg-049.webp', 'Rice Husk Coffee Cup'),
('ALG-344', '3', 'assets/catalogue/cork-notebook-set.webp', 'Cork Notebook Set'),
('ALG-345', '1', 'assets/retail/alg-075.webp', 'Glass Water Bottle with Sleeve'),
('ALG-345', '2', 'assets/retail/alg-089.webp', 'Stainless Steel Straw Set'),
('ALG-346', '1', 'assets/retail/alg-052.webp', 'Jute Shopping Bag'),
('ALG-346', '2', 'assets/retail/alg-050.webp', 'Recycled Aluminium Bottle'),
('ALG-346', '3', 'assets/retail/alg-055.webp', 'Reusable Produce Bag Set'),
('ALG-347', '1', 'assets/retail/alg-323.webp', 'Fold-Flat Silicone Lunch Bowl'),
('ALG-347', '2', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-348', '1', 'assets/catalogue/bamboo-desk-organiser.webp', 'Bamboo Desk Organiser'),
('ALG-348', '2', 'assets/retail/alg-051.webp', 'Bamboo Phone Stand'),
('ALG-348', '3', 'assets/retail/alg-045.webp', 'Recycled Paper Pen Set'),
('ALG-349', '1', 'assets/retail/alg-321.webp', 'Cork Cable Wrap Trio'),
('ALG-349', '2', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-350', '1', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-350', '2', 'assets/retail/alg-323.webp', 'Fold-Flat Silicone Lunch Bowl'),
('ALG-350', '3', 'assets/retail/alg-041.webp', 'Bamboo Cutlery Travel Set'),
('ALG-354', '1', 'assets/retail/alg-132.webp', 'Custom Lanyard 20mm'),
('ALG-354', '2', 'assets/retail/alg-133.webp', 'Name Badge with Magnet'),
('ALG-354', '3', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-355', '1', 'assets/retail/alg-068.webp', 'Wireless Presenter Pointer'),
('ALG-355', '2', 'assets/retail/alg-134.webp', 'Conference Folder'),
('ALG-356', '1', 'assets/retail/alg-130.webp', 'Tote Bag for Visitors'),
('ALG-356', '2', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-356', '3', 'assets/retail/alg-091.webp', 'Metal Roller Pen'),
('ALG-357', '1', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-357', '2', 'assets/retail/alg-131.webp', 'Retractable Badge Reel'),
('ALG-357', '3', 'assets/retail/alg-133.webp', 'Name Badge with Magnet'),
('ALG-358', '1', 'assets/retail/alg-352.webp', 'Countertop Suggestion Box'),
('ALG-358', '2', 'assets/retail/alg-092.webp', 'Sticky Notes and Flag Set'),
('ALG-358', '3', 'assets/catalogue/brass-ballpoint-pen.webp', 'Brass Ballpoint Pen'),
('ALG-359', '1', 'assets/retail/alg-135.webp', 'Table Top Display Stand'),
('ALG-359', '2', 'assets/retail/alg-137.webp', 'Pull-Up Poster Frame'),
('ALG-360', '1', 'assets/retail/alg-128.webp', 'Folding Exhibition Table'),
('ALG-360', '2', 'assets/retail/alg-135.webp', 'Table Top Display Stand'),
('ALG-360', '3', 'assets/retail/alg-129.webp', 'Brochure Stand'),
('ALG-361', '1', 'assets/retail/alg-353.webp', 'Retractable Queue Belt Post'),
('ALG-361', '2', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-362', '1', 'assets/catalogue/lanyard-and-badge-set.webp', 'Lanyard and Badge Set'),
('ALG-362', '2', 'assets/catalogue/cotton-cap.webp', 'Cotton Cap'),
('ALG-363', '1', 'assets/retail/alg-127.webp', 'Feather Flag'),
('ALG-363', '2', 'assets/retail/alg-142.webp', 'Exhibition Floor Banner Stand'),
('ALG-364', '1', 'assets/retail/alg-134.webp', 'Conference Folder'),
('ALG-364', '2', 'assets/retail/alg-068.webp', 'Wireless Presenter Pointer'),
('ALG-364', '3', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-365', '1', 'assets/retail/alg-130.webp', 'Tote Bag for Visitors'),
('ALG-365', '2', 'assets/retail/alg-132.webp', 'Custom Lanyard 20mm'),
('ALG-365', '3', 'assets/catalogue/hardcover-journal.webp', 'Hardcover Journal'),
('ALG-366', '1', 'assets/retail/alg-130.webp', 'Tote Bag for Visitors'),
('ALG-366', '2', 'assets/retail/alg-140.webp', 'Mini Hand Fan'),
('ALG-367', '1', 'assets/catalogue/lanyard-and-badge-set.webp', 'Lanyard and Badge Set'),
('ALG-367', '2', 'assets/retail/alg-140.webp', 'Mini Hand Fan'),
('ALG-367', '3', 'assets/catalogue/cotton-cap.webp', 'Cotton Cap'),
('ALG-368', '1', 'assets/retail/alg-129.webp', 'Brochure Stand'),
('ALG-368', '2', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-369', '1', 'assets/retail/alg-141.webp', 'Backdrop Stand Frame'),
('ALG-369', '2', 'assets/retail/alg-126.webp', 'Roll-Up Banner 85 x 200'),
('ALG-370', '1', 'assets/retail/alg-136.webp', 'Event Wristbands'),
('ALG-370', '2', 'assets/retail/alg-132.webp', 'Custom Lanyard 20mm'),
('ALG-371', '1', 'assets/retail/alg-135.webp', 'Table Top Display Stand'),
('ALG-371', '2', 'assets/retail/alg-103.webp', 'Desk Name Plate'),
('ALG-372', '1', 'assets/retail/alg-352.webp', 'Countertop Suggestion Box'),
('ALG-372', '2', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-373', '1', 'assets/retail/alg-106.webp', 'Leather Document Folder'),
('ALG-373', '2', 'assets/retail/alg-091.webp', 'Metal Roller Pen'),
('ALG-374', '1', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-374', '2', 'assets/retail/alg-101.webp', 'Highlighter Set'),
('ALG-374', '3', 'assets/retail/alg-130.webp', 'Tote Bag for Visitors'),
('ALG-375', '1', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-375', '2', 'assets/retail/alg-070.webp', 'Cable Organiser Set'),
('ALG-375', '3', 'assets/catalogue/metal-usb-flash-drive.webp', 'Metal USB Flash Drive'),
('ALG-376', '1', 'assets/catalogue/classic-polo-shirt.webp', 'Classic Polo Shirt'),
('ALG-376', '2', 'assets/retail/alg-133.webp', 'Name Badge with Magnet'),
('ALG-377', '1', 'assets/retail/alg-137.webp', 'Pull-Up Poster Frame'),
('ALG-377', '2', 'assets/retail/alg-132.webp', 'Custom Lanyard 20mm'),
('ALG-378', '1', 'assets/retail/alg-353.webp', 'Retractable Queue Belt Post'),
('ALG-378', '2', 'assets/retail/alg-137.webp', 'Pull-Up Poster Frame'),
('ALG-379', '1', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-379', '2', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-379', '3', 'assets/catalogue/brass-ballpoint-pen.webp', 'Brass Ballpoint Pen'),
('ALG-380', '1', 'assets/retail/alg-134.webp', 'Conference Folder'),
('ALG-380', '2', 'assets/catalogue/lanyard-and-badge-set.webp', 'Lanyard and Badge Set'),
('ALG-380', '3', 'assets/retail/alg-092.webp', 'Sticky Notes and Flag Set'),
('ALG-384', '1', 'assets/retail/alg-196.webp', 'Leather Key Holder'),
('ALG-384', '2', 'assets/catalogue/leather-card-holder.webp', 'Leather Card Holder'),
('ALG-385', '1', 'assets/retail/alg-382.webp', 'Felt Eyeglass Slip Sleeve'),
('ALG-385', '2', 'assets/retail/alg-219.webp', 'Phone Screen Cleaner Sticker'),
('ALG-386', '1', 'assets/retail/alg-381.webp', 'Slim Jewellery Travel Case'),
('ALG-386', '2', 'assets/retail/alg-200.webp', 'Foldable Mirror Compact'),
('ALG-387', '1', 'assets/retail/alg-383.webp', 'Loop Handle Coin Purse'),
('ALG-387', '2', 'assets/catalogue/leather-card-holder.webp', 'Leather Card Holder'),
('ALG-388', '1', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-388', '2', 'assets/retail/alg-203.webp', 'Folding Hairbrush'),
('ALG-388', '3', 'assets/retail/alg-200.webp', 'Foldable Mirror Compact'),
('ALG-389', '1', 'assets/retail/alg-196.webp', 'Leather Key Holder'),
('ALG-389', '2', 'assets/retail/alg-069.webp', 'Bluetooth Tracker Tag'),
('ALG-390', '1', 'assets/catalogue/compact-umbrella.webp', 'Compact Umbrella'),
('ALG-390', '2', 'assets/catalogue/recycled-cotton-tote.webp', 'Recycled Cotton Tote'),
('ALG-391', '1', 'assets/catalogue/rfid-passport-wallet.webp', 'RFID Passport Wallet'),
('ALG-391', '2', 'assets/retail/alg-183.webp', 'Luggage Tag Set'),
('ALG-392', '1', 'assets/retail/alg-207.webp', 'Silicone Wristband'),
('ALG-392', '2', 'assets/retail/alg-383.webp', 'Loop Handle Coin Purse'),
('ALG-393', '1', 'assets/retail/alg-189.webp', 'Eye Mask and Ear Plug Set'),
('ALG-393', '2', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-394', '1', 'assets/retail/alg-197.webp', 'Bifold Wallet'),
('ALG-394', '2', 'assets/retail/alg-198.webp', 'Metal Keyring Bottle Opener'),
('ALG-395', '1', 'assets/retail/alg-211.webp', 'Metal Nail Care Set'),
('ALG-395', '2', 'assets/retail/alg-200.webp', 'Foldable Mirror Compact'),
('ALG-396', '1', 'assets/retail/alg-382.webp', 'Felt Eyeglass Slip Sleeve'),
('ALG-396', '2', 'assets/retail/alg-277.webp', 'Engraved Metal Bookmark'),
('ALG-397', '1', 'assets/retail/alg-206.webp', 'Phone Ring Holder'),
('ALG-397', '2', 'assets/retail/alg-219.webp', 'Phone Screen Cleaner Sticker'),
('ALG-398', '1', 'assets/retail/alg-181.webp', 'Travel Neck Pillow'),
('ALG-398', '2', 'assets/retail/alg-189.webp', 'Eye Mask and Ear Plug Set'),
('ALG-399', '1', 'assets/retail/alg-383.webp', 'Loop Handle Coin Purse'),
('ALG-399', '2', 'assets/retail/alg-183.webp', 'Luggage Tag Set'),
('ALG-400', '1', 'assets/retail/alg-213.webp', 'Leather Luggage Strap'),
('ALG-400', '2', 'assets/retail/alg-183.webp', 'Luggage Tag Set'),
('ALG-401', '1', 'assets/retail/alg-381.webp', 'Slim Jewellery Travel Case'),
('ALG-401', '2', 'assets/retail/alg-182.webp', 'Toiletry Bag'),
('ALG-402', '1', 'assets/retail/alg-201.webp', 'Hand Sanitiser Spray'),
('ALG-402', '2', 'assets/retail/alg-202.webp', 'Lip Balm Tube'),
('ALG-402', '3', 'assets/retail/alg-204.webp', 'Pocket Tissue Pack'),
('ALG-403', '1', 'assets/retail/alg-200.webp', 'Foldable Mirror Compact'),
('ALG-403', '2', 'assets/retail/alg-383.webp', 'Loop Handle Coin Purse'),
('ALG-404', '1', 'assets/catalogue/leather-card-holder.webp', 'Leather Card Holder'),
('ALG-404', '2', 'assets/retail/alg-196.webp', 'Leather Key Holder'),
('ALG-404', '3', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-405', '1', 'assets/retail/alg-180.webp', 'Packing Cube Set'),
('ALG-405', '2', 'assets/retail/alg-182.webp', 'Toiletry Bag'),
('ALG-406', '1', 'assets/retail/alg-196.webp', 'Leather Key Holder'),
('ALG-406', '2', 'assets/catalogue/compact-umbrella.webp', 'Compact Umbrella'),
('ALG-407', '1', 'assets/retail/alg-199.webp', 'Sunglasses with Case'),
('ALG-407', '2', 'assets/retail/alg-382.webp', 'Felt Eyeglass Slip Sleeve'),
('ALG-408', '1', 'assets/retail/alg-321.webp', 'Cork Cable Wrap Trio'),
('ALG-408', '2', 'assets/retail/alg-070.webp', 'Cable Organiser Set'),
('ALG-408', '3', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-409', '1', 'assets/catalogue/rfid-passport-wallet.webp', 'RFID Passport Wallet'),
('ALG-409', '2', 'assets/retail/alg-213.webp', 'Leather Luggage Strap'),
('ALG-410', '1', 'assets/retail/alg-193.webp', 'Money Belt'),
('ALG-410', '2', 'assets/retail/alg-383.webp', 'Loop Handle Coin Purse'),
('ALG-414', '1', 'assets/retail/alg-411.webp', 'Brass Crescent Bookmark'),
('ALG-414', '2', 'assets/catalogue/hardcover-journal.webp', 'Hardcover Journal'),
('ALG-415', '1', 'assets/retail/alg-231.webp', 'Ramadan Lantern'),
('ALG-415', '2', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-416', '1', 'assets/retail/alg-088.webp', 'Arabic Coffee Cup Set'),
('ALG-416', '2', 'assets/retail/alg-232.webp', 'Eid Mubarak Greeting Card Set'),
('ALG-417', '1', 'assets/retail/alg-233.webp', 'Dates and Chocolate Gift Box'),
('ALG-417', '2', 'assets/retail/alg-232.webp', 'Eid Mubarak Greeting Card Set'),
('ALG-418', '1', 'assets/retail/alg-231.webp', 'Ramadan Lantern'),
('ALG-418', '2', 'assets/retail/alg-413.webp', 'Lantern Pattern Tealight Holder'),
('ALG-419', '1', 'assets/retail/alg-412.webp', 'Palm Frond Ornament Pair'),
('ALG-419', '2', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-420', '1', 'assets/retail/alg-079.webp', 'Tea Infuser Mug'),
('ALG-420', '2', 'assets/retail/alg-114.webp', 'Winter Beanie'),
('ALG-421', '1', 'assets/retail/alg-190.webp', 'Cabin Cooler Bag'),
('ALG-421', '2', 'assets/retail/alg-300.webp', 'Beach Towel'),
('ALG-422', '1', 'assets/retail/alg-245.webp', 'Spring Seed Gift Set'),
('ALG-422', '2', 'assets/retail/alg-044.webp', 'Seed Paper Notebook'),
('ALG-423', '1', 'assets/retail/alg-247.webp', 'Graduation Season Pin Set'),
('ALG-423', '2', 'assets/catalogue/photo-frame-with-plate.webp', 'Photo Frame with Plate'),
('ALG-424', '1', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-424', '2', 'assets/catalogue/brass-ballpoint-pen.webp', 'Brass Ballpoint Pen'),
('ALG-424', '3', 'assets/retail/alg-053.webp', 'Plantable Pencil Set'),
('ALG-425', '1', 'assets/catalogue/hardcover-journal.webp', 'Hardcover Journal'),
('ALG-425', '2', 'assets/retail/alg-236.webp', 'New Year Desk Calendar Set'),
('ALG-426', '1', 'assets/retail/alg-244.webp', 'Autumn Candle Gift Box'),
('ALG-426', '2', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-427', '1', 'assets/retail/alg-231.webp', 'Ramadan Lantern'),
('ALG-427', '2', 'assets/retail/alg-241.webp', 'Eid Cookie and Date Tin'),
('ALG-428', '1', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-428', '2', 'assets/retail/alg-094.webp', 'Wooden Pencil Set'),
('ALG-428', '3', 'assets/retail/alg-101.webp', 'Highlighter Set'),
('ALG-429', '1', 'assets/retail/alg-237.webp', 'Valentine Rose Gift Box'),
('ALG-429', '2', 'assets/retail/alg-079.webp', 'Tea Infuser Mug'),
('ALG-430', '1', 'assets/retail/alg-234.webp', 'National Day Gift Set'),
('ALG-430', '2', 'assets/catalogue/cotton-cap.webp', 'Cotton Cap'),
('ALG-431', '1', 'assets/retail/alg-172.webp', 'Years of Service Pin'),
('ALG-431', '2', 'assets/catalogue/photo-frame-with-plate.webp', 'Photo Frame with Plate'),
('ALG-432', '1', 'assets/retail/alg-247.webp', 'Graduation Season Pin Set'),
('ALG-432', '2', 'assets/catalogue/hardcover-journal.webp', 'Hardcover Journal'),
('ALG-432', '3', 'assets/catalogue/brass-ballpoint-pen.webp', 'Brass Ballpoint Pen'),
('ALG-433', '1', 'assets/retail/alg-120.webp', 'Event Staff Apron'),
('ALG-433', '2', 'assets/retail/alg-057.webp', 'Linen Table Runner'),
('ALG-434', '1', 'assets/retail/alg-411.webp', 'Brass Crescent Bookmark'),
('ALG-434', '2', 'assets/retail/alg-233.webp', 'Dates and Chocolate Gift Box'),
('ALG-435', '1', 'assets/retail/alg-122.webp', 'Visor Cap'),
('ALG-435', '2', 'assets/retail/alg-263.webp', 'Cooling Neck Towel'),
('ALG-435', '3', 'assets/catalogue/stainless-sports-bottle.webp', 'Stainless Sports Bottle'),
('ALG-436', '1', 'assets/retail/alg-102.webp', 'Planner Diary 2027'),
('ALG-436', '2', 'assets/retail/alg-091.webp', 'Metal Roller Pen'),
('ALG-437', '1', 'assets/retail/alg-088.webp', 'Arabic Coffee Cup Set'),
('ALG-437', '2', 'assets/retail/alg-412.webp', 'Palm Frond Ornament Pair'),
('ALG-437', '3', 'assets/retail/alg-413.webp', 'Lantern Pattern Tealight Holder'),
('ALG-438', '1', 'assets/retail/alg-114.webp', 'Winter Beanie'),
('ALG-438', '2', 'assets/retail/alg-085.webp', 'Thermos Flask with Cups'),
('ALG-439', '1', 'assets/retail/alg-088.webp', 'Arabic Coffee Cup Set'),
('ALG-439', '2', 'assets/retail/alg-411.webp', 'Brass Crescent Bookmark'),
('ALG-439', '3', 'assets/retail/alg-232.webp', 'Eid Mubarak Greeting Card Set'),
('ALG-440', '1', 'assets/retail/alg-246.webp', 'Anniversary Gift Frame'),
('ALG-440', '2', 'assets/retail/alg-277.webp', 'Engraved Metal Bookmark'),
('ALG-444', '1', 'assets/retail/alg-256.webp', 'Tape Measure 5m'),
('ALG-444', '2', 'assets/retail/alg-442.webp', 'Pocket Spirit Level'),
('ALG-445', '1', 'assets/retail/alg-441.webp', 'Magnetic Parts Bowl'),
('ALG-445', '2', 'assets/retail/alg-262.webp', 'Work Gloves Leather'),
('ALG-446', '1', 'assets/retail/alg-443.webp', 'Canvas Tool Roll'),
('ALG-446', '2', 'assets/retail/alg-256.webp', 'Tape Measure 5m'),
('ALG-446', '3', 'assets/retail/alg-442.webp', 'Pocket Spirit Level'),
('ALG-447', '1', 'assets/retail/alg-255.webp', 'Torch Headlamp'),
('ALG-447', '2', 'assets/retail/alg-257.webp', 'Pocket Torch Aluminium'),
('ALG-448', '1', 'assets/retail/alg-250.webp', 'Safety Goggles Clear'),
('ALG-448', '2', 'assets/retail/alg-253.webp', 'Ear Defenders'),
('ALG-449', '1', 'assets/catalogue/reflective-safety-vest.webp', 'Reflective Safety Vest'),
('ALG-449', '2', 'assets/retail/alg-264.webp', 'LED Safety Armband'),
('ALG-450', '1', 'assets/retail/alg-262.webp', 'Work Gloves Leather'),
('ALG-450', '2', 'assets/retail/alg-266.webp', 'Hand Cleaner Gel Pump'),
('ALG-451', '1', 'assets/retail/alg-256.webp', 'Tape Measure 5m'),
('ALG-451', '2', 'assets/retail/alg-094.webp', 'Wooden Pencil Set'),
('ALG-452', '1', 'assets/retail/alg-047.webp', 'Organic Cotton Pouch'),
('ALG-452', '2', 'assets/retail/alg-442.webp', 'Pocket Spirit Level'),
('ALG-452', '3', 'assets/retail/alg-257.webp', 'Pocket Torch Aluminium'),
('ALG-453', '1', 'assets/retail/alg-441.webp', 'Magnetic Parts Bowl'),
('ALG-453', '2', 'assets/retail/alg-096.webp', 'Desk Organiser Tray'),
('ALG-454', '1', 'assets/retail/alg-090.webp', 'A5 Notebook with Pen Loop'),
('ALG-454', '2', 'assets/retail/alg-256.webp', 'Tape Measure 5m'),
('ALG-454', '3', 'assets/catalogue/brass-ballpoint-pen.webp', 'Brass Ballpoint Pen'),
('ALG-455', '1', 'assets/catalogue/reflective-safety-vest.webp', 'Reflective Safety Vest'),
('ALG-455', '2', 'assets/catalogue/lanyard-and-badge-set.webp', 'Lanyard and Badge Set'),
('ALG-456', '1', 'assets/retail/alg-443.webp', 'Canvas Tool Roll'),
('ALG-456', '2', 'assets/retail/alg-257.webp', 'Pocket Torch Aluminium'),
('ALG-457', '1', 'assets/retail/alg-263.webp', 'Cooling Neck Towel'),
('ALG-457', '2', 'assets/catalogue/stainless-sports-bottle.webp', 'Stainless Sports Bottle'),
('ALG-458', '1', 'assets/retail/alg-250.webp', 'Safety Goggles Clear'),
('ALG-458', '2', 'assets/retail/alg-441.webp', 'Magnetic Parts Bowl'),
('ALG-459', '1', 'assets/retail/alg-259.webp', 'First Aid Kit Compact'),
('ALG-459', '2', 'assets/retail/alg-351.webp', 'Acrylic Tent Card Holder A6'),
('ALG-460', '1', 'assets/retail/alg-124.webp', 'Hi-Vis Polo Shirt'),
('ALG-460', '2', 'assets/retail/alg-260.webp', 'Safety Whistle and Lanyard'),
('ALG-461', '1', 'assets/retail/alg-442.webp', 'Pocket Spirit Level'),
('ALG-461', '2', 'assets/retail/alg-256.webp', 'Tape Measure 5m'),
('ALG-461', '3', 'assets/retail/alg-105.webp', 'Folding Ruler and Pen'),
('ALG-462', '1', 'assets/retail/alg-250.webp', 'Safety Goggles Clear'),
('ALG-462', '2', 'assets/retail/alg-262.webp', 'Work Gloves Leather'),
('ALG-463', '1', 'assets/retail/alg-443.webp', 'Canvas Tool Roll'),
('ALG-463', '2', 'assets/retail/alg-441.webp', 'Magnetic Parts Bowl'),
('ALG-464', '1', 'assets/catalogue/reflective-safety-vest.webp', 'Reflective Safety Vest'),
('ALG-464', '2', 'assets/retail/alg-255.webp', 'Torch Headlamp'),
('ALG-464', '3', 'assets/retail/alg-257.webp', 'Pocket Torch Aluminium'),
('ALG-465', '1', 'assets/retail/alg-442.webp', 'Pocket Spirit Level'),
('ALG-465', '2', 'assets/retail/alg-229.webp', 'Wooden Ruler 30 cm'),
('ALG-465', '3', 'assets/retail/alg-094.webp', 'Wooden Pencil Set'),
('ALG-466', '1', 'assets/retail/alg-266.webp', 'Hand Cleaner Gel Pump'),
('ALG-466', '2', 'assets/retail/alg-276.webp', 'Embroidered Towel'),
('ALG-467', '1', 'assets/retail/alg-257.webp', 'Pocket Torch Aluminium'),
('ALG-467', '2', 'assets/retail/alg-256.webp', 'Tape Measure 5m'),
('ALG-468', '1', 'assets/retail/alg-443.webp', 'Canvas Tool Roll'),
('ALG-468', '2', 'assets/retail/alg-250.webp', 'Safety Goggles Clear'),
('ALG-468', '3', 'assets/retail/alg-262.webp', 'Work Gloves Leather'),
('ALG-469', '1', 'assets/retail/alg-263.webp', 'Cooling Neck Towel'),
('ALG-469', '2', 'assets/retail/alg-085.webp', 'Thermos Flask with Cups'),
('ALG-470', '1', 'assets/retail/alg-264.webp', 'LED Safety Armband'),
('ALG-470', '2', 'assets/retail/alg-260.webp', 'Safety Whistle and Lanyard'),
('ALG-474', '1', 'assets/retail/alg-285.webp', 'Yoga Mat'),
('ALG-474', '2', 'assets/retail/alg-471.webp', 'Cork Yoga Block'),
('ALG-475', '1', 'assets/retail/alg-473.webp', 'Silicone Swim Cap'),
('ALG-475', '2', 'assets/retail/alg-294.webp', 'Gym Towel Set'),
('ALG-476', '1', 'assets/retail/alg-286.webp', 'Resistance Bands Set'),
('ALG-476', '2', 'assets/catalogue/gym-drawstring-bag.webp', 'Gym Drawstring Bag'),
('ALG-477', '1', 'assets/retail/alg-472.webp', 'Mesh Ball Carry Sack'),
('ALG-477', '2', 'assets/retail/alg-299.webp', 'Football'),
('ALG-478', '1', 'assets/retail/alg-472.webp', 'Mesh Ball Carry Sack'),
('ALG-478', '2', 'assets/retail/alg-298.webp', 'Basketball'),
('ALG-479', '1', 'assets/retail/alg-301.webp', 'Walking Backpack 15L'),
('ALG-479', '2', 'assets/retail/alg-296.webp', 'Insulated Gym Bottle 750ml'),
('ALG-480', '1', 'assets/retail/alg-288.webp', 'Running Armband'),
('ALG-480', '2', 'assets/retail/alg-295.webp', 'Sports Headband'),
('ALG-481', '1', 'assets/retail/alg-287.webp', 'Skipping Rope'),
('ALG-481', '2', 'assets/retail/alg-290.webp', 'Cooling Towel'),
('ALG-482', '1', 'assets/retail/alg-473.webp', 'Silicone Swim Cap'),
('ALG-482', '2', 'assets/retail/alg-300.webp', 'Beach Towel'),
('ALG-482', '3', 'assets/catalogue/gym-drawstring-bag.webp', 'Gym Drawstring Bag'),
('ALG-483', '1', 'assets/retail/alg-286.webp', 'Resistance Bands Set'),
('ALG-483', '2', 'assets/retail/alg-471.webp', 'Cork Yoga Block'),
('ALG-484', '1', 'assets/retail/alg-293.webp', 'Hand Grip Strengthener'),
('ALG-484', '2', 'assets/retail/alg-286.webp', 'Resistance Bands Set'),
('ALG-485', '1', 'assets/retail/alg-285.webp', 'Yoga Mat'),
('ALG-485', '2', 'assets/retail/alg-291.webp', 'Foam Roller'),
('ALG-486', '1', 'assets/retail/alg-302.webp', 'Badminton Racket Pair'),
('ALG-486', '2', 'assets/retail/alg-289.webp', 'Sports Water Bottle with Handle'),
('ALG-487', '1', 'assets/retail/alg-297.webp', 'Pedometer Watch'),
('ALG-487', '2', 'assets/retail/alg-122.webp', 'Visor Cap'),
('ALG-487', '3', 'assets/catalogue/stainless-sports-bottle.webp', 'Stainless Sports Bottle'),
('ALG-488', '1', 'assets/retail/alg-472.webp', 'Mesh Ball Carry Sack'),
('ALG-488', '2', 'assets/retail/alg-299.webp', 'Football'),
('ALG-488', '3', 'assets/retail/alg-226.webp', 'Cotton Wristband Sweatband'),
('ALG-489', '1', 'assets/retail/alg-294.webp', 'Gym Towel Set'),
('ALG-489', '2', 'assets/retail/alg-084.webp', 'Shaker Bottle'),
('ALG-490', '1', 'assets/retail/alg-285.webp', 'Yoga Mat'),
('ALG-490', '2', 'assets/catalogue/gym-drawstring-bag.webp', 'Gym Drawstring Bag'),
('ALG-490', '3', 'assets/retail/alg-471.webp', 'Cork Yoga Block'),
('ALG-491', '1', 'assets/retail/alg-288.webp', 'Running Armband'),
('ALG-491', '2', 'assets/retail/alg-289.webp', 'Sports Water Bottle with Handle'),
('ALG-492', '1', 'assets/retail/alg-473.webp', 'Silicone Swim Cap'),
('ALG-492', '2', 'assets/retail/alg-290.webp', 'Cooling Towel'),
('ALG-492', '3', 'assets/retail/alg-182.webp', 'Toiletry Bag'),
('ALG-493', '1', 'assets/retail/alg-260.webp', 'Safety Whistle and Lanyard'),
('ALG-493', '2', 'assets/retail/alg-122.webp', 'Visor Cap'),
('ALG-494', '1', 'assets/retail/alg-286.webp', 'Resistance Bands Set'),
('ALG-494', '2', 'assets/retail/alg-293.webp', 'Hand Grip Strengthener'),
('ALG-494', '3', 'assets/catalogue/gym-drawstring-bag.webp', 'Gym Drawstring Bag'),
('ALG-495', '1', 'assets/retail/alg-292.webp', 'Sports Duffel Bag'),
('ALG-495', '2', 'assets/retail/alg-300.webp', 'Beach Towel'),
('ALG-495', '3', 'assets/retail/alg-299.webp', 'Football'),
('ALG-496', '1', 'assets/retail/alg-290.webp', 'Cooling Towel'),
('ALG-496', '2', 'assets/retail/alg-295.webp', 'Sports Headband'),
('ALG-496', '3', 'assets/retail/alg-296.webp', 'Insulated Gym Bottle 750ml'),
('ALG-497', '1', 'assets/retail/alg-301.webp', 'Walking Backpack 15L'),
('ALG-497', '2', 'assets/retail/alg-263.webp', 'Cooling Neck Towel'),
('ALG-497', '3', 'assets/retail/alg-122.webp', 'Visor Cap'),
('ALG-498', '1', 'assets/retail/alg-294.webp', 'Gym Towel Set'),
('ALG-498', '2', 'assets/retail/alg-383.webp', 'Loop Handle Coin Purse'),
('ALG-499', '1', 'assets/retail/alg-292.webp', 'Sports Duffel Bag'),
('ALG-499', '2', 'assets/retail/alg-302.webp', 'Badminton Racket Pair'),
('ALG-499', '3', 'assets/retail/alg-294.webp', 'Gym Towel Set'),
('ALG-500', '1', 'assets/retail/alg-285.webp', 'Yoga Mat'),
('ALG-500', '2', 'assets/retail/alg-286.webp', 'Resistance Bands Set'),
('ALG-500', '3', 'assets/catalogue/stainless-sports-bottle.webp', 'Stainless Sports Bottle'),
('ALG-504', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-505', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-506', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-507', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-508', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-509', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-510', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-511', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-512', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-513', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-514', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-515', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-516', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-517', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-518', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-519', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-520', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-521', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-522', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-523', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-524', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-525', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-526', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-527', '1', 'assets/retail/alg-503.webp', 'Sparkling Reception Water sample bottle'),
('ALG-528', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle'),
('ALG-529', '1', 'assets/retail/alg-501.webp', 'Meeting Table Still Water sample bottle'),
('ALG-530', '1', 'assets/retail/alg-502.webp', 'Glass Dining Still Water sample bottle');

START TRANSACTION;
INSERT INTO products (sku, slug, category_id, brand_id, name, short_description, description, specifications, price, is_new, is_active, created_at)
SELECT h.sku, h.slug, (SELECT c.id FROM categories c WHERE c.slug=h.category_slug),
       (SELECT b.id FROM brands b WHERE b.slug='alqoud-catalogue'),
       h.name, h.summary, h.description, h.specs, h.price, h.featured_new, 1, '2026-12-10 10:00:00'
FROM house_products h
WHERE NOT EXISTS (SELECT 1 FROM products p WHERE p.sku=h.sku AND p.slug=h.slug)
ORDER BY h.sku;

INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary)
SELECT p.id, h.image_path, h.name, 0, 1
FROM house_products h JOIN products p ON p.sku=h.sku AND p.slug=h.slug
WHERE NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id=p.id AND (i.is_primary=1 OR i.image_path=h.image_path));

INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary)
SELECT p.id, g.image_path, g.alt_text, g.position, 0
FROM house_gallery g JOIN products p ON p.sku=g.sku
WHERE NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id=p.id AND (i.image_path=g.image_path OR i.sort_order=g.position));

INSERT INTO product_options (product_id, option_name, option_value, sort_order)
SELECT p.id, 'Size', s.label, s.position
FROM house_products h JOIN products p ON p.sku=h.sku
CROSS JOIN (SELECT 'S' AS label, 0 AS position UNION ALL SELECT 'M',1 UNION ALL SELECT 'L',2
            UNION ALL SELECT 'XL',3 UNION ALL SELECT 'XXL',4) s
WHERE h.has_sizes=1 AND NOT EXISTS (
    SELECT 1 FROM product_options o WHERE o.product_id=p.id AND o.option_name='Size' AND o.option_value=s.label
);
COMMIT;
DROP TEMPORARY TABLE house_gallery;
DROP TEMPORARY TABLE house_products;
