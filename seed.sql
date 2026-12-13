-- Sample catalogue for the AlQoud Gifts shop.
-- 16 categories, 3 fictional brands, 40 products, 5 published blog posts.
-- Image paths are placeholders. The design team supplies the real files.
-- Safe to re-run on a database that only contains this catalogue.

USE shop;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE reviews;
TRUNCATE TABLE product_options;
TRUNCATE TABLE product_images;
TRUNCATE TABLE products;
TRUNCATE TABLE blog_posts;
TRUNCATE TABLE brands;
TRUNCATE TABLE categories;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO categories (id, name, slug, description, image_path, sort_order) VALUES
(1, 'Eco-friendly and Sustainable Gifts', 'eco-friendly-and-sustainable-gifts', 'Reusable and lower-waste gifts for teams that want practical merchandise.', 'images/categories/eco-friendly-and-sustainable-gifts.jpg', 1),
(2, 'Technology', 'technology', 'Chargers, audio and small electronics chosen for everyday desk and travel use.', 'images/categories/technology.jpg', 2),
(3, 'Drinkware and Tableware', 'drinkware-and-tableware', 'Bottles, mugs and table pieces that carry a logo cleanly.', 'images/categories/drinkware-and-tableware.jpg', 3),
(4, 'Office Essentials and Writing Instruments', 'office-essentials-and-writing-instruments', 'Pens, journals and desk tools for meetings and welcome kits.', 'images/categories/office-essentials-and-writing-instruments.jpg', 4),
(5, 'Apparel and Headwear', 'apparel-and-headwear', 'Shirts, layers and caps for staff uniforms and event teams.', 'images/categories/apparel-and-headwear.jpg', 5),
(6, 'Exhibition and Conference', 'exhibition-and-conference', 'Booth essentials and visitor giveaways for shows and forums.', 'images/categories/exhibition-and-conference.jpg', 6),
(7, 'Combination Gift Sets', 'combination-gift-sets', 'Ready-made sets that group a few useful items into one gift.', 'images/categories/combination-gift-sets.jpg', 7),
(8, 'Awards', 'awards', 'Plaques and crystal pieces for service milestones and competitions.', 'images/categories/awards.jpg', 8),
(9, 'Travel Gear and Bags', 'travel-gear-and-bags', 'Bags and travel accessories for trips, offsites and client visits.', 'images/categories/travel-gear-and-bags.jpg', 9),
(10, 'Personal Accessories', 'personal-accessories', 'Small everyday items people keep in a pocket or bag.', 'images/categories/personal-accessories.jpg', 10),
(11, 'Promotional Giveaways', 'promotional-giveaways', 'Low-cost pieces for large campaigns, fairs and registration desks.', 'images/categories/promotional-giveaways.jpg', 11),
(12, 'Thematic and Seasonal Gifts', 'thematic-and-seasonal-gifts', 'Seasonal boxes and pins for end-of-year and celebration moments.', 'images/categories/thematic-and-seasonal-gifts.jpg', 12),
(13, 'Safety Gear and Utility Tools', 'safety-gear-and-utility-tools', 'High-visibility wear and compact tools for site and event crews.', 'images/categories/safety-gear-and-utility-tools.jpg', 13),
(14, 'Customized Gifts', 'customized-gifts', 'Pieces planned around engraving, plates and personal messages.', 'images/categories/customized-gifts.jpg', 14),
(15, 'Active Lifestyle and Sports Gear', 'active-lifestyle-and-sports-gear', 'Light sports kit for wellness days and active teams.', 'images/categories/active-lifestyle-and-sports-gear.jpg', 15),
(16, 'Custom Bottled Water', 'custom-bottled-water', 'Labelled still and sparkling water for meetings and hospitality.', 'images/categories/custom-bottled-water.jpg', 16);

INSERT INTO brands (id, name, slug, description, logo_path, sort_order) VALUES
(1, 'Alder & Co', 'alder-and-co', 'Fictional house brand for desk, drinkware and gift sets used in this sample shop.', 'images/brands/alder-and-co.png', 1),
(2, 'Vantage Mark', 'vantage-mark', 'Fictional brand for technology, travel and event merchandise in the sample catalogue.', 'images/brands/vantage-mark.png', 2),
(3, 'Pebble & Pine', 'pebble-and-pine', 'Fictional brand for lower-impact materials and active-lifestyle products.', 'images/brands/pebble-and-pine.png', 3);

INSERT INTO products (id, category_id, brand_id, name, slug, sku, short_description, description, specifications, price, is_new, is_active, created_at) VALUES
(1, 1, 3, 'Recycled Cotton Tote', 'recycled-cotton-tote', 'ALG-001', 'A roomy everyday tote in recycled cotton for events and retail handouts.', 'The Recycled Cotton Tote is built for AlQoud Gifts welcome kits and exhibition bags. It has long handles, a flat base and a large front panel for a one-colour or full-colour logo.', 'Material: Recycled cotton canvas
Capacity: 18 litres
Handle drop: 28 cm
Print area: 25 x 25 cm', 3.000, 1, 1, '2026-10-17 09:00:00'),
(2, 1, 3, 'Bamboo Desk Organiser', 'bamboo-desk-organiser', 'ALG-002', 'A compact bamboo caddy that keeps pens, cards and clips in one place.', 'The Bamboo Desk Organiser suits new-joiner desks and client gifts. The grain is left visible so a small engraved mark sits cleanly on the front rail.', 'Material: Bamboo
Compartments: 3
Footprint: 20 x 10 cm
Finish: Natural oil', 5.000, 0, 1, '2026-10-18 09:00:00'),
(3, 1, 3, 'Cork Notebook Set', 'cork-notebook-set', 'ALG-003', 'A cork-cover notebook paired with a matching recycled-paper insert.', 'The Cork Notebook Set is a simple writing gift with a soft cover that debosses well. The insert is refillable, so the cover stays in use after the first meeting.', 'Cover: Cork
Size: A5
Pages: 96 lined
Closure: Elastic band', 4.500, 0, 1, '2026-10-19 09:00:00'),
(4, 2, 2, 'Wireless Charging Pad', 'wireless-charging-pad', 'ALG-004', 'A slim pad for phones that charge without a cable on the desk.', 'The Wireless Charging Pad is a practical technology gift for client meetings and staff kits. A logo can sit in the centre ring without covering the coil.', 'Input: USB-C
Output: 10 W
Indicator: Soft LED
Cable: 1 m included', 9.000, 1, 1, '2026-10-20 09:00:00'),
(5, 2, 2, 'Metal USB Flash Drive', 'metal-usb-flash-drive', 'ALG-005', 'A metal flash drive for press kits, proposals and event files.', 'The Metal USB Flash Drive is small enough for a lanyard and solid enough to engrave. It is sold in three capacities so a campaign can match the file size.', 'Interface: USB-A
Body: Aluminium
Cap: Swivel
Engraving: One side', 3.000, 0, 1, '2026-10-21 09:00:00'),
(6, 2, 2, 'Mini Bluetooth Speaker', 'mini-bluetooth-speaker', 'ALG-006', 'A pocket speaker for offsites, showrooms and outdoor team days.', 'The Mini Bluetooth Speaker pairs quickly and has a fabric grille that takes a small woven label or print. It is intended as a higher-value technology gift.', 'Playback: Up to 8 hours
Range: 10 metres
Water resistance: Light splash
Charging: USB-C', 12.500, 0, 1, '2026-10-22 09:00:00'),
(7, 2, 2, '14 Inch Laptop Sleeve', '14-inch-laptop-sleeve', 'ALG-007', 'A padded sleeve that protects a 14 inch laptop in a commuter bag.', 'The 14 Inch Laptop Sleeve uses a felt lining and a zip closure. The front panel is kept plain so a centred logo stays readable.', 'Fits: 14 inch laptops
Padding: 8 mm
Closure: Zip
Lining: Felt', 7.500, 0, 1, '2026-10-23 09:00:00'),
(8, 3, 1, 'Matte Steel Bottle', 'matte-steel-bottle', 'ALG-008', 'A double-wall steel bottle for daily use in the office or on the move.', 'The Matte Steel Bottle is the core drinkware piece in the sample shop. The powder coat hides fingerprints and gives print and laser marks a clean edge.', 'Material: Stainless steel
Wall: Double wall
Lid: Screw cap with carry loop
Care: Hand wash', 5.500, 1, 1, '2026-10-24 09:00:00'),
(9, 3, 1, 'Ceramic Mug', 'ceramic-mug', 'ALG-009', 'A 350 ml ceramic mug for meeting rooms and staff kitchens.', 'The Ceramic Mug has a glossy glaze and a C-handle. It is planned for a wrap print or a single logo opposite the handle.', 'Material: Stoneware
Capacity: 350 ml
Care: Dishwasher safe
Print: Front or wrap', 3.000, 0, 1, '2026-10-25 09:00:00'),
(10, 3, 1, 'Double Wall Tumbler', 'double-wall-tumbler', 'ALG-010', 'A tumbler with a sip lid for desks, site visits and car cup holders.', 'The Double Wall Tumbler keeps a hot or cold drink separated from the outer wall. The sleeve area is left clear for a name or logo.', 'Capacity: 400 ml
Lid: Slide sip lid
Wall: Double wall
Base: Non-slip ring', 4.500, 0, 1, '2026-10-26 09:00:00'),
(11, 3, 1, 'Glass Carafe Set', 'glass-carafe-set', 'ALG-011', 'A one litre carafe with two tasting glasses for hospitality suites.', 'The Glass Carafe Set is a tabletop gift for boardrooms and partner visits. A small etched mark on the carafe replaces a large printed logo.', 'Carafe: 1 litre glass
Glasses: 2 x 250 ml
Stopper: Solid wood
Marking: Etch on carafe', 10.000, 0, 1, '2026-10-27 09:00:00'),
(12, 4, 1, 'Brass Ballpoint Pen', 'brass-ballpoint-pen', 'ALG-012', 'A weighted brass pen for signing folders and executive kits.', 'The Brass Ballpoint Pen writes with a smooth click action and can be laser-marked on the clip or barrel. It is refillable after the first insert runs out.', 'Material: Brass
Action: Click
Refill: Standard ballpoint
Marking: Barrel or clip', 3.500, 0, 1, '2026-10-28 09:00:00'),
(13, 4, 1, 'Hardcover Journal', 'hardcover-journal', 'ALG-013', 'An A5 hardcover journal with a ribbon and an elastic closure.', 'The Hardcover Journal is a quiet gift for workshops and planning days. The cover cloth takes foil stamping, and the first page can carry a short welcome line.', 'Size: A5
Pages: 192 lined
Paper: 100 gsm
Extras: Ribbon and elastic', 3.500, 1, 1, '2026-10-29 09:00:00'),
(14, 5, 1, 'Classic Polo Shirt', 'classic-polo-shirt', 'ALG-014', 'A cotton pique polo for staff uniforms, volunteers and client events.', 'The Classic Polo Shirt uses a rib collar and a three-button placket. Embroidery sits on the left chest, with an optional mark on the sleeve.', 'Fabric: Cotton pique
Fit: Regular
Placket: 3 button
Decoration: Embroidery', 8.000, 0, 1, '2026-10-30 09:00:00'),
(15, 5, 1, 'Cotton Cap', 'cotton-cap', 'ALG-015', 'A six-panel cotton cap with a pre-curved brim.', 'The Cotton Cap is an easy headwear add-on for outdoor events. The front panel is structured so embroidery stays flat.', 'Panels: 6
Closure: Fabric strap
Brim: Pre-curved
Decoration: Front embroidery', 3.000, 0, 1, '2026-10-31 09:00:00'),
(16, 5, 1, 'Fleece Zip Jacket', 'fleece-zip-jacket', 'ALG-016', 'A mid-layer fleece for cooler event days and site walkthroughs.', 'The Fleece Zip Jacket has a full zip, two zip pockets and a stand collar. A small chest mark is enough; large prints are better on the back.', 'Fabric: Polyester fleece
Pockets: 2 zip pockets
Cuffs: Elastic
Decoration: Chest or back', 15.000, 0, 1, '2026-11-01 09:00:00'),
(17, 6, 2, 'Retractable Banner Stand', 'retractable-banner-stand', 'ALG-017', 'A single-sided banner stand for reception desks and small booths.', 'The Retractable Banner Stand packs into the included bag and sets up without tools. The graphic is a separate print, so the hardware can be reused.', 'Graphic size: 85 x 200 cm
Base: Aluminium cassette
Pole: Telescopic
Bag: Included', 18.500, 0, 1, '2026-11-02 09:00:00'),
(18, 6, 2, 'Lanyard and Badge Set', 'lanyard-and-badge-set', 'ALG-018', 'A dyed lanyard with a badge holder for delegates and staff.', 'The Lanyard and Badge Set is designed for large conference runs. The strap can be printed on one or both sides, and the holder fits a standard insert.', 'Width: 20 mm
Safety: Breakaway clip
Holder: Clear portrait
Print: One or both sides', 2.000, 0, 1, '2026-11-03 09:00:00'),
(19, 7, 1, 'Welcome Desk Set', 'welcome-desk-set', 'ALG-019', 'A notebook, pen and mug packed together for a first-week welcome.', 'The Welcome Desk Set groups three everyday pieces in one box. AlQoud Gifts sample copy on the belly band can be replaced with the client name.', 'Includes: Journal, pen and mug
Box: Rigid mailer
Band: Printed belly band
Lead time note: Allow time for marking', 11.500, 1, 1, '2026-11-04 09:00:00'),
(20, 7, 2, 'Traveller Gift Box', 'traveller-gift-box', 'ALG-020', 'A sleeve, passport wallet and tumbler packed for people who travel for work.', 'The Traveller Gift Box is a higher-value set for offsites and partner trips. Each item can share one logo treatment so the set feels consistent.', 'Includes: Sleeve, wallet and tumbler
Box: Magnetic lid
Insert: Recycled paper
Branding: Shared logo mark', 16.500, 0, 1, '2026-11-05 09:00:00'),
(21, 7, 1, 'Executive Stationery Set', 'executive-stationery-set', 'ALG-021', 'A pen, card holder and journal in a presentation box.', 'The Executive Stationery Set is aimed at leadership gifts and contract signings. The box lid has space for a short foil line.', 'Includes: Pen, card holder and journal
Box: Hinged lid
Lining: Suede-feel
Marking: Foil on lid', 14.000, 0, 1, '2026-11-06 09:00:00'),
(22, 8, 1, 'Crystal Rectangle Award', 'crystal-rectangle-award', 'ALG-022', 'A clear optical crystal block for annual awards and retirements.', 'The Crystal Rectangle Award is polished on the faces and frosted on the engraving panel. Names and a short citation are engraved, not printed.', 'Material: Optical crystal
Engraving: Front panel
Base: Integrated
Packing: Gift carton', 9.500, 0, 1, '2026-11-07 09:00:00'),
(23, 8, 1, 'Walnut Plaque', 'walnut-plaque', 'ALG-023', 'A walnut plaque with a metal plate for service awards.', 'The Walnut Plaque hangs or stands. The plate is printed or engraved with the recipient, the date and a one-line reason for the award.', 'Body: Walnut
Plate: Brushed metal
Display: Wall or easel
Plate colour: Silver tone', 7.500, 0, 1, '2026-11-08 09:00:00'),
(24, 9, 2, 'Cabin Duffel', 'cabin-duffel', 'ALG-024', 'A cabin-sized duffel with a shoe pocket for short work trips.', 'The Cabin Duffel has carry handles and a detachable shoulder strap. A woven label or embroidery works better than a large screen print on this fabric.', 'Volume: 35 litres
Pocket: Shoe pocket
Strap: Detachable
Fabric: Recycled polyester', 17.000, 0, 1, '2026-11-09 09:00:00'),
(25, 9, 2, 'RFID Passport Wallet', 'rfid-passport-wallet', 'ALG-025', 'A slim wallet that holds a passport, cards and a boarding pass.', 'The RFID Passport Wallet blocks casual card skimming and closes with a snap. Debossed initials or a small logo fit the front cover.', 'Holds: Passport and 4 cards
Closure: Snap
Lining: RFID blocking
Marking: Deboss', 4.500, 1, 1, '2026-11-10 09:00:00'),
(26, 10, 1, 'Leather Card Holder', 'leather-card-holder', 'ALG-026', 'A four-card holder that slips into a jacket pocket.', 'The Leather Card Holder is a small personal gift with a smooth front for foil or blind deboss. It is not a full wallet, so the gift stays light.', 'Capacity: 4 cards
Material: PU leather
Closure: Open sides
Marking: Front cover', 4.000, 0, 1, '2026-11-11 09:00:00'),
(27, 10, 1, 'Compact Umbrella', 'compact-umbrella', 'ALG-027', 'A folding umbrella with a sleeve for conference bags.', 'The Compact Umbrella opens to a standard canopy and folds into a matching sleeve. A logo can be printed on a canopy panel and on the sleeve.', 'Fold: 3 stage
Canopy: Pongee
Handle: Soft grip
Sleeve: Included', 3.500, 0, 1, '2026-11-12 09:00:00'),
(28, 11, 2, 'Round Button Badge', 'round-button-badge', 'ALG-028', 'A pin-back button for campaigns that need a high quantity.', 'The Round Button Badge is a classic giveaway for registrations and school or community days. Artwork should stay simple so it reads at arm''s length.', 'Back: Metal pin
Face: Mylar coated
Packing: Bulk bag
Artwork: Full colour', 0.950, 0, 1, '2026-11-13 09:00:00'),
(29, 11, 2, 'Round Stress Ball', 'round-stress-ball', 'ALG-029', 'A soft round stress ball for desks and exhibition bowls.', 'The Round Stress Ball is inexpensive, light to ship and easy to print in one colour. It works best as a high-volume promotional giveaway.', 'Material: Polyurethane foam
Shape: Round
Print: One colour
Packing: Bulk', 1.000, 0, 1, '2026-11-14 09:00:00'),
(30, 11, 2, 'Stylus Keyring', 'stylus-keyring', 'ALG-030', 'A metal keyring with a soft stylus tip for touch screens.', 'The Stylus Keyring is a small add-on for lanyards and conference wallets. Laser marking on the barrel stays readable at this size.', 'Tip: Soft stylus
Ring: Split ring
Body: Metal
Marking: Laser', 1.500, 0, 1, '2026-11-15 09:00:00'),
(31, 12, 1, 'Year-End Celebration Box', 'year-end-celebration-box', 'ALG-031', 'A seasonal box with a tumbler, notebook and wrapped sweets.', 'The Year-End Celebration Box is a sample seasonal gift for December client drops. The outer sleeve can carry the year and a short thank-you line.', 'Includes: Tumbler, notebook and sweets
Sleeve: Seasonal print
Sweets: Individually wrapped
Box: Rigid', 12.500, 0, 1, '2026-11-16 09:00:00'),
(32, 12, 1, 'Celebration Lapel Pin Set', 'celebration-lapel-pin-set', 'ALG-032', 'A pair of lapel pins for staff to wear during a celebration week.', 'The Celebration Lapel Pin Set ships as two pins on a card. The shape in this sample is a simple circle so a monogram stays clear.', 'Quantity: 2 pins
Backing: Butterfly clutch
Card: Printed
Finish: Plated', 2.500, 0, 1, '2026-11-17 09:00:00'),
(33, 13, 2, 'Reflective Safety Vest', 'reflective-safety-vest', 'ALG-033', 'A lightweight vest with reflective bands for site tours and road events.', 'The Reflective Safety Vest is for visitors and crews who need to be seen. A logo can be printed on the chest if it does not cover the reflective bands.', 'Fabric: Polyester mesh
Closure: Front zip
Bands: Reflective
Standard note: Confirm local site rules before use', 3.500, 0, 1, '2026-11-18 09:00:00'),
(34, 13, 2, 'Multi-tool Keychain', 'multi-tool-keychain', 'ALG-034', 'A pocket multi-tool with a knife-free bit set for everyday fixes.', 'The Multi-tool Keychain includes a small set of bits and a carabiner. It avoids a blade so it is easier to hand out at events. The body can be laser-marked.', 'Tools: Screw bits and opener
Blade: None
Clip: Carabiner
Marking: Laser on body', 4.000, 0, 1, '2026-11-19 09:00:00'),
(35, 14, 1, 'Engraved Metal Card', 'engraved-metal-card', 'ALG-035', 'A metal contact card engraved with a name, role and phone number.', 'The Engraved Metal Card is a customized alternative to a paper business card. Each card is marked to order, so the sample shop treats the line as a made-to-brief gift.', 'Material: Stainless steel
Size: Card size
Engraving: Front face
Edge: Brushed', 5.000, 1, 1, '2026-11-20 09:00:00'),
(36, 14, 1, 'Photo Frame with Plate', 'photo-frame-with-plate', 'ALG-036', 'A desk frame with a metal plate for a name, date or short message.', 'The Photo Frame with Plate is for retirements, project completions and team photos. The plate is separate from the image so the message can be set without reprinting the photo.', 'Opening: Glass
Stand: Desk strut
Plate: Engraved metal
Backing: Easy open', 7.000, 0, 1, '2026-11-21 09:00:00'),
(37, 15, 3, 'Gym Drawstring Bag', 'gym-drawstring-bag', 'ALG-037', 'A light drawstring bag for kits, towels and event fitness days.', 'The Gym Drawstring Bag is easy to pack flat and print in one or two colours. It is part of the active-lifestyle range rather than a heavy travel bag.', 'Fabric: Polyester
Closure: Drawcord
Pocket: Front slip
Print: One or two colours', 2.500, 0, 1, '2026-11-22 09:00:00'),
(38, 15, 3, 'Stainless Sports Bottle', 'stainless-sports-bottle', 'ALG-038', 'A sports bottle with a flip spout for training and wellness events.', 'The Stainless Sports Bottle is lighter in the hand than the desk bottle and uses a sports lid. A wrap print works around the centre band.', 'Lid: Flip spout
Body: Stainless steel
Carry: None
Care: Hand wash', 4.000, 0, 1, '2026-11-23 09:00:00'),
(39, 16, 1, 'Still Water Labelled Case', 'still-water-labelled-case', 'ALG-039', 'A case of still water with a custom label for meetings and receptions.', 'The Still Water Labelled Case uses a plain bottle so the label does the branding. Labels in this sample are full colour and wrap most of the bottle.', 'Water: Still
Bottle: 330 ml
Label: Full colour wrap
Storage: Cool and dry', 4.500, 0, 1, '2026-11-24 09:00:00'),
(40, 16, 1, 'Sparkling Water Labelled Case', 'sparkling-water-labelled-case', 'ALG-040', 'A case of sparkling water with the same label system as the still water.', 'The Sparkling Water Labelled Case gives hospitality teams a second option without a second label design. Bottle size and case counts match the still water line.', 'Water: Sparkling
Bottle: 330 ml
Label: Full colour wrap
Storage: Cool and dry', 5.500, 1, 1, '2026-11-25 09:00:00');

INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary) VALUES
(1, 'images/products/recycled-cotton-tote-1.jpg', 'Recycled Cotton Tote, main view', 0, 1),
(1, 'images/products/recycled-cotton-tote-2.jpg', 'Recycled Cotton Tote, detail view', 1, 0),
(2, 'images/products/bamboo-desk-organiser-1.jpg', 'Bamboo Desk Organiser, main view', 0, 1),
(2, 'images/products/bamboo-desk-organiser-2.jpg', 'Bamboo Desk Organiser, detail view', 1, 0),
(3, 'images/products/cork-notebook-set-1.jpg', 'Cork Notebook Set, main view', 0, 1),
(3, 'images/products/cork-notebook-set-2.jpg', 'Cork Notebook Set, detail view', 1, 0),
(4, 'images/products/wireless-charging-pad-1.jpg', 'Wireless Charging Pad, main view', 0, 1),
(4, 'images/products/wireless-charging-pad-2.jpg', 'Wireless Charging Pad, detail view', 1, 0),
(5, 'images/products/metal-usb-flash-drive-1.jpg', 'Metal USB Flash Drive, main view', 0, 1),
(5, 'images/products/metal-usb-flash-drive-2.jpg', 'Metal USB Flash Drive, detail view', 1, 0),
(6, 'images/products/mini-bluetooth-speaker-1.jpg', 'Mini Bluetooth Speaker, main view', 0, 1),
(6, 'images/products/mini-bluetooth-speaker-2.jpg', 'Mini Bluetooth Speaker, detail view', 1, 0),
(7, 'images/products/14-inch-laptop-sleeve-1.jpg', '14 Inch Laptop Sleeve, main view', 0, 1),
(7, 'images/products/14-inch-laptop-sleeve-2.jpg', '14 Inch Laptop Sleeve, detail view', 1, 0),
(8, 'images/products/matte-steel-bottle-1.jpg', 'Matte Steel Bottle, main view', 0, 1),
(8, 'images/products/matte-steel-bottle-2.jpg', 'Matte Steel Bottle, detail view', 1, 0),
(9, 'images/products/ceramic-mug-1.jpg', 'Ceramic Mug, main view', 0, 1),
(9, 'images/products/ceramic-mug-2.jpg', 'Ceramic Mug, detail view', 1, 0),
(10, 'images/products/double-wall-tumbler-1.jpg', 'Double Wall Tumbler, main view', 0, 1),
(10, 'images/products/double-wall-tumbler-2.jpg', 'Double Wall Tumbler, detail view', 1, 0),
(11, 'images/products/glass-carafe-set-1.jpg', 'Glass Carafe Set, main view', 0, 1),
(11, 'images/products/glass-carafe-set-2.jpg', 'Glass Carafe Set, detail view', 1, 0),
(12, 'images/products/brass-ballpoint-pen-1.jpg', 'Brass Ballpoint Pen, main view', 0, 1),
(12, 'images/products/brass-ballpoint-pen-2.jpg', 'Brass Ballpoint Pen, detail view', 1, 0),
(13, 'images/products/hardcover-journal-1.jpg', 'Hardcover Journal, main view', 0, 1),
(13, 'images/products/hardcover-journal-2.jpg', 'Hardcover Journal, detail view', 1, 0),
(14, 'images/products/classic-polo-shirt-1.jpg', 'Classic Polo Shirt, main view', 0, 1),
(14, 'images/products/classic-polo-shirt-2.jpg', 'Classic Polo Shirt, detail view', 1, 0),
(15, 'images/products/cotton-cap-1.jpg', 'Cotton Cap, main view', 0, 1),
(15, 'images/products/cotton-cap-2.jpg', 'Cotton Cap, detail view', 1, 0),
(16, 'images/products/fleece-zip-jacket-1.jpg', 'Fleece Zip Jacket, main view', 0, 1),
(16, 'images/products/fleece-zip-jacket-2.jpg', 'Fleece Zip Jacket, detail view', 1, 0),
(17, 'images/products/retractable-banner-stand-1.jpg', 'Retractable Banner Stand, main view', 0, 1),
(17, 'images/products/retractable-banner-stand-2.jpg', 'Retractable Banner Stand, detail view', 1, 0),
(18, 'images/products/lanyard-and-badge-set-1.jpg', 'Lanyard and Badge Set, main view', 0, 1),
(18, 'images/products/lanyard-and-badge-set-2.jpg', 'Lanyard and Badge Set, detail view', 1, 0),
(19, 'images/products/welcome-desk-set-1.jpg', 'Welcome Desk Set, main view', 0, 1),
(19, 'images/products/welcome-desk-set-2.jpg', 'Welcome Desk Set, detail view', 1, 0),
(20, 'images/products/traveller-gift-box-1.jpg', 'Traveller Gift Box, main view', 0, 1),
(20, 'images/products/traveller-gift-box-2.jpg', 'Traveller Gift Box, detail view', 1, 0),
(21, 'images/products/executive-stationery-set-1.jpg', 'Executive Stationery Set, main view', 0, 1),
(21, 'images/products/executive-stationery-set-2.jpg', 'Executive Stationery Set, detail view', 1, 0),
(22, 'images/products/crystal-rectangle-award-1.jpg', 'Crystal Rectangle Award, main view', 0, 1),
(22, 'images/products/crystal-rectangle-award-2.jpg', 'Crystal Rectangle Award, detail view', 1, 0),
(23, 'images/products/walnut-plaque-1.jpg', 'Walnut Plaque, main view', 0, 1),
(23, 'images/products/walnut-plaque-2.jpg', 'Walnut Plaque, detail view', 1, 0),
(24, 'images/products/cabin-duffel-1.jpg', 'Cabin Duffel, main view', 0, 1),
(24, 'images/products/cabin-duffel-2.jpg', 'Cabin Duffel, detail view', 1, 0),
(25, 'images/products/rfid-passport-wallet-1.jpg', 'RFID Passport Wallet, main view', 0, 1),
(25, 'images/products/rfid-passport-wallet-2.jpg', 'RFID Passport Wallet, detail view', 1, 0),
(26, 'images/products/leather-card-holder-1.jpg', 'Leather Card Holder, main view', 0, 1),
(26, 'images/products/leather-card-holder-2.jpg', 'Leather Card Holder, detail view', 1, 0),
(27, 'images/products/compact-umbrella-1.jpg', 'Compact Umbrella, main view', 0, 1),
(27, 'images/products/compact-umbrella-2.jpg', 'Compact Umbrella, detail view', 1, 0),
(28, 'images/products/round-button-badge-1.jpg', 'Round Button Badge, main view', 0, 1),
(28, 'images/products/round-button-badge-2.jpg', 'Round Button Badge, detail view', 1, 0),
(29, 'images/products/round-stress-ball-1.jpg', 'Round Stress Ball, main view', 0, 1),
(29, 'images/products/round-stress-ball-2.jpg', 'Round Stress Ball, detail view', 1, 0),
(30, 'images/products/stylus-keyring-1.jpg', 'Stylus Keyring, main view', 0, 1),
(30, 'images/products/stylus-keyring-2.jpg', 'Stylus Keyring, detail view', 1, 0),
(31, 'images/products/year-end-celebration-box-1.jpg', 'Year-End Celebration Box, main view', 0, 1),
(31, 'images/products/year-end-celebration-box-2.jpg', 'Year-End Celebration Box, detail view', 1, 0),
(32, 'images/products/celebration-lapel-pin-set-1.jpg', 'Celebration Lapel Pin Set, main view', 0, 1),
(32, 'images/products/celebration-lapel-pin-set-2.jpg', 'Celebration Lapel Pin Set, detail view', 1, 0),
(33, 'images/products/reflective-safety-vest-1.jpg', 'Reflective Safety Vest, main view', 0, 1),
(33, 'images/products/reflective-safety-vest-2.jpg', 'Reflective Safety Vest, detail view', 1, 0),
(34, 'images/products/multi-tool-keychain-1.jpg', 'Multi-tool Keychain, main view', 0, 1),
(34, 'images/products/multi-tool-keychain-2.jpg', 'Multi-tool Keychain, detail view', 1, 0),
(35, 'images/products/engraved-metal-card-1.jpg', 'Engraved Metal Card, main view', 0, 1),
(35, 'images/products/engraved-metal-card-2.jpg', 'Engraved Metal Card, detail view', 1, 0),
(36, 'images/products/photo-frame-with-plate-1.jpg', 'Photo Frame with Plate, main view', 0, 1),
(36, 'images/products/photo-frame-with-plate-2.jpg', 'Photo Frame with Plate, detail view', 1, 0),
(37, 'images/products/gym-drawstring-bag-1.jpg', 'Gym Drawstring Bag, main view', 0, 1),
(37, 'images/products/gym-drawstring-bag-2.jpg', 'Gym Drawstring Bag, detail view', 1, 0),
(38, 'images/products/stainless-sports-bottle-1.jpg', 'Stainless Sports Bottle, main view', 0, 1),
(38, 'images/products/stainless-sports-bottle-2.jpg', 'Stainless Sports Bottle, detail view', 1, 0),
(39, 'images/products/still-water-labelled-case-1.jpg', 'Still Water Labelled Case, main view', 0, 1),
(39, 'images/products/still-water-labelled-case-2.jpg', 'Still Water Labelled Case, detail view', 1, 0),
(40, 'images/products/sparkling-water-labelled-case-1.jpg', 'Sparkling Water Labelled Case, main view', 0, 1),
(40, 'images/products/sparkling-water-labelled-case-2.jpg', 'Sparkling Water Labelled Case, detail view', 1, 0);

INSERT INTO product_options (product_id, option_name, option_value, sort_order) VALUES
(1, 'Colour', 'Natural', 0),
(1, 'Colour', 'Forest', 1),
(1, 'Colour', 'Charcoal', 2),
(2, 'Finish', 'Natural bamboo', 0),
(3, 'Colour', 'Sand', 0),
(3, 'Colour', 'Olive', 1),
(4, 'Colour', 'Black', 0),
(4, 'Colour', 'White', 1),
(5, 'Capacity', '16GB', 0),
(5, 'Capacity', '32GB', 1),
(5, 'Capacity', '64GB', 2),
(6, 'Colour', 'Slate', 0),
(6, 'Colour', 'Sand', 1),
(7, 'Colour', 'Navy', 0),
(7, 'Colour', 'Grey', 1),
(8, 'Colour', 'Matte Black', 0),
(8, 'Colour', 'Steel', 1),
(8, 'Colour', 'Sage', 2),
(8, 'Capacity', '500ml', 3),
(8, 'Capacity', '750ml', 4),
(9, 'Colour', 'White', 0),
(9, 'Colour', 'Ink', 1),
(10, 'Colour', 'Copper', 0),
(10, 'Colour', 'Black', 1),
(11, 'Size', '1 litre', 0),
(12, 'Ink', 'Blue', 0),
(12, 'Ink', 'Black', 1),
(13, 'Colour', 'Navy', 0),
(13, 'Colour', 'Burgundy', 1),
(14, 'Colour', 'White', 0),
(14, 'Colour', 'Navy', 1),
(14, 'Colour', 'Black', 2),
(14, 'Size', 'S', 3),
(14, 'Size', 'M', 4),
(14, 'Size', 'L', 5),
(14, 'Size', 'XL', 6),
(15, 'Colour', 'Black', 0),
(15, 'Colour', 'Khaki', 1),
(16, 'Colour', 'Charcoal', 0),
(16, 'Colour', 'Navy', 1),
(16, 'Size', 'S', 2),
(16, 'Size', 'M', 3),
(16, 'Size', 'L', 4),
(16, 'Size', 'XL', 5),
(17, 'Size', '85 x 200 cm', 0),
(18, 'Colour', 'Black', 0),
(18, 'Colour', 'Royal Blue', 1),
(18, 'Colour', 'Red', 2),
(19, 'Theme', 'Neutral', 0),
(19, 'Theme', 'Forest', 1),
(20, 'Theme', 'City', 0),
(20, 'Theme', 'Coast', 1),
(21, 'Colour', 'Black', 0),
(21, 'Colour', 'Navy', 1),
(22, 'Size', '15 cm', 0),
(22, 'Size', '20 cm', 1),
(23, 'Size', 'A5', 0),
(23, 'Size', 'A4', 1),
(24, 'Colour', 'Black', 0),
(24, 'Colour', 'Olive', 1),
(25, 'Colour', 'Tan', 0),
(25, 'Colour', 'Black', 1),
(26, 'Colour', 'Black', 0),
(26, 'Colour', 'Cognac', 1),
(27, 'Colour', 'Navy', 0),
(27, 'Colour', 'Black', 1),
(28, 'Size', '25 mm', 0),
(28, 'Size', '38 mm', 1),
(28, 'Size', '58 mm', 2),
(29, 'Colour', 'Blue', 0),
(29, 'Colour', 'Green', 1),
(29, 'Colour', 'Yellow', 2),
(30, 'Colour', 'Black', 0),
(30, 'Colour', 'Silver', 1),
(31, 'Theme', 'Gold', 0),
(31, 'Theme', 'Forest green', 1),
(32, 'Finish', 'Gold tone', 0),
(32, 'Finish', 'Silver tone', 1),
(33, 'Colour', 'Yellow', 0),
(33, 'Colour', 'Orange', 1),
(33, 'Size', 'M', 2),
(33, 'Size', 'L', 3),
(33, 'Size', 'XL', 4),
(34, 'Finish', 'Steel', 0),
(34, 'Finish', 'Black', 1),
(35, 'Finish', 'Silver', 0),
(35, 'Finish', 'Black', 1),
(36, 'Size', '5 x 7 inch', 0),
(36, 'Size', '8 x 10 inch', 1),
(37, 'Colour', 'Black', 0),
(37, 'Colour', 'Green', 1),
(38, 'Colour', 'Blue', 0),
(38, 'Colour', 'Silver', 1),
(38, 'Capacity', '600ml', 2),
(38, 'Capacity', '800ml', 3),
(39, 'Pack', '12 x 330 ml', 0),
(39, 'Pack', '24 x 330 ml', 1),
(40, 'Pack', '12 x 330 ml', 0),
(40, 'Pack', '24 x 330 ml', 1);

INSERT INTO blog_posts (title, slug, excerpt, content, image_path, author, is_published, published_at) VALUES
('How to choose corporate gifts people keep', 'how-to-choose-corporate-gifts-people-keep', 'A short guide to picking gifts that get used after the event, instead of gifts that sit in a drawer.', 'Start with the moment. A conference badge needs to be cheap and light. A client thank-you can cost more and should feel specific.

Then check three things: will the person use it in a normal week, is there a clear place for the logo, and can you deliver the quantity on time? AlQoud Gifts uses those three questions before a quote is built.

Useful beats novel. Bottles, notebooks and chargers win because they already have a job. A gift with no job is the one most likely to be left behind.

Finally, match the gift to the relationship. Staff kits can be consistent. Leadership gifts can be fewer and more carefully finished. The same catalogue can serve both if the sets are planned that way.', 'images/blog/choose-gifts.jpg', 'AlQoud Gifts', 1, '2026-11-02 09:00:00'),
('Planning branded merchandise for a conference', 'planning-branded-merchandise-for-a-conference', 'What to order, when to order it, and what to leave out of a conference merchandise plan.', 'Count the people first. Delegates, speakers, staff and a small spare pile are four different numbers. Ordering one round quantity for all of them usually wastes the expensive items.

Lanyards, badges and a simple giveaway cover almost everyone. Save bottles, notebooks and tech gifts for speakers, sponsors and the staff who are on site all week.

Artwork should be locked before production, not during it. A late logo file is the most common reason a stand opens with plain lanyards.

Pack a small repair kit for the booth: extra badges, spare lanyards and a few unmarked items. AlQoud Gifts recommends that spare pile in every conference quote.', 'images/blog/conference-merchandise.jpg', 'AlQoud Gifts', 1, '2026-11-08 09:00:00'),
('Sustainable gifting for modern teams', 'sustainable-gifting-for-modern-teams', 'Lower-waste gifting is mostly about choosing items people already need.', 'A recycled tote only helps if someone carries it. A bamboo organiser only helps if it replaces a plastic cup of pens. The material is the second decision, after use.

Ask suppliers what the item is made from, whether a part can be refilled, and how it should be packed. A glass carafe in a huge foam carton can undo the point of the gift.

AlQoud Gifts groups lower-impact products under Eco-friendly and Sustainable Gifts so teams can browse them together. They are still normal catalogue items, with normal logo areas.

Be honest on the product page. Say recycled cotton if that is the cloth. Do not stretch a single material claim across a whole gift set.', 'images/blog/sustainable-gifting.jpg', 'AlQoud Gifts', 1, '2026-11-12 09:00:00'),
('A simple guide to logo placement', 'a-simple-guide-to-logo-placement', 'Where a mark should sit on bottles, shirts, notebooks and small giveaways.', 'One clear mark is better than four faint ones. Pick the surface people actually see: the chest of a polo, the front of a notebook, the centre of a bottle.

Leave a margin. Embroidery that runs into a seam, and print that touches a lid thread, both look unfinished. The product page options do not replace a quick mockup.

Small metal items such as pens and keyrings should be laser-marked or debossed. A full-colour print on a tiny barrel usually turns to a blur.

Send the logo as a vector, with the colour values written down. AlQoud Gifts can then keep the same mark consistent across a shirt, a bottle and a box.', 'images/blog/logo-placement.jpg', 'AlQoud Gifts', 1, '2026-11-18 09:00:00'),
('Welcome kits for new employees', 'welcome-kits-for-new-employees', 'A practical first-week kit is more welcome than a single novelty item.', 'A new colleague needs something for the desk, something to write with, and something to drink from. That is why the sample Welcome Desk Set pairs a journal, a pen and a mug.

Add the person by name on a card or a band. The products can stay standard while the note makes the kit feel individual.

Order against confirmed start dates, with a small buffer for last-minute joiners. Kits that arrive a week late miss the point.

Keep a stored list of sizes if the kit later grows to include a polo or a jacket. Apparel without a size check is the fastest way to create returns.', 'images/blog/welcome-kits.jpg', 'AlQoud Gifts', 1, '2026-11-22 09:00:00');

INSERT INTO reviews (product_id, name, rating, comment, created_at)
SELECT p.id, t.reviewer, t.stars,
       CONCAT(t.opening, p.name, t.closing),
       LEAST(NOW(), DATE_ADD(p.created_at, INTERVAL 1 + MOD(p.id * 3 + t.n * 5, 20) DAY))
FROM products p
JOIN (
  SELECT 0 AS n, 'Fatima' AS reviewer, 5 AS stars, 'We ordered the ' AS opening, ' for our team and the quality is excellent.' AS closing
  UNION ALL SELECT 1, 'Ali', 4, 'The ', ' looks great and works well as a corporate gift.'
  UNION ALL SELECT 2, 'Mariam', 5, 'Our clients loved the ', '. We will order again.'
  UNION ALL SELECT 3, 'Hassan', 3, 'The ', ' is good, but delivery took longer than expected.'
  UNION ALL SELECT 4, 'Noor', 4, 'Good value for the ', ' and the logo marking came out neatly.'
  UNION ALL SELECT 5, 'Yousif', 5, 'The ', ' is exactly as described. Very happy with it.'
  UNION ALL SELECT 6, 'Zainab', 4, 'We chose the ', ' for a staff event and it was well packaged.'
  UNION ALL SELECT 7, 'Khalid', 5, 'Great choice: the ', ' suited our branding perfectly.'
) t ON MOD(p.id + t.n, 8) IN (0, 1, 2)
WHERE p.is_active = 1;

-- Additive catalogue import. Apply to the existing shop after its base schema and seed.
-- A NULL price means the supplier requires a quote. Import order never determines identity.
USE shop;
SET NAMES utf8mb4;
ALTER TABLE products MODIFY price DECIMAL(10,3) NULL;
DROP TEMPORARY TABLE IF EXISTS incoming_products;
CREATE TEMPORARY TABLE incoming_products (
  sku VARCHAR(64) PRIMARY KEY, slug VARCHAR(180) UNIQUE, name VARCHAR(200),
  category_slug VARCHAR(160), brand_slug VARCHAR(160), summary VARCHAR(500), description TEXT,
  specifications TEXT, price DECIMAL(10,3), is_new TINYINT(1), image_path VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
START TRANSACTION;
INSERT INTO categories(name,slug,image_path,sort_order) VALUES
('Pins and Badges', 'pins-and-badges', 'assets/supplier/p184-15379.webp', '17'),
('ID Supplies and Lanyards', 'id-solutions', 'assets/supplier/p196-16701.webp', '18'),
('Product Packaging', 'product-packaging', 'assets/supplier/p253-20743.webp', '19'),
('Printed Stationery', 'printed-stationery', 'assets/supplier/p273-50987.webp', '20')
ON DUPLICATE KEY UPDATE slug=VALUES(slug);
INSERT INTO brands(name,slug,logo_path,sort_order) VALUES
('AlQoud Gifts Catalogue','alqoud-catalogue','assets/mark.svg',4)
ON DUPLICATE KEY UPDATE slug=VALUES(slug);
INSERT INTO incoming_products VALUES
('QF-JU-WCP-BR', 'qf-ju-wcp-br', 'Bamboo Wireless Charger · JU-WCP-BR', 'technology', 'alqoud-catalogue', 'Bamboo Wireless Charger', 'Bamboo Wireless Charger. Compatible with all mobile devices that support QI wireless charging (latest generations of Android and iPhone). Input: 9V / 2A. Wireless output: 10W. Product Size : 90 x 90 x 9 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: JU-WCP-BR
Catalogue page: 11', NULL, '0', 'assets/supplier/p011-664.webp'),
('QF-JU-WCP-1', 'qf-ju-wcp-1', 'Wireless Charger · JU-WCP-1', 'technology', 'alqoud-catalogue', 'Wireless Charger. Compatible with all mobile devices that support QI wireless charging (latest generations of Android and iPhone). Input: 5V / 1.5A. Wireless output: 15W. Product Size : 90 x 90 x 8 mm, Printing Options : Screen Printing, UV Printing', 'Wireless Charger. Compatible with all mobile devices that support QI wireless charging (latest generations of Android and iPhone). Input: 5V / 1.5A. Wireless output: 15W. Product Size : 90 x 90 x 8 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-WCP-1
Catalogue page: 11', NULL, '0', 'assets/supplier/p011-655.webp'),
('QF-WCP-BM6-WHT', 'qf-wcp-bm6-wht', 'Wireless Charger · WCP-BM6-WHT', 'technology', 'alqoud-catalogue', 'Wireless Charger', 'Wireless Charger. Made from Bamboo and Recycled ABS Plastic. Compatible with all mobile devices that support QI wireless charging. Input: 9V / 2.0A. Wireless output: 15W. Product Size : 100(dia) x 9 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: WCP-BM6-WHT
Catalogue page: 11', NULL, '0', 'assets/supplier/p011-710.webp'),
('QF-WCP-03', 'qf-wcp-03', 'Bamboo Wireless Charger Stand · WCP-03', 'technology', 'alqoud-catalogue', 'Bamboo Wireless Charger Stand', 'Bamboo Wireless Charger Stand. Compatible with all mobile devices that support QI wireless charging (latest generations of Android and iPhone). Input: 5V / 2A. Wireless output: 10W. Product Size : 72 x 120 x 85 mm, Printing Options : Screen Printing, UV DTF. Laser Engraving', 'Supplier model: WCP-03
Catalogue page: 12', NULL, '0', 'assets/supplier/p012-736.webp'),
('QF-JU-WCP-2-BK', 'qf-ju-wcp-2-bk', 'Wireless Charger Stand · JU-WCP-2-BK', 'technology', 'alqoud-catalogue', 'Wireless Charger Stand', 'Wireless Charger Stand. Compatible with all mobile devices that support QI wireless charging (latest generations of Android and iPhone). Input: 5V / 1.5A. Wireless output: 5W. Product Size : 90 x 145 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-WCP-2-BK
Catalogue page: 12', NULL, '0', 'assets/supplier/p012-761.webp'),
('QF-WCP-L7', 'qf-wcp-l7', 'Wireless Charging Station · WCP-L7', 'technology', 'alqoud-catalogue', 'Wireless Charging Station', 'Wireless Charging Station. Dual-coil design for Phone, Watch and earphones. USB-C Input: 12V/2.5A, 9V/3A, 5V/4A. Phone Wireless output: 15W. Watch Wireless output : 2.5W. Earphone Wireless output : 3W. Product Size : 136 x 66.7 x 18 mm, Printing Options : Laser Engraving ( Light-up Logo )', 'Supplier model: WCP-L7
Catalogue page: 13', NULL, '0', 'assets/supplier/p013-786.webp'),
('QF-JU-WDS2-BM', 'qf-ju-wds2-bm', 'Bamboo wireless charging station · JU-WDS2-BM', 'technology', 'alqoud-catalogue', 'Bamboo wireless charging station · JU-WDS2-BM', 'Bamboo wireless charging station · JU-WDS2-BM', 'Supplier model: JU-WDS2-BM
Catalogue page: 14', NULL, '0', 'assets/supplier/p014-897.webp'),
('QF-WDS4', 'qf-wds4', 'Cork Pen holder with Wireless Charger · WDS4', 'technology', 'alqoud-catalogue', 'Cork Pen holder with Wireless Charger', 'Cork Pen holder with Wireless Charger. Simply place your Qi-compatible device on it and let charge. Organize desk items such as pens & etc. Input: DC9V-2A, Wireless Output: 10W. Product Size : 159 x 106 x 106 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: WDS4
Catalogue page: 14', NULL, '0', 'assets/supplier/p014-883.webp'),
('QF-WDS3-BK', 'qf-wds3-bk', 'Multifunctional Desktop Pen Holder with Wireless Charging · WDS3-BK', 'technology', 'alqoud-catalogue', 'Multifunctional Desktop Pen Holder with Wireless Charging', 'Multifunctional Desktop Pen Holder with Wireless Charging. Compatible with QI-Standard mobile devices, USB A & USB C charging ports, Input : DC 5V / 2 A, Wireless output : 5W. Product Size : 156 x 98.5 x 95 mm, Printing Options : Laser Engraving ( Light-up )', 'Supplier model: WDS3-BK
Catalogue page: 14', NULL, '0', 'assets/supplier/p014-880.webp'),
('QF-JU-WDS-B', 'qf-ju-wds-b', 'Bamboo Wireless Desk Charging Pad & Organizer · JU-WDS-B', 'technology', 'alqoud-catalogue', 'Bamboo Wireless Desk Charging Pad & Organizer', 'Bamboo Wireless Desk Charging Pad & Organizer. Bamboo material provides a elegent look for this station organizer with built-in wireless charger. Input: 5V-2A, Wireless Output: 5W. Product Size : 210 x 210 x 18 mm, Printing Options : UV DTF, Laser Engraving', 'Supplier model: JU-WDS-B
Catalogue page: 15', NULL, '0', 'assets/supplier/p015-924.webp'),
('QF-WCP-BM8', 'qf-wcp-bm8', 'Bamboo Wireless Charger with Mug Heater · WCP-BM8', 'technology', 'alqoud-catalogue', 'Bamboo Wireless Charger with Mug Heater', 'Bamboo Wireless Charger with Mug Heater. Made of bamboo with a large surface enabling the cup to be heated and the device to be charged simultaneously. Overheating and overcharge protection system. Input: 9V-2A, Wireless Output: 15W. Product Size : 200 x 110 x 16 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Supplier model: WCP-BM8
Catalogue page: 15', NULL, '0', 'assets/supplier/p015-904.webp'),
('QF-SPK-005-BLK', 'qf-spk-005-blk', 'Bluetooth Fabric Speaker · SPK-005-BLK', 'technology', 'alqoud-catalogue', 'Bluetooth Fabric Speaker. Abs material speaker with strap. Has a memory card slot and FM radio function. Long lasting battery life and compatible with most mobile phones. Product Size : 115 x 75 x 35 mm, Printing Options : UV Printing', 'Bluetooth Fabric Speaker. Abs material speaker with strap. Has a memory card slot and FM radio function. Long lasting battery life and compatible with most mobile phones. Product Size : 115 x 75 x 35 mm, Printing Options : UV Printing', 'Supplier model: SPK-005-BLK
Catalogue page: 16', NULL, '0', 'assets/supplier/p016-938.webp'),
('QF-MS-05', 'qf-ms-05', 'Bluetooth Speaker with Wireless Charging · MS-05', 'technology', 'alqoud-catalogue', 'Bluetooth Speaker with Wireless Charging', 'Bluetooth Speaker with Wireless Charging. Light up logo. Mobile holder with wireless function. Frequency Response: 100Hz-20KHz. Loudspeaker Output: 3W, Wireless Output: 5W. Product Size : 112 x 83 x 76 mm, Printing Options : Laser Engraving ( Light-up logo )', 'Supplier model: MS-05
Catalogue page: 17', NULL, '0', 'assets/supplier/p017-1046.webp'),
('QF-SPK-WC4-BLK', 'qf-spk-wc4-blk', 'Wireless charger and Bluetooth speaker · SPK-WC4-BLK', 'technology', 'alqoud-catalogue', 'Multi-function Wireless Charger Bluetooth Speaker with Digital Clock, Black ABS material with LED light up logo. Loudspeaker Output: 3W, Wireless Output: 15W. Product Size : 97 x 122 x 91 mm, Printing Options : Laser Engraving ( Light-up logo )', 'Multi-function Wireless Charger Bluetooth Speaker with Digital Clock, Black ABS material with LED light up logo. Loudspeaker Output: 3W, Wireless Output: 15W. Product Size : 97 x 122 x 91 mm, Printing Options : Laser Engraving ( Light-up logo )', 'Supplier model: SPK-WC4-BLK
Catalogue page: 17', NULL, '0', 'assets/supplier/p017-1106.webp'),
('QF-MS-11', 'qf-ms-11', 'Bamboo Speaker with Wireless Charger · MS-11', 'technology', 'alqoud-catalogue', 'Bamboo Speaker with Wireless Charger', 'Bamboo Speaker with Wireless Charger. Bamboo design, top area has a 5W wireless charging function. 400mAh Battery. Charging time : 2 hours. Playing time : 3 hours. Product Size : 62 x 64 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Supplier model: MS-11
Catalogue page: 17', NULL, '0', 'assets/supplier/p017-1088.webp'),
('QF-MS-CW2', 'qf-ms-cw2', 'Wireless Charger Speaker, Li-ion polymer battery · MS-CW2', 'technology', 'alqoud-catalogue', 'Wireless Charger Speaker, Li-ion polymer battery: 600mAh', 'Wireless Charger Speaker, Li-ion polymer battery: 600mAh. Distance: 10 meters, Loudspeaker output: 5W, Frequency : 100Hz - ���������������������������������������������������������������������� Product Size : 123 x 86.5 x 57 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: MS-CW2
Catalogue page: 18', NULL, '0', 'assets/supplier/p018-1185.webp'),
('QF-MS-C3', 'qf-ms-c3', 'Bluetooth Speaker, Li-ion polymer battery · MS-C3', 'technology', 'alqoud-catalogue', 'Bluetooth Speaker, Li-ion polymer battery: 500mAh, Distance: 10 ������������������������������������������������������� Frequency : 100Hz -15kHz', 'Bluetooth Speaker, Li-ion polymer battery: 500mAh, Distance: 10 ������������������������������������������������������� Frequency : 100Hz -15kHz. Input : DV 5V-2A, Wireless Output: 5W. Product Size : 71 x 73 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: MS-C3
Catalogue page: 18', NULL, '0', 'assets/supplier/p018-1164.webp'),
('QF-MS-CW1', 'qf-ms-cw1', 'Wireless Charger Speaker, Li-ion polymer battery · MS-CW1', 'technology', 'alqoud-catalogue', 'Wireless Charger Speaker, Li-ion polymer battery: 600mAh, Distance: 10 meters, Loudspeaker output: 5W, Frequency: 200Hz ������������������������������������������������������������������ 5W', 'Wireless Charger Speaker, Li-ion polymer battery: 600mAh, Distance: 10 meters, Loudspeaker output: 5W, Frequency: 200Hz ������������������������������������������������������������������ 5W. Product Size : 107 x 75 x 64 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: MS-CW1
Catalogue page: 18', NULL, '0', 'assets/supplier/p018-1141.webp'),
('QF-MS-09', 'qf-ms-09', 'Lamp Bamboo Speaker · MS-09', 'technology', 'alqoud-catalogue', 'Lamp Bamboo Speaker', 'Lamp Bamboo Speaker. Wireless Speaker made from natural bamboo. Has an integrated mood light that can light up in multicolor. Bluetooth Connection. Capacity : 350mAh. Playing time: 2-3 hrs. Product Size : 60 (dia) x 105 mm, Printing Options : Screen Printing, DTF Printing', 'Supplier model: MS-09
Catalogue page: 19', NULL, '0', 'assets/supplier/p019-1218.webp'),
('QF-SPK-BM4-WHT', 'qf-spk-bm4-wht', 'Bluetooth Speaker · SPK-BM4-WHT', 'technology', 'alqoud-catalogue', 'Bluetooth Speaker', 'Bluetooth Speaker. Made from Bamboo and Recycled Plastic. Speaker output : 5W, Input port : AUX, Lithium-polymer battery : 1200mAh, Playtime : (75% volume) 6 hours. Product Size : 75 (dia) x 88 mm, Printing Options : UV Printing, Screen Printing, DTF Printing', 'Supplier model: SPK-BM4-WHT
Catalogue page: 19', NULL, '0', 'assets/supplier/p019-1236.webp'),
('QF-MS-10', 'qf-ms-10', 'Night Light Wireless Speaker, Charger & Lamp · MS-10', 'technology', 'alqoud-catalogue', 'Night Light Wireless Speaker, Charger & Lamp. Compatible with QI-Standards mobile devices. Nightlamp has 3 level of Brightness. Touchbuttons, Portable and Simple to use. Product Size : 137 x 110 x 92 mm, Printing Options : Laser Engraving', 'Night Light Wireless Speaker, Charger & Lamp. Compatible with QI-Standards mobile devices. Nightlamp has 3 level of Brightness. Touchbuttons, Portable and Simple to use. Product Size : 137 x 110 x 92 mm, Printing Options : Laser Engraving', 'Supplier model: MS-10
Catalogue page: 19', NULL, '0', 'assets/supplier/p019-1238.webp'),
('QF-MS-08', 'qf-ms-08', '5.0 Bluetooth speaker with bamboo topside design & black rubberized base · MS-08', 'technology', 'alqoud-catalogue', '5.0 Bluetooth speaker with bamboo topside design & black rubberized base', '5.0 Bluetooth speaker with bamboo topside design & black rubberized base. Multicolor LED light on the middle. 300 Mah Lithium-ion battery. Has a SD card port & micro-usb charging port. Product Size : 60 x 50 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Supplier model: MS-08
Catalogue page: 20', NULL, '0', 'assets/supplier/p020-1259.webp'),
('QF-MS-07', 'qf-ms-07', 'Bluetooth speaker in ABS with bamboo casing and LED light indication · MS-07', 'technology', 'alqoud-catalogue', 'Bluetooth speaker in ABS with bamboo casing and LED light indication', 'Bluetooth speaker in ABS with bamboo casing and LED light indication. Rechargeable Lithium 450 mAh battery included. Includes a SD card port and an AUX/ USB cable. Hands free call function. Product Size : 50 x 60 mm, Printing Options : Screen Printing, Laser Engraving, UV DTF', 'Supplier model: MS-07
Catalogue page: 20', NULL, '0', 'assets/supplier/p020-1288.webp'),
('QF-MS-06', 'qf-ms-06', 'Mini Cube Bluetooth Speaker · MS-06', 'technology', 'alqoud-catalogue', 'Mini Cube Bluetooth Speaker. Light up logo bluetooth speaker - Small & Portable design. Frequency Response: 100Hz - 20KHz. Loudspeaker Output: 3W. Product Size : 41 x 46 x 41 mm, Printing Options : Laser Engraving ( Light-up logo )', 'Mini Cube Bluetooth Speaker. Light up logo bluetooth speaker - Small & Portable design. Frequency Response: 100Hz - 20KHz. Loudspeaker Output: 3W. Product Size : 41 x 46 x 41 mm, Printing Options : Laser Engraving ( Light-up logo )', 'Supplier model: MS-06
Catalogue page: 20', NULL, '0', 'assets/supplier/p020-1298.webp'),
('QF-EAR-01', 'qf-ear-01', 'Earphones with protective case · EAR-01', 'technology', 'alqoud-catalogue', 'Earphone presented on a white & grey plastic protective case, White earphone with a 3mm earphone jack. Cable lenght : 105 cm. Product Size : 68 x 45 x 22 mm, Printing Options : Screen Printing, UV Printing', 'Earphone presented on a white & grey plastic protective case, White earphone with a 3mm earphone jack. Cable lenght : 105 cm. Product Size : 68 x 45 x 22 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: EAR-01
Catalogue page: 21', NULL, '0', 'assets/supplier/p021-13340.webp'),
('QF-EAR-04', 'qf-ear-04', 'Bluetooth earphones in bamboo case · EAR-04', 'technology', 'alqoud-catalogue', 'Bluetooth earphones in bamboo case', 'Bluetooth earphones in bamboo case. Incredible Sound Quality. Comfortable Fit & Wide compatibility. Bluetooth Distance : 10m, Stereo Sound, Input : 5V, 0.3A, Playing Time : 2-3 hours. Product Size : 73 x 40 x 27 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: EAR-04
Catalogue page: 21', NULL, '0', 'assets/supplier/p021-1320.webp'),
('QF-EAR-B5-WHT', 'qf-ear-b5-wht', 'Bluetooth headphone with touch of bamboo · EAR-B5-WHT', 'technology', 'alqoud-catalogue', 'Bluetooth headphone with touch of bamboo', 'Bluetooth headphone with touch of bamboo. Portable and adjustable. Radio, microphone and micro SD slot functions. Output : 10mW, Input: 3.7V, Frequency : 2.402 - 2.480Ghz, SND : 95dB. Impedance : 32ohms. Product Size : 170 x 185 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving, DTF Printing', 'Supplier model: EAR-B5-WHT
Catalogue page: 22', NULL, '0', 'assets/supplier/p022-1356.webp'),
('QF-EAR-03', 'qf-ear-03', 'Bluetooth headphones · EAR-03', 'technology', 'alqoud-catalogue', 'Bluetooth headphones', 'Bluetooth headphones. ABS. Adjustable. Round plate for logo printing on both sides. Cushioned structure, bluetooth transmission and TF card reader. Autonomy up to 4 h. Functions include modes, volume control, play / pause button. 3.5mm headphone slot. Includes USB/micro USB cable to charge. Product Size : 160 x 180 x 80 mm Printing Options : Laser Markings, Sublimation, UV Printing', 'Supplier model: EAR-03
Catalogue page: 22', NULL, '0', 'assets/supplier/p022-1362.webp'),
('QF-WPB-CO-8K', 'qf-wpb-co-8k', '8,000 mAh Cork and Wheat Straw Wireless ECO Friendly Powerbank, made from Cork & Wheat Straw · WPB-CO-8K', 'technology', 'alqoud-catalogue', '8,000 mAh Cork and Wheat Straw Wireless ECO Friendly Powerbank, made from Cork & Wheat Straw', '8,000 mAh Cork and Wheat Straw Wireless ECO Friendly Powerbank, made from Cork & Wheat Straw. Lithium Polymer Battery. Input ( micro & type C ): DC 5V/2A. 2 USB Output : DC 5V/2.1A, Wireless Output : 5W. Product Size : 135 x 71 x 16 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: WPB-CO-8K
Catalogue page: 24', NULL, '0', 'assets/supplier/p024-1457.webp'),
('QF-JU-WPB-B8000', 'qf-ju-wpb-b8000', '8,000 mAh Bamboo Wireless Powerbank · JU-WPB-B8000', 'technology', 'alqoud-catalogue', '8,000 mAh Bamboo Wireless Powerbank', '8,000 mAh Bamboo Wireless Powerbank. Powerful, sustainable and ecologically responsible wireless charging. 2 Input ( micro & type C ): DC 5V/2A, 2 USB Output : DC 5V/2A. Wireless Output : 5W. Product Size : 145 x 68 x 16 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: JU-WPB-B8000
Catalogue page: 24', NULL, '0', 'assets/supplier/p024-1469.webp'),
('QF-PB-30K-WHT', 'qf-pb-30k-wht', '30,000 mAh Powerbank with Built-in cables & leather strap · PB-30K-WHT', 'technology', 'alqoud-catalogue', '30,000 mAh Powerbank with Built-in cables & leather strap. Semi matte finish. Lithium Polymer Battery. Product Size : 150 x 71 x 17 mm, Printing Options : UV Printing, Screen Printing', '30,000 mAh Powerbank with Built-in cables & leather strap. Semi matte finish. Lithium Polymer Battery. Product Size : 150 x 71 x 17 mm, Printing Options : UV Printing, Screen Printing', 'Supplier model: PB-30K-WHT
Catalogue page: 25', NULL, '0', 'assets/supplier/p025-1606.webp'),
('QF-JU-WPB-M10000-BK', 'qf-ju-wpb-m10000-bk', '10,000 mAh Light-Up Wireless Powerbank with Suction Cup · JU-WPB-M10000-BK', 'technology', 'alqoud-catalogue', '10,000 mAh Light-Up Wireless Powerbank with Suction Cup', '10,000 mAh Light-Up Wireless Powerbank with Suction Cup. Semi matte finish with a suction cup for your mobile. Lithium Polymer Battery. Input : DC 5V/2A, 2 USB Output : DC 5V/2.1A, Wireless Output : 5W. Product Size : 150 x 71 x 17 mm, Printing Options : Laser Engraving ( Light-up Logo )', 'Supplier model: JU-WPB-M10000-BK
Catalogue page: 26', NULL, '0', 'assets/supplier/p026-1729.webp'),
('QF-PB-8000-BK', 'qf-pb-8000-bk', '8,000 mAh Powerbank with Built-in Cables · PB-8000-BK', 'technology', 'alqoud-catalogue', '8,000 mAh Powerbank with Built-in Cables', '8,000 mAh Powerbank with Built-in Cables. STextured design powerbank with built-in cables & phone holder, Lithium Polymer Battery. Input : DC 5V/2.1A,Output : DC 5V/1A & DC 5V/2.1A. Product Size : 68 x 143 x 20 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: PB-8000-BK
Catalogue page: 26', NULL, '0', 'assets/supplier/p026-1771.webp'),
('QF-WPB-L10K-GRY', 'qf-wpb-l10k-gry', '10,000 mAh Light-Up Logo Wireless Powerbank with linen design · WPB-L10K-GRY', 'technology', 'alqoud-catalogue', '10,000 mAh Light-Up Logo Wireless Powerbank with linen design', '10,000 mAh Light-Up Logo Wireless Powerbank with linen design. Type-C Input : 5V/2.5A, Type-C Output : 5V/2A, USB Output 1 & 2 : 5V/2A. Wireless Charging Output : 15W. Product Size : 146.5 x 70.5 x 18 mm, Printing Options : Laser Engraving ( Light-up Logo )', 'Supplier model: WPB-L10K-GRY
Catalogue page: 27', NULL, '0', 'assets/supplier/p027-1792.webp'),
('QF-WPB-L10K-SADU', 'qf-wpb-l10k-sadu', '10,000 mAh Light-Up Logo Wireless Powerbank with sadu design · WPB-L10K-SADU', 'technology', 'alqoud-catalogue', '10,000 mAh Light-Up Logo Wireless Powerbank with sadu design', '10,000 mAh Light-Up Logo Wireless Powerbank with sadu design. Type-C Input : 5V/2.5A, Type-C Output : 5V/2A, USB Output 1 & 2 : 5V/2A. Wireless Charging Output : 15W. Product Size : 146.5 x 70.5 x 18 mm, Printing Options : Laser Engraving ( Light-up Logo )', 'Supplier model: WPB-L10K-SADU
Catalogue page: 27', NULL, '0', 'assets/supplier/p027-1792.webp'),
('QF-JU-WPB-4000', 'qf-ju-wpb-4000', '4,000 mAh Wireless Powerbank Wallet · JU-WPB-4000', 'technology', 'alqoud-catalogue', '4,000 mAh Wireless Powerbank Wallet', '4,000 mAh Wireless Powerbank Wallet. A smart way to carry your valuables, Leather cover wallet. 3 ID card pockets & 1 transparent ID pocket. Input : DC 5V/1A, Output : DC 5V/1.4A, Wireless Output : 5W. Product Size : 110 x 170 x 15 mm, Printing Options : Laser Markings', 'Supplier model: JU-WPB-4000
Catalogue page: 28', NULL, '0', 'assets/supplier/p028-1908.webp'),
('QF-JU-WPB-10000-W', 'qf-ju-wpb-10000-w', '10,000 mAh Wireless Powerbank with Suction Cup · JU-WPB-10000-W', 'technology', 'alqoud-catalogue', '10,000 mAh Wireless Powerbank with Suction Cup', '10,000 mAh Wireless Powerbank with Suction Cup. Semi matte finish with a suction cup for your mobile. Lithium Polymer Battery. Input : DC 5V/2A, USB Output : DC 5V/2.1A, Wireless Output : 5W. Product Size : 142 x 70 x 16 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-WPB-10000-W
Catalogue page: 28', NULL, '0', 'assets/supplier/p028-1920.webp'),
('QF-JU-PB-5000', 'qf-ju-pb-5000', '5,000 mAh Mini Size Powerbank · JU-PB-5000', 'technology', 'alqoud-catalogue', '5,000 mAh Mini Size Powerbank. Slim & Portable Design. 4 dot light battery indicator. Lithium Polymer Battery. Input : DC 5V/2.1A, Output : DC 5V/2.1A. Product Size : 63 x 90 x 13 mm, Printing Options : Screen Printing, UV Printing', '5,000 mAh Mini Size Powerbank. Slim & Portable Design. 4 dot light battery indicator. Lithium Polymer Battery. Input : DC 5V/2.1A, Output : DC 5V/2.1A. Product Size : 63 x 90 x 13 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-PB-5000
Catalogue page: 28', NULL, '0', 'assets/supplier/p028-1989.webp'),
('QF-WCM3-BLK', 'qf-wcm3-blk', 'Mousepad with Wireless Charger and bamboo organizer · WCM3-BLK', 'technology', 'alqoud-catalogue', 'Mousepad with Wireless Charger and bamboo organizer. Product Size : 255 x 255 x 15 mm, Printing Options : Screen Printing, DTF Printing', 'Mousepad with Wireless Charger and bamboo organizer. Product Size : 255 x 255 x 15 mm, Printing Options : Screen Printing, DTF Printing', 'Supplier model: WCM3-BLK
Catalogue page: 30', NULL, '0', 'assets/supplier/p030-2036.webp'),
('QF-WCM4-BLK', 'qf-wcm4-blk', 'RPET Wireless Charging Mousepad with handrest for support · WCM4-BLK', 'technology', 'alqoud-catalogue', 'RPET Wireless Charging Mousepad with handrest for support. Wireless output : 15W. Product Size : 350 x 235 x 15 mm, Printing Options : Screen Printing', 'RPET Wireless Charging Mousepad with handrest for support. Wireless output : 15W. Product Size : 350 x 235 x 15 mm, Printing Options : Screen Printing', 'Supplier model: WCM4-BLK
Catalogue page: 30', NULL, '0', 'assets/supplier/p030-2030.webp'),
('QF-MPD-260-CO', 'qf-mpd-260-co', 'Multi-function Foldable Mousepad in black PU and Cork materi- al · MPD-260-CO', 'technology', 'alqoud-catalogue', 'Multi-function Foldable Mousepad in black PU and Cork material. Pen and Mobile holder function. Product Size : 215 x 315 x 10 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Multi-function Foldable Mousepad in black PU and Cork material. Pen and Mobile holder function. Product Size : 215 x 315 x 10 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MPD-260-CO
Catalogue page: 30', NULL, '0', 'assets/supplier/p030-2018.webp'),
('QF-JU-WCM1-GY', 'qf-ju-wcm1-gy', 'Fabric Foldable Mousepad with Wireless Charging · JU-WCM1-GY', 'technology', 'alqoud-catalogue', 'Fabric Foldable Mousepad with Wireless Charging. Foldable Design: Mousepad Mode / Compact Mode/ Dock Mode. Product Size : 263 x 203 mm, Printing Options : Screen Printing, UV Printing', 'Fabric Foldable Mousepad with Wireless Charging. Foldable Design: Mousepad Mode / Compact Mode/ Dock Mode. Product Size : 263 x 203 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-WCM1-GY
Catalogue page: 31', NULL, '0', 'assets/supplier/p031-2095.webp'),
('QF-261', 'qf-261', 'Round Mousepad · 261', 'technology', 'alqoud-catalogue', 'Round Mousepad. Made from Cork material. Product Size : 230 mm(dia). Printing Options : Screen Printing', 'Round Mousepad. Made from Cork material. Product Size : 230 mm(dia). Printing Options : Screen Printing', 'Supplier model: 261
Catalogue page: 31', NULL, '0', 'assets/supplier/p031-2083.webp'),
('QF-JU-WCM1-CO', 'qf-ju-wcm1-co', 'Cork Foldable Mousepad with Wireless Charging · JU-WCM1-CO', 'technology', 'alqoud-catalogue', 'Cork Foldable Mousepad with Wireless Charging. Foldable Design: Mousepad Mode / Compact Mode/ Dock Mode. Product Size : 263 x 203 mm, Printing Options : Screen Printing, UV Printing', 'Cork Foldable Mousepad with Wireless Charging. Foldable Design: Mousepad Mode / Compact Mode/ Dock Mode. Product Size : 263 x 203 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-WCM1-CO
Catalogue page: 31', NULL, '0', 'assets/supplier/p031-2076.webp'),
('QF-266-A', 'qf-266-a', '5 mm Thickness · 266-A', 'technology', 'alqoud-catalogue', '5 mm Thickness', '5 mm Thickness', 'Supplier model: 266-A
Catalogue page: 32', NULL, '0', 'assets/supplier/p032-2141.webp'),
('QF-266-B', 'qf-266-b', '3 mm Thickness · 266-B', 'technology', 'alqoud-catalogue', '3 mm Thickness', '3 mm Thickness', 'Supplier model: 266-B
Catalogue page: 32', NULL, '0', 'assets/supplier/p032-2127.webp'),
('QF-266-D', 'qf-266-d', '1.5 mm Thickness 215 x 180 mm · 266-D', 'technology', 'alqoud-catalogue', '1.5 mm Thickness 215 x 180 mm', '1.5 mm Thickness 215 x 180 mm', 'Supplier model: 266-D
Catalogue page: 32', NULL, '0', 'assets/supplier/p032-2149.webp'),
('QF-266', 'qf-266', 'Rectangular Mouse pad · 266', 'technology', 'alqoud-catalogue', 'Rectangular Mouse pad. Product Size : 230 x 200 mm. Printing Options : Sublimation', 'Rectangular Mouse pad. Product Size : 230 x 200 mm. Printing Options : Sublimation', 'Supplier model: 266
Catalogue page: 32', NULL, '0', 'assets/supplier/p032-2127.webp'),
('QF-262', 'qf-262', 'Non-Slip White Fabric Mouse pad · 262', 'technology', 'alqoud-catalogue', 'Non-Slip White Fabric Mouse pad. Product Size : 197 x 180 mm. Printing Options : Sublimation', 'Non-Slip White Fabric Mouse pad. Product Size : 197 x 180 mm. Printing Options : Sublimation', 'Supplier model: 262
Catalogue page: 32', NULL, '0', 'assets/supplier/p032-2158.webp'),
('QF-WM3-BLK', 'qf-wm3-blk', 'Wireless Mouse with LED · WM3-BLK', 'technology', 'alqoud-catalogue', 'Wireless Mouse with LED. Matte textured body. Bluetooth with USB 2.4GHz & Type-c Receiver. 3 Adjustable DPI Sensitivitiy. Product Size : 57 x 113 x 20 mm, Printing Options : UV Printing, DTF Printing', 'Wireless Mouse with LED. Matte textured body. Bluetooth with USB 2.4GHz & Type-c Receiver. 3 Adjustable DPI Sensitivitiy. Product Size : 57 x 113 x 20 mm, Printing Options : UV Printing, DTF Printing', 'Supplier model: WM3-BLK
Catalogue page: 32', NULL, '0', 'assets/supplier/p032-2193.webp'),
('QF-MPS-08', 'qf-mps-08', 'Foldable Phone Stand with touch of bamboo · MPS-08', 'technology', 'alqoud-catalogue', 'Foldable Phone Stand with touch of bamboo. Non-slip base. Adjustable height up to 160mm. Product Size : 65 x 125 x 110 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Foldable Phone Stand with touch of bamboo. Non-slip base. Adjustable height up to 160mm. Product Size : 65 x 125 x 110 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: MPS-08
Catalogue page: 33', NULL, '0', 'assets/supplier/p033-2311.webp'),
('QF-MPS-07-BM', 'qf-mps-07-bm', 'Eco-friendly Phone holder stand made from Bamboo · MPS-07-BM', 'technology', 'alqoud-catalogue', 'Eco-friendly Phone holder stand made from Bamboo. It has hole slot design for the charging cable and detachable feature for easy storage. Product Size : 80 x 130 x 85 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Eco-friendly Phone holder stand made from Bamboo. It has hole slot design for the charging cable and detachable feature for easy storage. Product Size : 80 x 130 x 85 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: MPS-07-BM
Catalogue page: 33', NULL, '0', 'assets/supplier/p033-2328.webp'),
('QF-MPS-05', 'qf-mps-05', 'Promotional Mobile Phone Stand · MPS-05', 'technology', 'alqoud-catalogue', 'Promotional Mobile Phone Stand. Small & Portable Design, A foldable mobile holder for mobile device and with PVC non-slip stops. Product Size : 90 x 30 x 10 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Mobile Phone Stand. Small & Portable Design, A foldable mobile holder for mobile device and with PVC non-slip stops. Product Size : 90 x 30 x 10 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: MPS-05
Catalogue page: 34', NULL, '0', 'assets/supplier/p034-2339.webp'),
('QF-MPS-06', 'qf-mps-06', 'Promotional Mobile Phone Stand · MPS-06', 'technology', 'alqoud-catalogue', 'Promotional Mobile Phone Stand. White plastic mobile stand in a foldable design. Great holder for your full color printing. Product Size : 60 x 98 x 8 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Mobile Phone Stand. White plastic mobile stand in a foldable design. Great holder for your full color printing. Product Size : 60 x 98 x 8 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: MPS-06
Catalogue page: 34', NULL, '0', 'assets/supplier/p034-2388.webp'),
('QF-MPS-09-BM', 'qf-mps-09-bm', 'Bamboo Phone holder stand · MPS-09-BM', 'technology', 'alqoud-catalogue', 'Bamboo Phone holder stand. Two-sided stand. Product Size : 60 x 80 x 20 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Bamboo Phone holder stand. Two-sided stand. Product Size : 60 x 80 x 20 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Supplier model: MPS-09-BM
Catalogue page: 34', NULL, '0', 'assets/supplier/p034-2368.webp'),
('QF-KH-14-BM', 'qf-kh-14-bm', 'Bamboo Phone holder stand with Keyring · KH-14-BM', 'technology', 'alqoud-catalogue', 'Bamboo Phone holder stand with Keyring. Product Size : 25 x 60 x 15 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Bamboo Phone holder stand with Keyring. Product Size : 25 x 60 x 15 mm, Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Supplier model: KH-14-BM
Catalogue page: 34', NULL, '0', 'assets/supplier/p034-2376.webp'),
('QF-PR-02', 'qf-pr-02', 'Round Mobile Grip and Stand · PR-02', 'technology', 'alqoud-catalogue', 'Round Mobile Grip and Stand. Pop-up function for a grip & stand for your mobile devices. Product Size : 40 mm (dia). Printing Options : Screen Printing, UV Printing', 'Round Mobile Grip and Stand. Pop-up function for a grip & stand for your mobile devices. Product Size : 40 mm (dia). Printing Options : Screen Printing, UV Printing', 'Supplier model: PR-02
Catalogue page: 35', NULL, '0', 'assets/supplier/p035-2498.webp'),
('QF-PR-03', 'qf-pr-03', 'Phone ring with car air vent holder · PR-03', 'technology', 'alqoud-catalogue', 'Phone ring with car air vent holder. Use as a mobile phone ring and also as a mobile holder on your car’s air vent. Product Size : 30 x 30 mm. Printing Options : Laser Markings', 'Phone ring with car air vent holder. Use as a mobile phone ring and also as a mobile holder on your car’s air vent. Product Size : 30 x 30 mm. Printing Options : Laser Markings', 'Supplier model: PR-03
Catalogue page: 35', NULL, '0', 'assets/supplier/p035-2489.webp'),
('QF-PR', 'qf-pr', 'Metal Phone ring · PR', 'technology', 'alqoud-catalogue', 'Metal Phone ring. Practical in nature and simple, this mobile phone holder enhances your grip on your smart device as you use it. Product Size : 33 x 33 mm. Printing Options : Laser Markings', 'Metal Phone ring. Practical in nature and simple, this mobile phone holder enhances your grip on your smart device as you use it. Product Size : 33 x 33 mm. Printing Options : Laser Markings', 'Supplier model: PR
Catalogue page: 35', NULL, '0', 'assets/supplier/p035-2402.webp'),
('QF-MPP-01', 'qf-mpp-01', 'Silicone phone card holder · MPP-01', 'technology', 'alqoud-catalogue', 'Silicone Card holder sticks to the back of phones and phone cases providing a pocket for plastic cards. Supplied with a microfibre sticky screen cleaner . Product Size : 60 x 89 mm. Printing Options : Sublimation', 'Silicone Card holder sticks to the back of phones and phone cases providing a pocket for plastic cards. Supplied with a microfibre sticky screen cleaner . Product Size : 60 x 89 mm. Printing Options : Sublimation', 'Supplier model: MPP-01
Catalogue page: 35', NULL, '0', 'assets/supplier/p035-24510.webp'),
('QF-WC-BK', 'qf-wc-bk', 'Webcam protector with sliding cover and backside adhesive · WC-BK', 'technology', 'alqoud-catalogue', 'Webcam protector with sliding cover and backside adhesive. Suitable for smartphone, tablet and laptop. Product Size : 43 x 13 mm. Printing Options : UV Printing', 'Webcam protector with sliding cover and backside adhesive. Suitable for smartphone, tablet and laptop. Product Size : 43 x 13 mm. Printing Options : UV Printing', 'Supplier model: WC-BK
Catalogue page: 35', NULL, '0', 'assets/supplier/p035-2515.webp'),
('QF-CARC', 'qf-carc', 'USB Car Charger · CARC', 'technology', 'alqoud-catalogue', 'USB Car Charger. Ultra Lightweight & Portable design, LED corner light Full color printed with epoxy on center. Input : 12V - Output : 5V < 2100mA ( via USB ). Product Size : 30 x 25 x 70 mm, Printing Options : Digital Printing with Epoxy', 'USB Car Charger. Ultra Lightweight & Portable design, LED corner light Full color printed with epoxy on center. Input : 12V - Output : 5V < 2100mA ( via USB ). Product Size : 30 x 25 x 70 mm, Printing Options : Digital Printing with Epoxy', 'Supplier model: CARC
Catalogue page: 36', NULL, '0', 'assets/supplier/p036-2571.webp'),
('QF-WCC-BM3-WHT', 'qf-wcc-bm3-wht', 'Bamboo Car Phone Holder with Wireless Charger · WCC-BM3-WHT', 'technology', 'alqoud-catalogue', 'Bamboo Car Phone Holder with Wireless Charger', 'Bamboo Car Phone Holder with Wireless Charger. Car air vent mount and adjustable clamp. Compatible with any QI-standard enabled smartphone. Input : Type C 9V/2A Wireless Output : 15W. Product Size : 75 x 110 x 60 mm, Printing Options : Laser Engraving, DTF Printing', 'Supplier model: WCC-BM3-WHT
Catalogue page: 36', NULL, '0', 'assets/supplier/p036-2619.webp'),
('QF-CARC-S2', 'qf-carc-s2', 'Swivel USB Car Charger · CARC-S2', 'technology', 'alqoud-catalogue', 'Swivel USB Car Charger. Small & Portable design, with Key Ring attachment. Input : 12V - Output : 5V < 2.100mA ( via USB ). Product Size : 30 x 25 x 70 mm, Printing Options : Digital Printing with Epoxy, UV Printing', 'Swivel USB Car Charger. Small & Portable design, with Key Ring attachment. Input : 12V - Output : 5V < 2.100mA ( via USB ). Product Size : 30 x 25 x 70 mm, Printing Options : Digital Printing with Epoxy, UV Printing', 'Supplier model: CARC-S2
Catalogue page: 36', NULL, '0', 'assets/supplier/p036-2604.webp'),
('QF-JU-TA-001-W', 'qf-ju-ta-001-w', 'Promotional Travel Adaptor · JU-TA-001-W', 'technology', 'alqoud-catalogue', 'Promotional Travel Adaptor. High Quality & Portable. 4 types of Plug ( UK, AUS, USA, EURO ), Input : AC 6A Max. 100-240 Vac 56/60Hz. Output : USB 1A Max. 5V DC. Product Size : 62 x 55 x 46 mm, Printing Options : Screen Printing, UV Printing', 'Promotional Travel Adaptor. High Quality & Portable. 4 types of Plug ( UK, AUS, USA, EURO ), Input : AC 6A Max. 100-240 Vac 56/60Hz. Output : USB 1A Max. 5V DC. Product Size : 62 x 55 x 46 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-TA-001-W
Catalogue page: 37', NULL, '0', 'assets/supplier/p037-2695.webp'),
('QF-JU-TA-004', 'qf-ju-ta-004', 'Promotional Travel Adaptor · JU-TA-004', 'technology', 'alqoud-catalogue', 'Promotional Travel Adaptor. High Quality & Portable. 4 types of Plug ( UK, AUS, USA, EURO ), Input : AC 6A Max. 100-240 Vac 56/60Hz. Output : USB 1A Max. 5V DC. Product Size : 62 x 55 x 46 mm, Printing Options : Screen Printing, UV Printing', 'Promotional Travel Adaptor. High Quality & Portable. 4 types of Plug ( UK, AUS, USA, EURO ), Input : AC 6A Max. 100-240 Vac 56/60Hz. Output : USB 1A Max. 5V DC. Product Size : 62 x 55 x 46 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: JU-TA-004
Catalogue page: 37', NULL, '0', 'assets/supplier/p037-2666.webp'),
('QF-JU-OC-L', 'qf-ju-oc-l', 'Light Up Logo Multi-charging Cable · JU-OC-L', 'technology', 'alqoud-catalogue', 'Light Up Logo Multi-charging Cable. Small & Flexible Design. 3 in 1 charging USB cable featuring the Type C, Lightning and micro USB connectors. Input : USB ( 5V - Max to 2.1 A ). Length : 12 cm. Printing Options : Laser Engraving ( Light-up logo )', 'Light Up Logo Multi-charging Cable. Small & Flexible Design. 3 in 1 charging USB cable featuring the Type C, Lightning and micro USB connectors. Input : USB ( 5V - Max to 2.1 A ). Length : 12 cm. Printing Options : Laser Engraving ( Light-up logo )', 'Supplier model: JU-OC-L
Catalogue page: 37', NULL, '0', 'assets/supplier/p037-2681.webp'),
('QF-JU-OC-L2', 'qf-ju-oc-l2', 'Light Up Logo Multi-charging Cable ( Nylon braided ) · JU-OC-L2', 'technology', 'alqoud-catalogue', 'Light Up Logo Multi-charging Cable ( Nylon braided )', 'Light Up Logo Multi-charging Cable ( Nylon braided ). Small & Flexible Design. 3 in 1 charging USB cable featuring the Type C, Lightning & micro USB connectors. Input : USB ( 5V - Max to 2.1 A ). Product Size : 25 x 155 x 10 mm, Printing Options : Laser Engraving ( Light-up logo )', 'Supplier model: JU-OC-L2
Catalogue page: 37', NULL, '0', 'assets/supplier/p037-2681.webp'),
('QF-OC-BL3', 'qf-oc-bl3', 'Light Up Logo Bamboo Multi-charging Cable ( Nylon braided ) · OC-BL3', 'technology', 'alqoud-catalogue', 'Light Up Logo Bamboo Multi-charging Cable ( Nylon braided )', 'Light Up Logo Bamboo Multi-charging Cable ( Nylon braided ). Small & Flexible Design. 3 in 1 charging USB cable featuring the Type C, Lightning & micro USB connectors. Input : USB ( 5V - Max to 2.1 A ). Product Size : 28 x 170 x 10 mm, Printing Options : Laser Engraving. ( Light-up logo )', 'Supplier model: OC-BL3
Catalogue page: 38', NULL, '0', 'assets/supplier/p038-2714.webp'),
('QF-OC-BL4', 'qf-oc-bl4', 'Light Up Logo Bamboo Multi-charging Long Cable ( Nylon braided ) · OC-BL4', 'technology', 'alqoud-catalogue', 'Light Up Logo Bamboo Multi-charging Long Cable ( Nylon braided )', 'Light Up Logo Bamboo Multi-charging Long Cable ( Nylon braided ). 3 in 1 charging USB cable featuring the Type C, Lightning & micro USB connectors. Input : USB ( 5V - Max to 2.1 A ). Product Size : 35 mm dia. (bamboo) Cable Length : 100 cm, Printing Options : Laser Engraving. ( Light-up logo )', 'Supplier model: OC-BL4
Catalogue page: 38', NULL, '0', 'assets/supplier/p038-2723.webp'),
('QF-USB-69', 'qf-usb-69', 'Silver Metal Light-Up USB Flash Drive · USB-69', 'technology', 'alqoud-catalogue', 'Silver Metal Light-Up USB Flash Drive Product Size : 65 x 12 x 5 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Silver Metal Light-Up USB Flash Drive Product Size : 65 x 12 x 5 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Supplier model: USB-69
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-27480.webp'),
('QF-USB-72', 'qf-usb-72', 'Silver Metal Light-Up USB Flash Drive with Strap · USB-72', 'technology', 'alqoud-catalogue', 'Silver Metal Light-Up USB Flash Drive with Strap. Product Size : 52 x 20 x 8 mm ( Base ). Printing Options : Laser Engraving. (Light-up logo )', 'Silver Metal Light-Up USB Flash Drive with Strap. Product Size : 52 x 20 x 8 mm ( Base ). Printing Options : Laser Engraving. (Light-up logo )', 'Supplier model: USB-72
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-27600.webp'),
('QF-USB-71', 'qf-usb-71', 'Silver Metal Light-Up USB Flash Drive · USB-71', 'technology', 'alqoud-catalogue', 'Silver Metal Light-Up USB Flash Drive Product Size : 60 x 18 x 5 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Silver Metal Light-Up USB Flash Drive Product Size : 60 x 18 x 5 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Supplier model: USB-71
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-2754.webp'),
('QF-USB-73', 'qf-usb-73', 'Grey & Black Slide USB Flash Drive · USB-73', 'technology', 'alqoud-catalogue', 'Grey & Black Slide USB Flash Drive Product Size : 57 x 20 x 10 mm ( Base ). Printing Options : Screen Printing, UV Printing', 'Grey & Black Slide USB Flash Drive Product Size : 57 x 20 x 10 mm ( Base ). Printing Options : Screen Printing, UV Printing', 'Supplier model: USB-73
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-2770.webp'),
('QF-USB-68', 'qf-usb-68', 'Black Metal USB Flash Drive with Ring · USB-68', 'technology', 'alqoud-catalogue', 'Black Metal USB Flash Drive with Ring Product Size : 45 x 12 x 5 mm (Base), Printing Options : (SP)Screen Printing, (LM)Laser Markings', 'Black Metal USB Flash Drive with Ring Product Size : 45 x 12 x 5 mm (Base), Printing Options : (SP)Screen Printing, (LM)Laser Markings', 'Supplier model: USB-68
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-27760.webp'),
('QF-USB-70', 'qf-usb-70', 'Silver Metal Light-Up USB Flash Drive with Hook · USB-70', 'technology', 'alqoud-catalogue', 'Silver Metal Light-Up USB Flash Drive with Hook. Product Size : 70 x 12 x 5 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Silver Metal Light-Up USB Flash Drive with Hook. Product Size : 70 x 12 x 5 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Supplier model: USB-70
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-27820.webp'),
('QF-USB-76-BK', 'qf-usb-76-bk', 'Light-up Logo Leather USB · USB-76-BK', 'technology', 'alqoud-catalogue', 'Light-up Logo Leather USB Product Size : 75 x 25 x 8.5 mm Printing Options : Laser Engraving. (Light-up logo )', 'Light-up Logo Leather USB Product Size : 75 x 25 x 8.5 mm Printing Options : Laser Engraving. (Light-up logo )', 'Supplier model: USB-76-BK
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-2787.webp'),
('QF-USB-75', 'qf-usb-75', 'Light-up Logo Metal with Bamboo USB · USB-75', 'technology', 'alqoud-catalogue', 'Light-up Logo Metal with Bamboo USB Product Size : 65 x 15 x 4.5 mm, Printing Options : Laser Engraving. (Light-up logo )', 'Light-up Logo Metal with Bamboo USB Product Size : 65 x 15 x 4.5 mm, Printing Options : Laser Engraving. (Light-up logo )', 'Supplier model: USB-75
Catalogue page: 40', NULL, '0', 'assets/supplier/p040-2793.webp'),
('QF-USB-2', 'qf-usb-2', 'Round Rubberized USB Flash Drive · USB-2', 'technology', 'alqoud-catalogue', 'Round Rubberized USB Flash Drive. Product Size : 50 x 35 mm. Printing Options : Digital Print with Epoxy', 'Round Rubberized USB Flash Drive. Product Size : 50 x 35 mm. Printing Options : Digital Print with Epoxy', 'Supplier model: USB-2
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-28420.webp'),
('QF-USB-66', 'qf-usb-66', 'Metal with Crystal USB Flash Drive · USB-66', 'technology', 'alqoud-catalogue', 'Metal with Crystal USB Flash Drive Product Size : 68 x 23 mm Printing Options : Laser Engraving on crystal area', 'Metal with Crystal USB Flash Drive Product Size : 68 x 23 mm Printing Options : Laser Engraving on crystal area', 'Supplier model: USB-66
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-2820.webp');
INSERT INTO incoming_products VALUES
('QF-USB-65', 'qf-usb-65', 'Metal Hook USB Flash Drive · USB-65', 'technology', 'alqoud-catalogue', 'Metal Hook USB Flash Drive Product Size : 48 x 15 x 4 mm, Printing Options : Laser Markings', 'Metal Hook USB Flash Drive Product Size : 48 x 15 x 4 mm, Printing Options : Laser Markings', 'Supplier model: USB-65
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-28140.webp'),
('QF-USB-3', 'qf-usb-3', 'Oval Rubberized USB Flash Drive · USB-3', 'technology', 'alqoud-catalogue', 'Oval Rubberized USB Flash Drive. Product Size : 50 x 25 mm. Printing Options : Digital Print with Epoxy', 'Oval Rubberized USB Flash Drive. Product Size : 50 x 25 mm. Printing Options : Digital Print with Epoxy', 'Supplier model: USB-3
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-2845.webp'),
('QF-USB-22', 'qf-usb-22', 'Square Rubberized USB Flash Drive · USB-22', 'technology', 'alqoud-catalogue', 'Square Rubberized USB Flash Drive. Product Size : 50 x 25 mm. Printing Options : Digital Print with Epoxy', 'Square Rubberized USB Flash Drive. Product Size : 50 x 25 mm. Printing Options : Digital Print with Epoxy', 'Supplier model: USB-22
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-285901.webp'),
('QF-USB-23', 'qf-usb-23', 'Thin White USB Flash Drive with Chrome Base · USB-23', 'technology', 'alqoud-catalogue', 'Thin White USB Flash Drive with Chrome Base. Product Size : 57 x 20 x 10 mm ( Base ). Printing Options : Screen Printing, UV Printing', 'Thin White USB Flash Drive with Chrome Base. Product Size : 57 x 20 x 10 mm ( Base ). Printing Options : Screen Printing, UV Printing', 'Supplier model: USB-23
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-28250.webp'),
('QF-USB-54', 'qf-usb-54', 'Metal Clip USB Flash Drive · USB-54', 'technology', 'alqoud-catalogue', 'Metal Clip USB Flash Drive Product Size : 38 x 18 mm. Printing Options : Laser Markings, UV Printing, Screen Printing', 'Metal Clip USB Flash Drive Product Size : 38 x 18 mm. Printing Options : Laser Markings, UV Printing, Screen Printing', 'Supplier model: USB-54
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-28360.webp'),
('QF-USB-29', 'qf-usb-29', 'USB Metal Flash Drive with Jewellery on both sides · USB-29', 'technology', 'alqoud-catalogue', 'USB Metal Flash Drive with Jewellery on both sides. Product Size : 60 x 22 mm. Printing Options : Laser Markings, Screen Printing, Digital Printing with Epoxy', 'USB Metal Flash Drive with Jewellery on both sides. Product Size : 60 x 22 mm. Printing Options : Laser Markings, Screen Printing, Digital Printing with Epoxy', 'Supplier model: USB-29
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-28510.webp'),
('QF-USB-67', 'qf-usb-67', 'Square Light Up USB Flash Drive · USB-67', 'technology', 'alqoud-catalogue', 'Square Light Up USB Flash Drive Product Size : 52 x 30 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Square Light Up USB Flash Drive Product Size : 52 x 30 mm. Printing Options : Laser Engraving. ( Light-up logo )', 'Supplier model: USB-67
Catalogue page: 41', NULL, '0', 'assets/supplier/p041-28680.webp'),
('QF-USB-LN-003-W-H', 'qf-usb-ln-003-w-h', 'USB Flash Drive Lanyard is ideal for recipients who wear corporate ID or Tag and USB Flash Drive · USB-LN-003-W-H', 'technology', 'alqoud-catalogue', 'USB Flash Drive Lanyard is ideal for recipients who wear corporate ID or Tag and USB Flash Drive. Printing Options : Heat Transfer, Screen Printing', 'USB Flash Drive Lanyard is ideal for recipients who wear corporate ID or Tag and USB Flash Drive. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: USB-LN-003-W-H
Catalogue page: 42', NULL, '0', 'assets/supplier/p042-2877.webp'),
('QF-USB-62', 'qf-usb-62', 'Metal USB Flash Drive with keyring · USB-62', 'technology', 'alqoud-catalogue', 'Metal USB Flash Drive with keyring. Product Size : 45 x 12 x 10 mm. Printing Options : Laser Markings', 'Metal USB Flash Drive with keyring. Product Size : 45 x 12 x 10 mm. Printing Options : Laser Markings', 'Supplier model: USB-62
Catalogue page: 42', NULL, '0', 'assets/supplier/p042-2892.webp'),
('QF-USB-18', 'qf-usb-18', 'Leather with Chrome Finish USB Flash Drive · USB-18', 'technology', 'alqoud-catalogue', 'Leather with Chrome Finish USB Flash Drive Product Size : 67 x 23 x 10 mm. Printing Options : UV Printing, Screen Printing', 'Leather with Chrome Finish USB Flash Drive Product Size : 67 x 23 x 10 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-18
Catalogue page: 42', NULL, '0', 'assets/supplier/p042-288601.webp'),
('QF-USB-64', 'qf-usb-64', 'Element Metal USB Flash Drive · USB-64', 'technology', 'alqoud-catalogue', 'Element Metal USB Flash Drive. Product Size : Black USB - 43 x 12 x 5 mm, GunMetal USB - 35 x 12 x 5 mm. Printing Options : Laser Markings', 'Element Metal USB Flash Drive. Product Size : Black USB - 43 x 12 x 5 mm, GunMetal USB - 35 x 12 x 5 mm. Printing Options : Laser Markings', 'Supplier model: USB-64
Catalogue page: 42', NULL, '0', 'assets/supplier/p042-2904.webp'),
('QF-USB-26', 'qf-usb-26', 'USB Flash Drive with Leather Strap · USB-26', 'technology', 'alqoud-catalogue', 'USB Flash Drive with Leather Strap. Product Size : 83 x 12 x 4 mm. Printing Options : Laser Markings', 'USB Flash Drive with Leather Strap. Product Size : 83 x 12 x 4 mm. Printing Options : Laser Markings', 'Supplier model: USB-26
Catalogue page: 42', NULL, '0', 'assets/supplier/p042-2923.webp'),
('QF-USB-35-WS', 'qf-usb-35-ws', 'Wheat Straw USB Flash Drive · USB-35-WS', 'technology', 'alqoud-catalogue', 'Wheat Straw USB Flash Drive. Product Size : 60 x 17 mm. Printing Options : UV Printing, Screen Printing', 'Wheat Straw USB Flash Drive. Product Size : 60 x 17 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-35-WS
Catalogue page: 43', NULL, '0', 'assets/supplier/p043-29810.webp'),
('QF-USB-38', 'qf-usb-38', 'Bamboo USB Flash Drive · USB-38', 'technology', 'alqoud-catalogue', 'Bamboo USB Flash Drive. Product Size : 65 x 18 mm. Printing Options : Laser Engraving, Screen Printing', 'Bamboo USB Flash Drive. Product Size : 65 x 18 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: USB-38
Catalogue page: 43', NULL, '0', 'assets/supplier/p043-2969.webp'),
('QF-USB-13', 'qf-usb-13', 'Wooden USB Flash Drive · USB-13', 'technology', 'alqoud-catalogue', 'Wooden USB Flash Drive. Product Size : 60 x 30 mm. Printing Options : Laser Engraving, Screen Printing', 'Wooden USB Flash Drive. Product Size : 60 x 30 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: USB-13
Catalogue page: 43', NULL, '0', 'assets/supplier/p043-2957.webp'),
('QF-USB-25', 'qf-usb-25', 'Leather Keychain USB Flash Drive · USB-25', 'technology', 'alqoud-catalogue', 'Leather Keychain USB Flash Drive. Product Size : 80 x 20 mm. Printing Options : Laser Markings, Screen Printing', 'Leather Keychain USB Flash Drive. Product Size : 80 x 20 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-25
Catalogue page: 43', NULL, '0', 'assets/supplier/p043-2945.webp'),
('QF-USB-24', 'qf-usb-24', 'Leather Keychain USB Flash Drive · USB-24', 'technology', 'alqoud-catalogue', 'Leather Keychain USB Flash Drive. Product Size : 110 x 28 mm. Printing Options : Laser Markings, Screen Printing', 'Leather Keychain USB Flash Drive. Product Size : 110 x 28 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-24
Catalogue page: 43', NULL, '0', 'assets/supplier/p043-2934.webp'),
('QF-USB-09', 'qf-usb-09', 'Metal USB Flash Drive · USB-09', 'technology', 'alqoud-catalogue', 'Metal USB Flash Drive . Product Size : 38 x 12 x 7 mm. Printing Options : Laser Markings, Screen Printing', 'Metal USB Flash Drive . Product Size : 38 x 12 x 7 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-09
Catalogue page: 44', NULL, '0', 'assets/supplier/p044-30070.webp'),
('QF-USB-14', 'qf-usb-14', 'Basic Two-tone Plastic USB Flash Drive · USB-14', 'technology', 'alqoud-catalogue', 'Basic Two-tone Plastic USB Flash Drive . Product Size : 60 x 20 mm. Printing Options : UV Printing, Screen Printing', 'Basic Two-tone Plastic USB Flash Drive . Product Size : 60 x 20 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-14
Catalogue page: 44', NULL, '0', 'assets/supplier/p044-3050.webp'),
('QF-USB-007', 'qf-usb-007', 'Key shaped Metal USB Flash Drive · USB-007', 'technology', 'alqoud-catalogue', 'Key shaped Metal USB Flash Drive . Product Size : 57 x 25 mm. Printing Options : Laser Markings, UV Printing, Screen Printing', 'Key shaped Metal USB Flash Drive . Product Size : 57 x 25 mm. Printing Options : Laser Markings, UV Printing, Screen Printing', 'Supplier model: USB-007
Catalogue page: 44', NULL, '0', 'assets/supplier/p044-3024.webp'),
('QF-USB-28', 'qf-usb-28', 'Mini Swivel Metal USB Flash Drive · USB-28', 'technology', 'alqoud-catalogue', 'Mini Swivel Metal USB Flash Drive . Product Size : 35 x 14 mm. Printing Options : Laser Markings, Screen Printing', 'Mini Swivel Metal USB Flash Drive . Product Size : 35 x 14 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-28
Catalogue page: 44', NULL, '0', 'assets/supplier/p044-30580.webp'),
('QF-USB-47', 'qf-usb-47', 'Stylish Leather & Metal USB Flash Drive · USB-47', 'technology', 'alqoud-catalogue', 'Stylish Leather & Metal USB Flash Drive . Product Size : 59 x 28 x 18 mm. Printing Options : Laser Markings, Screen Printing', 'Stylish Leather & Metal USB Flash Drive . Product Size : 59 x 28 x 18 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-47
Catalogue page: 44', NULL, '0', 'assets/supplier/p044-30670.webp'),
('QF-USB-20', 'qf-usb-20', 'Plastic Slide USB Flash Drive with Leather Strap · USB-20', 'technology', 'alqoud-catalogue', 'Plastic Slide USB Flash Drive with Leather Strap. Product Size : 67 x 23 x 10 mm. Printing Options : UV Printing, Screen Printing', 'Plastic Slide USB Flash Drive with Leather Strap. Product Size : 67 x 23 x 10 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-20
Catalogue page: 44', NULL, '0', 'assets/supplier/p044-2995.webp'),
('QF-USB-58', 'qf-usb-58', 'Crystal Keychain USB Flash Drive · USB-58', 'technology', 'alqoud-catalogue', 'Crystal Keychain USB Flash Drive. Product Size : 60 x 20 x 10 mm. Printing Options : Laser Engraving', 'Crystal Keychain USB Flash Drive. Product Size : 60 x 20 x 10 mm. Printing Options : Laser Engraving', 'Supplier model: USB-58
Catalogue page: 45', NULL, '0', 'assets/supplier/p045-3108.webp'),
('QF-USB-59', 'qf-usb-59', 'Round Crystal USB Flash Drive · USB-59', 'technology', 'alqoud-catalogue', 'Round Crystal USB Flash Drive. Product Size : 60 x 30 mm. Printing Options : Laser Engraving, Screen Printing', 'Round Crystal USB Flash Drive. Product Size : 60 x 30 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: USB-59
Catalogue page: 45', NULL, '0', 'assets/supplier/p045-3119.webp'),
('QF-USB-17', 'qf-usb-17', 'Silicone Keychain USB Flash Drive · USB-17', 'technology', 'alqoud-catalogue', 'Silicone Keychain USB Flash Drive . Product Size : 58 x 29 x 4 mm. Printing Options : Laser Markings, Screen Printing', 'Silicone Keychain USB Flash Drive . Product Size : 58 x 29 x 4 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-17
Catalogue page: 45', NULL, '0', 'assets/supplier/p045-3119.webp'),
('QF-USB-44', 'qf-usb-44', 'Silicone Wristband USB Flash Drive · USB-44', 'technology', 'alqoud-catalogue', 'Silicone Wristband USB Flash Drive . Product Size : 210 x 20 mm. Printing Options : Screen Printing', 'Silicone Wristband USB Flash Drive . Product Size : 210 x 20 mm. Printing Options : Screen Printing', 'Supplier model: USB-44
Catalogue page: 45', NULL, '0', 'assets/supplier/p045-3137.webp'),
('QF-USB-34', 'qf-usb-34', 'Twister USB Flash Drive · USB-34', 'technology', 'alqoud-catalogue', 'Twister USB Flash Drive . Product Size : 30 x 30 mm. Printing Options : Digital Printing with Epoxy', 'Twister USB Flash Drive . Product Size : 30 x 30 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: USB-34
Catalogue page: 45', NULL, '0', 'assets/supplier/p045-3137.webp'),
('QF-USB-11', 'qf-usb-11', 'PVC USB Flash Card · USB-11', 'technology', 'alqoud-catalogue', 'PVC USB Flash Card. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'PVC USB Flash Card. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-11
Catalogue page: 46', NULL, '0', 'assets/supplier/p046-3196.webp'),
('QF-USB-11-TR', 'qf-usb-11-tr', 'Transparent PVC USB Flash Card · USB-11-TR', 'technology', 'alqoud-catalogue', 'Transparent PVC USB Flash Card. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'Transparent PVC USB Flash Card. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-11-TR
Catalogue page: 46', NULL, '0', 'assets/supplier/p046-3202.webp'),
('QF-USB-11-M', 'qf-usb-11-m', 'Aluminum USB Flash Card · USB-11-M', 'technology', 'alqoud-catalogue', 'Aluminum USB Flash Card. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'Aluminum USB Flash Card. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-11-M
Catalogue page: 46', NULL, '0', 'assets/supplier/p046-3220.webp'),
('QF-USB-36', 'qf-usb-36', 'PVC Rectangular Mini USB Flash Card · USB-36', 'technology', 'alqoud-catalogue', 'PVC Rectangular Mini USB Flash Card. Product Size : 60 x 30 mm Printing Options : UV Printing, Screen Printing', 'PVC Rectangular Mini USB Flash Card. Product Size : 60 x 30 mm Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-36
Catalogue page: 46', NULL, '0', 'assets/supplier/p046-3225.webp'),
('QF-USB-57', 'qf-usb-57', 'PVC Square Mini USB Flash Card · USB-57', 'technology', 'alqoud-catalogue', 'PVC Square Mini USB Flash Card. Product Size : 40 x 40 mm Printing Options : UV Printing, Screen Printing', 'PVC Square Mini USB Flash Card. Product Size : 40 x 40 mm Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-57
Catalogue page: 46', NULL, '0', 'assets/supplier/p046-3248.webp'),
('QF-USB-56', 'qf-usb-56', 'PVC Round Mini USB Flash Card · USB-56', 'technology', 'alqoud-catalogue', 'PVC Round Mini USB Flash Card. Product Size : 40 x 40 mm Printing Options : UV Printing, Screen Printing', 'PVC Round Mini USB Flash Card. Product Size : 40 x 40 mm Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-56
Catalogue page: 46', NULL, '0', 'assets/supplier/p046-32360.webp'),
('QF-USB-35-SS', 'qf-usb-35-ss', 'Shiny Silver Swivel USB Flash Drive · USB-35-SS', 'technology', 'alqoud-catalogue', 'Shiny Silver Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Shiny Silver Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-35-SS
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-361201.webp'),
('QF-USB-35-SG', 'qf-usb-35-sg', 'Shiny Gold Swivel USB Flash Drive · USB-35-SG', 'technology', 'alqoud-catalogue', 'Shiny Gold Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Shiny Gold Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-35-SG
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-366401.webp'),
('QF-USB-35-BL-M', 'qf-usb-35-bl-m', 'Blue Swivel USB Flash Drive · USB-35-BL-M', 'technology', 'alqoud-catalogue', 'Blue Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Blue Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-35-BL-M
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-34320.webp'),
('QF-USB-35-BK-M', 'qf-usb-35-bk-m', 'Matte Black Swivel USB Flash Drive · USB-35-BK-M', 'technology', 'alqoud-catalogue', 'Matte Black Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Matte Black Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-35-BK-M
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-33280.webp'),
('QF-USB-35-W', 'qf-usb-35-w', 'White Glossy Swivel USB Flash Drive · USB-35-W', 'technology', 'alqoud-catalogue', 'White Glossy Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'White Glossy Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-35-W
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-387401.webp'),
('QF-USB-35-S', 'qf-usb-35-s', 'Silver Swivel USB Flash Drive · USB-35-S', 'technology', 'alqoud-catalogue', 'Silver Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : Laser Markings, Screen Printing', 'Silver Swivel USB Flash Drive . Product Size : 58 x 20 x 11 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-35-S
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-354201.webp'),
('QF-USB-35-S-1L', 'qf-usb-35-s-1l', 'Silver Swivel USB Flash Drive with Debossed area for branding · USB-35-S-1L', 'technology', 'alqoud-catalogue', 'Silver Swivel USB Flash Drive with Debossed area for branding . Product Size : 58 x 20 x 11 mm. Printing Options : Digital Printing with Epoxy. - 1 Sided Printing', 'Silver Swivel USB Flash Drive with Debossed area for branding . Product Size : 58 x 20 x 11 mm. Printing Options : Digital Printing with Epoxy. - 1 Sided Printing', 'Supplier model: USB-35-S-1L
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-397601.webp'),
('QF-USB-35-S-2L', 'qf-usb-35-s-2l', 'Silver Swivel USB Flash Drive with Debossed area for branding · USB-35-S-2L', 'technology', 'alqoud-catalogue', 'Silver Swivel USB Flash Drive with Debossed area for branding . Product Size : 58 x 20 x 11 mm. Printing Options : Digital Printing with Epoxy. - 2 Sided Printing', 'Silver Swivel USB Flash Drive with Debossed area for branding . Product Size : 58 x 20 x 11 mm. Printing Options : Digital Printing with Epoxy. - 2 Sided Printing', 'Supplier model: USB-35-S-2L
Catalogue page: 47', NULL, '0', 'assets/supplier/p047-345201.webp'),
('QF-USB-15', 'qf-usb-15', 'Phone USB - OTG Combo · USB-15', 'technology', 'alqoud-catalogue', 'Phone USB - OTG Combo . USB & Type C port. Product Size : 72 x 17 x 10 mm. Printing Options : Laser Markings, Screen Printing', 'Phone USB - OTG Combo . USB & Type C port. Product Size : 72 x 17 x 10 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-15
Catalogue page: 48', NULL, '0', 'assets/supplier/p048-4043.webp'),
('QF-USB-42', 'qf-usb-42', 'Phone USB - OTG Combo · USB-42', 'technology', 'alqoud-catalogue', 'Phone USB - OTG Combo . USB & Micro port. Product Size : 70 x 18 mm. Printing Options : Laser Markings, Screen Printing', 'Phone USB - OTG Combo . USB & Micro port. Product Size : 70 x 18 mm. Printing Options : Laser Markings, Screen Printing', 'Supplier model: USB-42
Catalogue page: 48', NULL, '0', 'assets/supplier/p048-401001.webp'),
('QF-USB-74-BM', 'qf-usb-74-bm', 'OTG Bamboo Swivel Flash Drive · USB-74-BM', 'technology', 'alqoud-catalogue', 'OTG Bamboo Swivel Flash Drive . Product Size : 75 x 20 x 11 mm. Printing Options : UV Printing, Laser Markings, Screen Printing', 'OTG Bamboo Swivel Flash Drive . Product Size : 75 x 20 x 11 mm. Printing Options : UV Printing, Laser Markings, Screen Printing', 'Supplier model: USB-74-BM
Catalogue page: 48', NULL, '0', 'assets/supplier/p048-4049.webp'),
('QF-USB-12', 'qf-usb-12', 'OTG Flash Card · USB-12', 'technology', 'alqoud-catalogue', 'OTG Flash Card. Transfer files, photos, music, videos and more from your computer to your smartphone easily. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'OTG Flash Card. Transfer files, photos, music, videos and more from your computer to your smartphone easily. Product Size : 84 x 54 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: USB-12
Catalogue page: 48', NULL, '0', 'assets/supplier/p048-4029.webp'),
('QF-USB-61', 'qf-usb-61', '4 in 1 · USB-61', 'technology', 'alqoud-catalogue', '4 in 1 : Multifunction USB Pen. Multifunction Pen which includes a USB Flash Drive, Phone holder, Screen Cleaner. Equipped with a Schneider German Refill. Printing Options : UV Printing, Screen Printing, Laser Markings', '4 in 1 : Multifunction USB Pen. Multifunction Pen which includes a USB Flash Drive, Phone holder, Screen Cleaner. Equipped with a Schneider German Refill. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Supplier model: USB-61
Catalogue page: 49', NULL, '0', 'assets/supplier/p049-41010.webp'),
('QF-USB-32-W', 'qf-usb-32-w', 'USB Pen · USB-32-W', 'technology', 'alqoud-catalogue', 'USB Pen. Metal pen glossy coloured barrel with a great chrome combination on the clip & tip. Printing Options : UV Printing, Screen Printing, Laser Markings', 'USB Pen. Metal pen glossy coloured barrel with a great chrome combination on the clip & tip. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Supplier model: USB-32-W
Catalogue page: 49', NULL, '0', 'assets/supplier/p049-4107.webp'),
('QF-MAX-MD1-MM1', 'qf-max-md1-mm1', 'Italian pen · Mood Metal · MAX-MD1-MM1', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Mood Metal. Retractable with return spring, metal push-button, barrel and tip, clip made of non-toxic, highly resistant ABS plastic, “Parker type” refill, Blue Ink. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Mood Metal. Retractable with return spring, metal push-button, barrel and tip, clip made of non-toxic, highly resistant ABS plastic, “Parker type” refill, Blue Ink. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Supplier model: MAX-MD1-MM1
Catalogue page: 52', NULL, '0', 'assets/supplier/p052-4193.webp'),
('QF-MAX-MD1-MM4', 'qf-max-md1-mm4', 'Italian pen · Mood Metal · MAX-MD1-MM4', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Mood Metal. Retractable with return spring, metal push-button, barrel and tip, clip made of non-toxic, highly resistant ABS plastic, “Parker type” refill, Blue Ink. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Mood Metal. Retractable with return spring, metal push-button, barrel and tip, clip made of non-toxic, highly resistant ABS plastic, “Parker type” refill, Blue Ink. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Supplier model: MAX-MD1-MM4
Catalogue page: 52', NULL, '0', 'assets/supplier/p052-4183.webp'),
('QF-MAX-MD1-MM2', 'qf-max-md1-mm2', 'Italian pen · Mood Metal · MAX-MD1-MM2', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Mood Metal. Retractable with return spring, metal push-button, barrel and tip, clip made of non-toxic, highly resistant ABS plastic, “Parker type” refill, Blue Ink. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Mood Metal. Retractable with return spring, metal push-button, barrel and tip, clip made of non-toxic, highly resistant ABS plastic, “Parker type” refill, Blue Ink. Printing Options : UV Printing, Screen Printing, Laser Markings', 'Supplier model: MAX-MD1-MM2
Catalogue page: 52', NULL, '0', 'assets/supplier/p052-4186.webp'),
('QF-MAX-MD1-CM2', 'qf-max-md1-cm2', 'Italian pen · Mood · MAX-MD1-CM2', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Mood. Retractable with return spring, metal push-button and tip, Clip & barrel made of non-toxic, highly resistant ABS plastic, equipped with Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Mood. Retractable with return spring, metal push-button and tip, Clip & barrel made of non-toxic, highly resistant ABS plastic, equipped with Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-MD1-CM2
Catalogue page: 53', NULL, '0', 'assets/supplier/p053-4252.webp'),
('QF-MAX-MD1-CM3', 'qf-max-md1-cm3', 'Italian pen · Mood · MAX-MD1-CM3', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Mood. Retractable with return spring, metal push-button and tip, Clip & barrel made of non-toxic, highly resistant ABS plastic, equipped with Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Mood. Retractable with return spring, metal push-button and tip, Clip & barrel made of non-toxic, highly resistant ABS plastic, equipped with Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-MD1-CM3
Catalogue page: 53', NULL, '0', 'assets/supplier/p053-4244.webp'),
('QF-MAX-D1-BCR', 'qf-max-d1-bcr', 'Italian pen · Dot · MAX-D1-BCR', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Dot. Retractable with return spring, made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome ABS push-button, Jumbo refill, Blue ink ( Black optional ) Printing Options : UV Printing, Screen Printing', 'Dot. Retractable with return spring, made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome ABS push-button, Jumbo refill, Blue ink ( Black optional ) Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-D1-BCR
Catalogue page: 53', NULL, '0', 'assets/supplier/p053-4249.webp'),
('QF-MAX-TA2-C-AB-RE', 'qf-max-ta2-c-ab-re', 'Italian pen · Recycled & Antibacterial · MAX-TA2-C-AB-RE', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Recycled & Antibacterial. Twist-action, recycled plastic derived from post-consumer products with certified antimicrobial additive, Glossy finish, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Recycled & Antibacterial. Twist-action, recycled plastic derived from post-consumer products with certified antimicrobial additive, Glossy finish, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-TA2-C-AB-RE
Catalogue page: 54', NULL, '0', 'assets/supplier/p054-4325.webp'),
('QF-MAX-F2P-C-AB-01', 'qf-max-f2p-c-ab-01', 'Italian pen · Flow Pure Antibacterial · MAX-F2P-C-AB-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Flow Pure Antibacterial. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Flow Pure Antibacterial. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-F2P-C-AB-01
Catalogue page: 55', NULL, '0', 'assets/supplier/p055-4369.webp'),
('QF-MAX-Z1-C-AB-01', 'qf-max-z1-c-ab-01', 'Italian pen · Zink Antibacterial · MAX-Z1-C-AB-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Zink Antibacterial. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Zink Antibacterial. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-Z1-C-AB-01
Catalogue page: 55', NULL, '0', 'assets/supplier/p055-4384.webp'),
('QF-MAX-B500-C-AB-01', 'qf-max-b500-c-ab-01', 'Italian pen · Bay Antibacterial · MAX-B500-C-AB-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bay Antibacterial. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Bay Antibacterial. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-B500-C-AB-01
Catalogue page: 55', NULL, '0', 'assets/supplier/p055-4374.webp'),
('QF-MAX-D1-MATT-CB-AB-01', 'qf-max-d1-matt-cb-ab-01', 'Italian pen · Dot Antibacterial · MAX-D1-MATT-CB-AB-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Dot Antibacterial. Retractable with return spring, made of non-toxic, highly resistant ABS plastic, push-button, Jumbo refill, Blue ink. Printing Options : UV Printing, Screen Printing', 'Dot Antibacterial. Retractable with return spring, made of non-toxic, highly resistant ABS plastic, push-button, Jumbo refill, Blue ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-D1-MATT-CB-AB-01
Catalogue page: 55', NULL, '0', 'assets/supplier/p055-4399.webp'),
('QF-MAX-IC8-MATT-RE', 'qf-max-ic8-matt-re', 'Italian pen · Icon Pure - Recycled · MAX-IC8-MATT-RE', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Icon Pure - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Icon Pure - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-IC8-MATT-RE
Catalogue page: 56', NULL, '0', 'assets/supplier/p056-4448.webp'),
('QF-MAX-F2P-MATT-CB-RE', 'qf-max-f2p-matt-cb-re', 'Italian pen · Flow Pure - Recycled · MAX-F2P-MATT-CB-RE', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Flow Pure - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Flow Pure - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-F2P-MATT-CB-RE
Catalogue page: 56', NULL, '0', 'assets/supplier/p056-4475.webp'),
('QF-MAX-D1-MATT-RE', 'qf-max-d1-matt-re', 'Italian pen · Dot - Recycled · MAX-D1-MATT-RE', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Dot - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Dot - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-D1-MATT-RE
Catalogue page: 57', NULL, '0', 'assets/supplier/p057-4536.webp'),
('QF-MAX-B500-MATT-RE', 'qf-max-b500-matt-re', 'Italian pen · Bay - Recycled · MAX-B500-MATT-RE', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bay - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Bay - Recycled. Twist-action, Made of non-toxic, highly resistant ABS plastic, Recycled plastic matte textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-B500-MATT-RE
Catalogue page: 57', NULL, '0', 'assets/supplier/p057-4545.webp'),
('QF-MAX-F2P-MATT', 'qf-max-f2p-matt', 'Italian pen · Flow Pure · MAX-F2P-MATT', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Flow Pure. Twist-action, Made of non-toxic, highly resistant ABS plastic, Matte textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Flow Pure. Twist-action, Made of non-toxic, highly resistant ABS plastic, Matte textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-F2P-MATT
Catalogue page: 58', NULL, '0', 'assets/supplier/p058-4791.webp'),
('QF-MAX-F2P-MATT-CB', 'qf-max-f2p-matt-cb', 'Italian pen · Flow Pure · MAX-F2P-MATT-CB', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Flow Pure. Twist-action, Made of non-toxic, highly resistant ABS plastic, Matte textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Flow Pure. Twist-action, Made of non-toxic, highly resistant ABS plastic, Matte textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-F2P-MATT-CB
Catalogue page: 58', NULL, '0', 'assets/supplier/p058-4663.webp'),
('QF-MAX-Z1-C', 'qf-max-z1-c', 'Italian pen · Zink · MAX-Z1-C', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Zink. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Zink. Twist-action, Made of non-toxic, highly resistant ABS plastic, Glossy textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-Z1-C
Catalogue page: 59', NULL, '0', 'assets/supplier/p059-5049.webp'),
('QF-MAX-BM', 'qf-max-bm', 'Italian pen · Bay · MAX-BM', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bay. Twist-action, Made of non-toxic, highly resistant ABS plastic, Matte textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Bay. Twist-action, Made of non-toxic, highly resistant ABS plastic, Matte textured barrel, Jumbo refill, Blue Ink(Black optional). Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-BM
Catalogue page: 59', NULL, '0', 'assets/supplier/p059-5052.webp'),
('QF-MAX-D1-GOM-W', 'qf-max-d1-gom-w', 'Italian pen · Dot · MAX-D1-GOM-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Dot. Retractable with return spring, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome ABS push-button, Jumbo refill, Blue Ink (Black optional). Printing Options : UV Printing, Screen Printing', 'Dot. Retractable with return spring, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome ABS push-button, Jumbo refill, Blue Ink (Black optional). Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-D1-GOM-W
Catalogue page: 60', NULL, '0', 'assets/supplier/p060-5208.webp'),
('QF-MAX-ET-B', 'qf-max-et-b', 'Italian pen · Ethic · MAX-ET-B', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-ET-B
Catalogue page: 60', NULL, '0', 'assets/supplier/p060-5219.webp'),
('QF-MAX-ET-BC', 'qf-max-et-bc', 'Italian pen · Ethic · MAX-ET-BC', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink (Black optional). Printing Options : UV Printing, Screen Printing', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink (Black optional). Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-ET-BC
Catalogue page: 61', NULL, '0', 'assets/supplier/p061-5237.webp'),
('QF-MAX-ET-CCR', 'qf-max-et-ccr', 'Italian pen · Ethic · MAX-ET-CCR', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-ET-CCR
Catalogue page: 61', NULL, '0', 'assets/supplier/p061-5267.webp'),
('QF-MAX-ET-FLAG', 'qf-max-et-flag', 'Italian pen · Ethic · MAX-ET-FLAG', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Ethic. Twist-action, Made of non-toxic, highly resistant ABS plastic, galvanic process used to chrome tip & clip. Glossy textured barrel, Jumbo refill, Blue Ink. Printing Options : UV Printing, Screen Printing', 'Supplier model: MAX-ET-FLAG
Catalogue page: 62', NULL, '0', 'assets/supplier/p062-5305.webp'),
('QF-065-W', 'qf-065-w', 'Promotional Gel Ink Pen · 065-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Gel Ink Pen. Pen Type : Gel Point, Ink Color : Black Product Size : 147 x 12 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Gel Ink Pen. Pen Type : Gel Point, Ink Color : Black Product Size : 147 x 12 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: 065-W
Catalogue page: 63', NULL, '0', 'assets/supplier/p063-5373.webp'),
('QF-063', 'qf-063', 'Promotional Plastic Pen · 063', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Plastic Pen. Pen Type : Roller Pen, Ink Color : Blue Product Size : 140 x 13 mm Printing Options : Screen Printing, UV Printing', 'Promotional Plastic Pen. Pen Type : Roller Pen, Ink Color : Blue Product Size : 140 x 13 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: 063
Catalogue page: 64', NULL, '0', 'assets/supplier/p064-5421.webp'),
('QF-062', 'qf-062', 'Promotional Plastic Pen · 062', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Plastic Pen. Pen Type : Roller Pen, Ink Color : Blue Product Size : 140 x 13 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Plastic Pen. Pen Type : Roller Pen, Ink Color : Blue Product Size : 140 x 13 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: 062
Catalogue page: 64', NULL, '0', 'assets/supplier/p064-5496.webp'),
('QF-060', 'qf-060', 'Promotional Plastic Pen · 060', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Plastic Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 11 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Plastic Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 11 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: 060
Catalogue page: 65', NULL, '0', 'assets/supplier/p065-5522.webp'),
('QF-061', 'qf-061', 'Promotional Plastic Pen · 061', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Plastic Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 146 x 12 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Plastic Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 146 x 12 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: 061
Catalogue page: 65', NULL, '0', 'assets/supplier/p065-5546.webp'),
('QF-097', 'qf-097', 'Promotional Plastic Pen · 097', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Plastic Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 147 x 11 mm. Printing Options : Screen Printing, UV Printing', 'Promotional Plastic Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 147 x 11 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: 097
Catalogue page: 65', NULL, '0', 'assets/supplier/p065-5599.webp'),
('QF-PN15-R', 'qf-pn15-r', 'Exclusive Pen · PN15-R', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Exclusive Pen. Glossy Black Barrel Design with Gold Plated Clip & Tip. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Exclusive Pen. Glossy Black Barrel Design with Gold Plated Clip & Tip. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Supplier model: PN15-R
Catalogue page: 66', NULL, '0', 'assets/supplier/p066-5620.webp'),
('QF-PN12', 'qf-pn12', 'Pen · PN12', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Pen. Carbon Fiber Design Grip, Glossy Black Barrel with Chrome Clip & Tip. Pen Type : Roller & Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Pen. Carbon Fiber Design Grip, Glossy Black Barrel with Chrome Clip & Tip. Pen Type : Roller & Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Supplier model: PN12
Catalogue page: 66', NULL, '0', 'assets/supplier/p066-5623.webp');
INSERT INTO incoming_products VALUES
('QF-PN50-BK', 'qf-pn50-bk', 'Metal Pen · PN50-BK', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Chrome Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen. Chrome Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN50-BK
Catalogue page: 67', NULL, '0', 'assets/supplier/p067-5670.webp'),
('QF-PN50-W', 'qf-pn50-w', 'Metal Pen · PN50-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Chrome Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen. Chrome Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN50-W
Catalogue page: 67', NULL, '0', 'assets/supplier/p067-5670.webp'),
('QF-PN52', 'qf-pn52', 'Dorniel Metal Pen with UAE Traditions Design · PN52', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Dorniel Metal Pen with UAE Traditions Design. Glossy Black Body with Engraving on Grip, Chrome Clip & Tip. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Dorniel Metal Pen with UAE Traditions Design. Glossy Black Body with Engraving on Grip, Chrome Clip & Tip. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Supplier model: PN52
Catalogue page: 67', NULL, '0', 'assets/supplier/p067-5682.webp'),
('QF-PN51-BK', 'qf-pn51-bk', 'Metal Pen · PN51-BK', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Gold Plated Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen. Gold Plated Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN51-BK
Catalogue page: 67', NULL, '0', 'assets/supplier/p067-5676.webp'),
('QF-PN51-W', 'qf-pn51-w', 'Metal Pen · PN51-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Gold Plated Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen. Gold Plated Luxury Design Pen with Dorniel Logo Engraved on Middle. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN51-W
Catalogue page: 67', NULL, '0', 'assets/supplier/p067-5676.webp'),
('QF-PN22-BK', 'qf-pn22-bk', 'Metal Pen · PN22-BK', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Supplier model: PN22-BK
Catalogue page: 68', NULL, '0', 'assets/supplier/p068-5710.webp'),
('QF-PN22-W', 'qf-pn22-w', 'Metal Pen · PN22-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Ball Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings', 'Supplier model: PN22-W
Catalogue page: 68', NULL, '0', 'assets/supplier/p068-5710.webp'),
('QF-PN23-BK', 'qf-pn23-bk', 'Metal Pen · PN23-BK', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Roller Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Roller Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN23-BK
Catalogue page: 68', NULL, '0', 'assets/supplier/p068-5704.webp'),
('QF-PN23-W', 'qf-pn23-w', 'Metal Pen · PN23-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Roller Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen. Chrome Luxury Design Pen - SWAROVSKI Element attached on Top. Pen Type : Roller Point, Ink Color : Black. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN23-W
Catalogue page: 68', NULL, '0', 'assets/supplier/p068-5704.webp'),
('QF-PN33', 'qf-pn33', 'Black Luxury Giftset · PN33', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Black Luxury Giftset. Includes a Black Roller Pen with an amazing design on clip and equipped with Scheinder German Refill, combining a Elegant metal keychain. Printing Options : Screen Printing, Laser Markings (for Pen)', 'Black Luxury Giftset. Includes a Black Roller Pen with an amazing design on clip and equipped with Scheinder German Refill, combining a Elegant metal keychain. Printing Options : Screen Printing, Laser Markings (for Pen)', 'Supplier model: PN33
Catalogue page: 68', NULL, '0', 'assets/supplier/p068-5693.webp'),
('QF-PN47', 'qf-pn47', 'Metal Pen with Stylus and Textured Grip · PN47', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen with Stylus and Textured Grip. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 15mm. Printing Options : Laser Engraving', 'Metal Pen with Stylus and Textured Grip. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 15mm. Printing Options : Laser Engraving', 'Supplier model: PN47
Catalogue page: 69', NULL, '0', 'assets/supplier/p069-5794.webp'),
('QF-PN42', 'qf-pn42', 'Rubberized Metal Pen with Stylus · PN42', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Rubberized Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 12mm Printing Options : Laser Engraving, Laser Markings', 'Rubberized Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 12mm Printing Options : Laser Engraving, Laser Markings', 'Supplier model: PN42
Catalogue page: 70', NULL, '0', 'assets/supplier/p070-5876.webp'),
('QF-PN43', 'qf-pn43', 'Rubberized Metal Pen with Stylus · PN43', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Rubberized Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 12mm. Printing Options : Laser Engraving, Laser Markings', 'Rubberized Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 12mm. Printing Options : Laser Engraving, Laser Markings', 'Supplier model: PN43
Catalogue page: 70', NULL, '0', 'assets/supplier/p070-5912.webp'),
('QF-PN44', 'qf-pn44', 'White Metal Pen with Stylus · PN44', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'White Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 12mm. Printing Options : Laser Engraving, Laser Markings', 'White Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 12mm. Printing Options : Laser Engraving, Laser Markings', 'Supplier model: PN44
Catalogue page: 70', NULL, '0', 'assets/supplier/p070-5942.webp'),
('QF-PN45', 'qf-pn45', 'Aluminum Pen with Stylus · PN45', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Aluminum Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 137 x 10 mm. Printing Options : Screen Printing, Laser Markings', 'Aluminum Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 137 x 10 mm. Printing Options : Screen Printing, Laser Markings', 'Supplier model: PN45
Catalogue page: 71', NULL, '0', 'assets/supplier/p071-6020.webp'),
('QF-PN40', 'qf-pn40', 'Stylish Metal Pen · PN40', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Stylish Metal Pen. Pen Type : Roller Pen, Ink Color : Blue. Product Size : 140 x 13 mm. Printing Options : UV Printing, Laser Markings, Screen Printing', 'Stylish Metal Pen. Pen Type : Roller Pen, Ink Color : Blue. Product Size : 140 x 13 mm. Printing Options : UV Printing, Laser Markings, Screen Printing', 'Supplier model: PN40
Catalogue page: 71', NULL, '0', 'assets/supplier/p071-6038.webp'),
('QF-PN20', 'qf-pn20', 'Slim Metal Pen with Stylus · PN20', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Slim Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 135 x 8 mm. Printing Options : UV Printing, Laser Markings, Screen Printing', 'Slim Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 135 x 8 mm. Printing Options : UV Printing, Laser Markings, Screen Printing', 'Supplier model: PN20
Catalogue page: 71', NULL, '0', 'assets/supplier/p071-6046.webp'),
('QF-PN27', 'qf-pn27', 'Rubberized Metal Pen with Stylus · PN27', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Rubberized Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue Product Size : 143 x 17 mm. Printing Options : Laser Markings', 'Rubberized Metal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue Product Size : 143 x 17 mm. Printing Options : Laser Markings', 'Supplier model: PN27
Catalogue page: 72', NULL, '0', 'assets/supplier/p072-6178.webp'),
('QF-PN35', 'qf-pn35', 'Metal Pen with Stylus & Phone Holder · PN35', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen with Stylus & Phone Holder. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 17 mm. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Metal Pen with Stylus & Phone Holder. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 17 mm. Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: PN35
Catalogue page: 72', NULL, '0', 'assets/supplier/p072-6125.webp'),
('QF-072', 'qf-072', 'Metal Pen with Rubber Grip Round Logo Area · 072', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen with Rubber Grip Round Logo Area. Pen Type : Ball Point, Ink Color : Blue. Product Size : 135 x 15 mm. Printing Options : Digital Print with Epoxy', 'Metal Pen with Rubber Grip Round Logo Area. Pen Type : Ball Point, Ink Color : Blue. Product Size : 135 x 15 mm. Printing Options : Digital Print with Epoxy', 'Supplier model: 072
Catalogue page: 72', NULL, '0', 'assets/supplier/p072-6074.webp'),
('QF-PN24-W', 'qf-pn24-w', 'Crystal Pen · PN24-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Crystal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 15 mm, Printing Options : Screen Printing, UV Printing, Laser Markings, Digital Printing with Epoxy', 'Crystal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 15 mm, Printing Options : Screen Printing, UV Printing, Laser Markings, Digital Printing with Epoxy', 'Supplier model: PN24-W
Catalogue page: 73', NULL, '0', 'assets/supplier/p073-6224.webp'),
('QF-PN19', 'qf-pn19', 'Crystal Pen with Stylus · PN19', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Crystal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 11 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Crystal Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue. Product Size : 145 x 11 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Supplier model: PN19
Catalogue page: 73', NULL, '0', 'assets/supplier/p073-6234.webp'),
('QF-PN08-B', 'qf-pn08-b', 'High Quality Metal Pen · PN08-B', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 137 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 137 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Supplier model: PN08-B
Catalogue page: 73', NULL, '0', 'assets/supplier/p073-6212.webp'),
('QF-PN09', 'qf-pn09', 'Metal Pen with Chinese Design Grip · PN09', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen with Chinese Design Grip. Pen Type : Roller Pen, Ink Color : Blue. Product Size : 135 x 15 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Metal Pen with Chinese Design Grip. Pen Type : Roller Pen, Ink Color : Blue. Product Size : 135 x 15 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Supplier model: PN09
Catalogue page: 73', NULL, '0', 'assets/supplier/p073-6218.webp'),
('QF-PN37', 'qf-pn37', 'Rubberized Black Metal Pen · PN37', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Rubberized Black Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 12 mm, Printing Options : Laser Engraving, Laser Markings', 'Rubberized Black Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 12 mm, Printing Options : Laser Engraving, Laser Markings', 'Supplier model: PN37
Catalogue page: 74', NULL, '0', 'assets/supplier/p074-6311.webp'),
('QF-PN30', 'qf-pn30', 'Full Chrome Metal Pen · PN30', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Full Chrome Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 137 x 11 mm, Printing Options : Laser Markings', 'Full Chrome Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 137 x 11 mm, Printing Options : Laser Markings', 'Supplier model: PN30
Catalogue page: 74', NULL, '0', 'assets/supplier/p074-6323.webp'),
('QF-PN26', 'qf-pn26', 'Metal Pen with Stylus & LED Light · PN26', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Metal Pen with Stylus & LED Light. Pen Type : Ball Point, Ink Color : Blue. Product Size : 130 x 15 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Metal Pen with Stylus & LED Light. Pen Type : Ball Point, Ink Color : Blue. Product Size : 130 x 15 mm, Printing Options : Screen Printing, UV Printing, Laser Markings', 'Supplier model: PN26
Catalogue page: 74', NULL, '0', 'assets/supplier/p074-6317.webp'),
('QF-073', 'qf-073', 'High Quality Metal Pen · 073', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 138 x 12 mm. Printing Options : Laser Markings, Screen Printing, UV Printing', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 138 x 12 mm. Printing Options : Laser Markings, Screen Printing, UV Printing', 'Supplier model: 073
Catalogue page: 75', NULL, '0', 'assets/supplier/p075-6399.webp'),
('QF-PN03', 'qf-pn03', 'High Quality Metal Pen · PN03', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 15 mm. Printing Options : Laser Markings, Screen Printing, UV Printing', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 15 mm. Printing Options : Laser Markings, Screen Printing, UV Printing', 'Supplier model: PN03
Catalogue page: 75', NULL, '0', 'assets/supplier/p075-6404.webp'),
('QF-PN04', 'qf-pn04', 'High Quality Metal Pen · PN04', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 15 mm. Printing Options : Laser Markings, Screen Printing, UV Printing', 'High Quality Metal Pen. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 15 mm. Printing Options : Laser Markings, Screen Printing, UV Printing', 'Supplier model: PN04
Catalogue page: 75', NULL, '0', 'assets/supplier/p075-6393.webp'),
('QF-PN70-CO', 'qf-pn70-co', 'Twist Action Metal Pen in Chrome and Cork Barrel packed in Cork Box Pen Type · PN70-CO', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Twist Action Metal Pen in Chrome and Cork Barrel packed in Cork Box Pen Type : Ball Point, Ink Color : Black. Product Size : 140 x 16 mm Printing Options : Screen Printing, UV Printing, Laser Markings', 'Twist Action Metal Pen in Chrome and Cork Barrel packed in Cork Box Pen Type : Ball Point, Ink Color : Black. Product Size : 140 x 16 mm Printing Options : Screen Printing, UV Printing, Laser Markings', 'Supplier model: PN70-CO
Catalogue page: 76', NULL, '0', 'assets/supplier/p076-6420.webp'),
('QF-071', 'qf-071', 'Wheat Straw and Cork Pen Pen Type · 071', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Wheat Straw and Cork Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 140 x 12 mm Printing Options : Screen Printing, UV Printing', 'Wheat Straw and Cork Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 140 x 12 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: 071
Catalogue page: 76', NULL, '0', 'assets/supplier/p076-6483.webp'),
('QF-081', 'qf-081', 'Cork Pen with Stylus Pen Type · 081', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Cork Pen with Stylus Pen Type : Ball Point, Ink Color : Blue Product Size : 120 x 12 mm Printing Options : Screen Printing, UV Printing', 'Cork Pen with Stylus Pen Type : Ball Point, Ink Color : Blue Product Size : 120 x 12 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: 081
Catalogue page: 76', NULL, '0', 'assets/supplier/p076-6488.webp'),
('QF-PN58-RSS', 'qf-pn58-rss', 'Recycled Stainless Steel Pen · PN58-RSS', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Recycled Stainless Steel Pen. Pen Type : Ball Point, Ink Color : Black Packing Size : 180 x 40 x 20 mm Printing Options : Laser Markings', 'Recycled Stainless Steel Pen. Pen Type : Ball Point, Ink Color : Black Packing Size : 180 x 40 x 20 mm Printing Options : Laser Markings', 'Supplier model: PN58-RSS
Catalogue page: 77', NULL, '0', 'assets/supplier/p077-6555.webp'),
('QF-PN59-GRY', 'qf-pn59-gry', 'RPET Fabric Metal Pen · PN59-GRY', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'RPET Fabric Metal Pen. Pen Type : Ball Point, Ink Color : Blue Packing Size : 130 x 14 mm. Printing Options : Laser Markings', 'RPET Fabric Metal Pen. Pen Type : Ball Point, Ink Color : Blue Packing Size : 130 x 14 mm. Printing Options : Laser Markings', 'Supplier model: PN59-GRY
Catalogue page: 77', NULL, '0', 'assets/supplier/p077-6611.webp'),
('QF-PN-S10', 'qf-pn-s10', 'Recycled Aluminum Pen & Pencil Set · PN-S10', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Recycled Aluminum Pen & Pencil Set. Packed in Kraft paper box. Pen Type : Ball Point, Ink Color : Blue. Packing Size : 170 x 50 x 22 mm Printing Options : Laser Markings, UV Printing', 'Recycled Aluminum Pen & Pencil Set. Packed in Kraft paper box. Pen Type : Ball Point, Ink Color : Blue. Packing Size : 170 x 50 x 22 mm Printing Options : Laser Markings, UV Printing', 'Supplier model: PN-S10
Catalogue page: 77', NULL, '0', 'assets/supplier/p077-6533.webp'),
('QF-082', 'qf-082', 'Bamboo Pen with Silver/Gold Parts · 082', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo Pen with Silver/Gold Parts. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Bamboo Pen with Silver/Gold Parts. Pen Type : Ball Point, Ink Color : Blue. Product Size : 140 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: 082
Catalogue page: 78', NULL, '0', 'assets/supplier/p078-6714.webp'),
('QF-PN46', 'qf-pn46', 'Pen with Rubberized Barrel & Bamboo grip · PN46', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Pen with Rubberized Barrel & Bamboo grip. Pen Type : Ball Point, Ink Color : Blue Product Size : 142 x 10 mm. Printing Options : Screen Printing, Laser Engraving', 'Pen with Rubberized Barrel & Bamboo grip. Pen Type : Ball Point, Ink Color : Blue Product Size : 142 x 10 mm. Printing Options : Screen Printing, Laser Engraving', 'Supplier model: PN46
Catalogue page: 78', NULL, '0', 'assets/supplier/p078-6700.webp'),
('QF-068', 'qf-068', 'Bamboo and Wheat Straw Pen Pen Type · 068', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo and Wheat Straw Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 144 x 13 mm Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Bamboo and Wheat Straw Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 144 x 13 mm Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: 068
Catalogue page: 78', NULL, '0', 'assets/supplier/p078-6694.webp'),
('QF-PN61-BM', 'qf-pn61-bm', 'Bamboo pen with bamboo tube box · PN61-BM', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo pen with bamboo tube box. Pen type : Ball point, Ink color : Blue. Product Size : Case Size : 160 x 25 mm, Pen Size : 137 x 13 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving, Laser Markings', 'Bamboo pen with bamboo tube box. Pen type : Ball point, Ink color : Blue. Product Size : Case Size : 160 x 25 mm, Pen Size : 137 x 13 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving, Laser Markings', 'Supplier model: PN61-BM
Catalogue page: 79', NULL, '0', 'assets/supplier/p079-6760.webp'),
('QF-EFP-B2-BLK', 'qf-efp-b2-blk', 'Bamboo Pen with black tip & · EFP-B2-BLK', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo Pen with black tip &', 'Bamboo Pen with black tip &', 'Supplier model: EFP-B2-BLK
Catalogue page: 79', NULL, '0', 'assets/supplier/p079-6724.webp'),
('QF-069-S', 'qf-069-s', 'Bamboo Pen with Silver Clip and Tip · 069-S', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo Pen with Silver Clip and Tip. Pen Type : Ball Point,', 'Bamboo Pen with Silver Clip and Tip. Pen Type : Ball Point,', 'Supplier model: 069-S
Catalogue page: 79', NULL, '0', 'assets/supplier/p079-6797.webp'),
('QF-PN60-BM', 'qf-pn60-bm', 'Bamboo pen · PN60-BM', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo pen · PN60-BM', 'Bamboo pen · PN60-BM', 'Supplier model: PN60-BM
Catalogue page: 79', NULL, '0', 'assets/supplier/p079-6724.webp'),
('QF-EFP-100', 'qf-efp-100', 'Bamboo Pen with Stylus · EFP-100', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue Product Size : 140 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Bamboo Pen with Stylus. Pen Type : Ball Point, Ink Color : Blue Product Size : 140 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: EFP-100
Catalogue page: 79', NULL, '0', 'assets/supplier/p079-6727.webp'),
('QF-070', 'qf-070', 'Wheat Straw Pen with Stylus Pen Type · 070', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Wheat Straw Pen with Stylus Pen Type : Ball Point, Ink Color : Blue. Product Size : 134 x 13 mm Printing Options : Screen Printing, UV Printing', 'Wheat Straw Pen with Stylus Pen Type : Ball Point, Ink Color : Blue. Product Size : 134 x 13 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: 070
Catalogue page: 80', NULL, '0', 'assets/supplier/p080-6845.webp'),
('QF-074', 'qf-074', 'Wheat Straw Pen Pen Type · 074', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Wheat Straw Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 140 x 12 mm Printing Options : Screen Printing, UV Printing', 'Wheat Straw Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 140 x 12 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: 074
Catalogue page: 80', NULL, '0', 'assets/supplier/p080-6851.webp'),
('QF-078', 'qf-078', 'Coffee Pen Pen Type · 078', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Coffee Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 144 x 12 mm Printing Options : Screen Printing, UV Printing', 'Coffee Pen Pen Type : Ball Point, Ink Color : Blue Product Size : 144 x 12 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: 078
Catalogue page: 80', NULL, '0', 'assets/supplier/p080-6857.webp'),
('QF-EFP-101', 'qf-efp-101', 'Bamboo Inkless Pen with Eraser · EFP-101', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo Inkless Pen with Eraser', 'Bamboo Inkless Pen with Eraser. Pen made from Bamboo & carbon Fiber tip presented in a trifold raw material carton packaging with sand paper attached for sharpening the tip of the pen. Product Size : 140 x 12 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: EFP-101
Catalogue page: 81', NULL, '0', 'assets/supplier/p081-6939.webp'),
('QF-GFK-04', 'qf-gfk-04', 'Natural Color Pencil with Eraser, Simple and sleek · GFK-04', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Natural Color Pencil with Eraser, Simple and sleek. This eco-friendly pencil is crafted from original and eco-friendly wooden material. Product Size : 170 x 10 mm Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Natural Color Pencil with Eraser, Simple and sleek. This eco-friendly pencil is crafted from original and eco-friendly wooden material. Product Size : 170 x 10 mm Printing Options : Screen Printing, Laser Engraving, UV Printing', 'Supplier model: GFK-04
Catalogue page: 81', NULL, '0', 'assets/supplier/p081-6927.webp'),
('QF-GFK-05', 'qf-gfk-05', 'Wooden Case with Ruler, Sharpener and Coloured Pencils · GFK-05', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Wooden Case with Ruler, Sharpener and Coloured Pencils. Packing Size : 208 x 40 x 30 mm. Printing Options : Screen Printing, UV Printing', 'Wooden Case with Ruler, Sharpener and Coloured Pencils. Packing Size : 208 x 40 x 30 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: GFK-05
Catalogue page: 81', NULL, '0', 'assets/supplier/p081-6924.webp'),
('QF-SPS-03', 'qf-sps-03', 'Plant-A-Pencil · SPS-03', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Plant-A-Pencil. Pencil is made from 100% Recycled Papers 5 Seed Pencils - Tomato, Coriander, Chili, Mustard, Fenugreek. Product Size : Pencil Length : 17.8 cm Printing Options : Screen Printing, UV Printing', 'Plant-A-Pencil. Pencil is made from 100% Recycled Papers 5 Seed Pencils - Tomato, Coriander, Chili, Mustard, Fenugreek. Product Size : Pencil Length : 17.8 cm Printing Options : Screen Printing, UV Printing', 'Supplier model: SPS-03
Catalogue page: 82', NULL, '0', 'assets/supplier/p082-69570.webp'),
('QF-SPS-02', 'qf-sps-02', 'Plant-A-Pencil Kit · SPS-02', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Plant-A-Pencil Kit', 'Plant-A-Pencil Kit. Pencil is made from 100% Recycled Papers. Includes a 1 Coir Pot and 1 Packet of Soil. 5 Seed Pencils - Tomato, Coriander, Chili, Mustard, Fenugreek. Packing Size : 13.5 x 20 x 7 cm, Pencil Length : 17.8 cm. Printing Options : Digital Printing Sticker', 'Supplier model: SPS-02
Catalogue page: 83', NULL, '0', 'assets/supplier/p083-70100.webp'),
('QF-SPS-04', 'qf-sps-04', 'Plant-A-Pen · SPS-04', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Plant-A-Pen', 'Plant-A-Pen. Pen is made from Recycled Papers. 0.7 mm Blue Refill Non-Drying Ink. Includes a Tomato Seed and a Recycled Packing. Packing Size : 13.5 x 20 x 7 cm, Pencil Length : 17.8 cm. Printing Options : Screen Printing, UV Printing, Digital Printing', 'Supplier model: SPS-04
Catalogue page: 83', NULL, '0', 'assets/supplier/p083-704701.webp'),
('QF-SPS-01', 'qf-sps-01', 'Scented Pencil · SPS-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Scented Pencil. Pencil is made from Recycled Papers. Packing Size : 4 x 19 cm - 1 Pack contains 5 pencil Printing Options : Screen Printing, UV Printing, Digital Printing Sticker', 'Scented Pencil. Pencil is made from Recycled Papers. Packing Size : 4 x 19 cm - 1 Pack contains 5 pencil Printing Options : Screen Printing, UV Printing, Digital Printing Sticker', 'Supplier model: SPS-01
Catalogue page: 83', NULL, '0', 'assets/supplier/p083-70410.webp'),
('QF-GFK-02', 'qf-gfk-02', 'Promotional Crayons in Cardboard Box · GFK-02', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Crayons in Cardboard Box. A pencil stick of coloured chalk or wax, used for drawing. Set of 12 different colours. Printing Options : Screen Printing, UV Printing', 'Promotional Crayons in Cardboard Box. A pencil stick of coloured chalk or wax, used for drawing. Set of 12 different colours. Printing Options : Screen Printing, UV Printing', 'Supplier model: GFK-02
Catalogue page: 84', NULL, '0', 'assets/supplier/p084-7109.webp'),
('QF-GFK-03', 'qf-gfk-03', 'Promotional Pencils in Cardboard Box · GFK-03', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Promotional Pencils in Cardboard Box. An art medium constructed of a narrow, pigmented core encased in a wooden case. Set of 12 different colours. Printing Options : Screen Printing, UV Printing', 'Promotional Pencils in Cardboard Box. An art medium constructed of a narrow, pigmented core encased in a wooden case. Set of 12 different colours. Printing Options : Screen Printing, UV Printing', 'Supplier model: GFK-03
Catalogue page: 84', NULL, '0', 'assets/supplier/p084-7109.webp'),
('QF-MBD-SF-BLK-A5', 'qf-mbd-sf-blk-a5', 'A5 Size Sadu Design Notebook with black PU lower part · MBD-SF-BLK-A5', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size Sadu Design Notebook with black PU lower part. Notebook has a pen holder, page mark ribbon, calendar and pocket. 95 pages cream ruled paper. Product Size : 142 x 210 x 150 mm. Printing Options : Screen Printing, UV Printing, Debossing', 'A5 Size Sadu Design Notebook with black PU lower part. Notebook has a pen holder, page mark ribbon, calendar and pocket. 95 pages cream ruled paper. Product Size : 142 x 210 x 150 mm. Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MBD-SF-BLK-A5
Catalogue page: 86', NULL, '0', 'assets/supplier/p086-7161.webp'),
('QF-MBD-02', 'qf-mbd-02', 'PU notebook with front pocket, magnetic flap and page mark ribbon · MBD-02', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'PU notebook with front pocket, magnetic flap and page mark ribbon. 80g cream paper, 80 lined sheets round corner. Product Size : 150 x 210 x 22 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'PU notebook with front pocket, magnetic flap and page mark ribbon. 80g cream paper, 80 lined sheets round corner. Product Size : 150 x 210 x 22 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MBD-02
Catalogue page: 87', NULL, '0', 'assets/supplier/p087-7255.webp'),
('QF-MBD-04', 'qf-mbd-04', 'PU notebook with magnetic flap and page mark ribbon · MBD-04', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'PU notebook with magnetic flap and page mark ribbon. 80g cream paper, 80 lined sheets round corner. Product Size : 150 x 210 x 22 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'PU notebook with magnetic flap and page mark ribbon. 80g cream paper, 80 lined sheets round corner. Product Size : 150 x 210 x 22 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MBD-04
Catalogue page: 87', NULL, '0', 'assets/supplier/p087-7279.webp'),
('QF-MBD-01', 'qf-mbd-01', 'PU hardcover notebook with magnetic flap, pen holder and page mark ribbon · MBD-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'PU hardcover notebook with magnetic flap, pen holder and page mark ribbon. 80g cream paper, 80 lined sheets round corner. Product Size : 150 x 210 x 22 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'PU hardcover notebook with magnetic flap, pen holder and page mark ribbon. 80g cream paper, 80 lined sheets round corner. Product Size : 150 x 210 x 22 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MBD-01
Catalogue page: 87', NULL, '0', 'assets/supplier/p087-7299.webp'),
('QF-MBBM-BLK-A5', 'qf-mbbm-blk-a5', 'A5 Size Bamboo Notebook, 3mm natural bamboo front cover and black PU cover on back · MBBM-BLK-A5', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size Bamboo Notebook, 3mm natural bamboo front cover and black PU cover on back', 'A5 Size Bamboo Notebook, 3mm natural bamboo front cover and black PU cover on back. 80 sheets - 70g kraft ruled paper with pen loop and ribbon page marker. Product Size : 140 x 210 x 17 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: MBBM-BLK-A5
Catalogue page: 89', NULL, '0', 'assets/supplier/p089-7459.webp'),
('QF-MB-D-BM', 'qf-mb-d-bm', 'Fabric-cover notebook with bamboo · MB-D-BM', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Fabric Cover Notebook with a touch of Bamboo material, Cover has a function of folding the front part to be used as a mobile stand', 'Fabric Cover Notebook with a touch of Bamboo material, Cover has a function of folding the front part to be used as a mobile stand. Has a Elastic band and a pen holder. Product Size : 140 x 210 x 17 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: MB-D-BM
Catalogue page: 89', NULL, '0', 'assets/supplier/p089-7419.webp'),
('QF-MBRPET', 'qf-mbrpet', 'A5 Size RPET fabric hard cover notebook with round bamboo trims and magnetic closure · MBRPET', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size RPET fabric hard cover notebook with round bamboo trims and magnetic closure. 80 sheets - 70gsm cream ruled paper. Product Size : 160 x 210 x 18 mm, Printing Options : Screen Printing, Laser Engraving', 'A5 Size RPET fabric hard cover notebook with round bamboo trims and magnetic closure. 80 sheets - 70gsm cream ruled paper. Product Size : 160 x 210 x 18 mm, Printing Options : Screen Printing, Laser Engraving', 'Supplier model: MBRPET
Catalogue page: 89', NULL, '0', 'assets/supplier/p089-7437.webp'),
('QF-RNP-15', 'qf-rnp-15', 'A5 Size Hard Cover Milk Paper and Cork Split Notebook · RNP-15', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size Hard Cover Milk Paper and Cork Split Notebook. Made from Recycled Milk Carton and Cork material. 80 sheet cream color grid lined 80gsm milk paper. Product Size : 145 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing', 'A5 Size Hard Cover Milk Paper and Cork Split Notebook. Made from Recycled Milk Carton and Cork material. 80 sheet cream color grid lined 80gsm milk paper. Product Size : 145 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-15
Catalogue page: 91', NULL, '0', 'assets/supplier/p091-7555.webp'),
('QF-RNP-14', 'qf-rnp-14', 'A5 Size Milk Paper Sewn Bound Notebook · RNP-14', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size Milk Paper Sewn Bound Notebook. Made from Recycled milk carton material. 30 sheets- 80g inner pages. Product Size : 13.5 x 20.5 mm, Printing Options : Screen Printing, UV Printing', 'A5 Size Milk Paper Sewn Bound Notebook. Made from Recycled milk carton material. 30 sheets- 80g inner pages. Product Size : 13.5 x 20.5 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-14
Catalogue page: 91', NULL, '0', 'assets/supplier/p091-7604.webp'),
('QF-RNP-13', 'qf-rnp-13', 'A5 Size Milk Paper Spiral Notebook · RNP-13', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size Milk Paper Spiral Notebook. Made from Recycled milk carton material. 120g hard cardboard cover - 70 sheets - 80g inner pages. Product Size : 140 x 20.7 mm, Printing Options : Screen Printing', 'A5 Size Milk Paper Spiral Notebook. Made from Recycled milk carton material. 120g hard cardboard cover - 70 sheets - 80g inner pages. Product Size : 140 x 20.7 mm, Printing Options : Screen Printing', 'Supplier model: RNP-13
Catalogue page: 91', NULL, '0', 'assets/supplier/p091-7574.webp'),
('QF-MBCOF-BRW-A5', 'qf-mbcof-brw-a5', 'Coffee-fibre A5 notebook · MBCOF-BRW-A5', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 size Hard cover notebook in coffee viber material with matching coffee textured linen design. 96 sheets - 70g kraft ruled paper. Product Size : 140 x 210 x 17 mm, Printing Options : Screen Printing, UV Printing', 'A5 size Hard cover notebook in coffee viber material with matching coffee textured linen design. 96 sheets - 70g kraft ruled paper. Product Size : 140 x 210 x 17 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: MBCOF-BRW-A5
Catalogue page: 92', NULL, '0', 'assets/supplier/p092-7664.webp'),
('QF-MBD-03', 'qf-mbd-03', 'A5 size Hard cover notebook in recycled leather material · MBD-03', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 size Hard cover notebook in recycled leather material. 96 sheets - 70g Stone paper. Product Size : 140 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing', 'A5 size Hard cover notebook in recycled leather material. 96 sheets - 70g Stone paper. Product Size : 140 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: MBD-03
Catalogue page: 92', NULL, '0', 'assets/supplier/p092-7629.webp'),
('QF-MB-05-C', 'qf-mb-05-c', 'Cork Cover notebook · MB-05-C', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Cork Cover notebook. Hardcover Notebook with Black Elastic Band, Ribbon Bookmark & Pen Holder. Product Size : 140 x 210 x 20 mm, Printing Options : Screen Printing, UV Printing', 'Cork Cover notebook. Hardcover Notebook with Black Elastic Band, Ribbon Bookmark & Pen Holder. Product Size : 140 x 210 x 20 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: MB-05-C
Catalogue page: 92', NULL, '0', 'assets/supplier/p092-7670.webp'),
('QF-RNP-01', 'qf-rnp-01', 'Recycled Notebook with Stylus Pen · RNP-01', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Recycled Notebook with Stylus Pen. Ring notebook , elastic fastening on the cover and ball pen in matching color. Product Size : 160 x 210 mm, Printing Options : Screen Printing,UV Printing', 'Recycled Notebook with Stylus Pen. Ring notebook , elastic fastening on the cover and ball pen in matching color. Product Size : 160 x 210 mm, Printing Options : Screen Printing,UV Printing', 'Supplier model: RNP-01
Catalogue page: 93', NULL, '0', 'assets/supplier/p093-7772.webp'),
('QF-RNP-05', 'qf-rnp-05', 'ECO Friendly Notebook with Pen holder · RNP-05', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'ECO Friendly Notebook with Pen holder. Made from hardboard with a colored stripe. Product Size : 140 x 210 x 20 mm, Printing Options : Screen Printing, UV Printing', 'ECO Friendly Notebook with Pen holder. Made from hardboard with a colored stripe. Product Size : 140 x 210 x 20 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-05
Catalogue page: 93', NULL, '0', 'assets/supplier/p093-7735.webp'),
('QF-MB-05-CC', 'qf-mb-05-cc', 'A5 Size Soft PU leather notebook in a solid color · MB-05-CC', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size Soft PU leather notebook in a solid color. Cover especially designed for debossing. Product Size : 155 x 210 x 15 mm, Printing Options : Screen Printing, Debossing, UV Printing', 'A5 Size Soft PU leather notebook in a solid color. Cover especially designed for debossing. Product Size : 155 x 210 x 15 mm, Printing Options : Screen Printing, Debossing, UV Printing', 'Supplier model: MB-05-CC
Catalogue page: 93', NULL, '0', 'assets/supplier/p093-7833.webp'),
('QF-MBA5PU', 'qf-mba5pu', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder · MBA5PU', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 146 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 146 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MBA5PU
Catalogue page: 94', NULL, '0', 'assets/supplier/p094-7876.webp'),
('QF-USB-MB', 'qf-usb-mb', 'A5 Size PU Leather Notebook with Elastic Band, Pen Holder & USB Flash Drive · USB-MB', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size PU Leather Notebook with Elastic Band, Pen Holder & USB Flash Drive. Available in Different Capacity. Product Size : 146 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A5 Size PU Leather Notebook with Elastic Band, Pen Holder & USB Flash Drive. Available in Different Capacity. Product Size : 146 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: USB-MB
Catalogue page: 94', NULL, '0', 'assets/supplier/p094-7987.webp'),
('QF-MB-05-AB-W', 'qf-mb-05-ab-w', 'Antibacterial A5 notebook · MB-05-AB-W', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 notebook with antibacterial soft PU cover and 96 lined pages (70 gr) with an elastic band closure. Product Size : 146 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A5 notebook with antibacterial soft PU cover and 96 lined pages (70 gr) with an elastic band closure. Product Size : 146 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MB-05-AB-W
Catalogue page: 94', NULL, '0', 'assets/supplier/p094-7967.webp'),
('QF-MB-05-BKK', 'qf-mb-05-bkk', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder · MB-05-BKK', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 140 x 210 x 20 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 140 x 210 x 20 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MB-05-BKK
Catalogue page: 95', NULL, '0', 'assets/supplier/p095-8057.webp'),
('QF-MB-05', 'qf-mb-05', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder · MB-05', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 140 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A5 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 140 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MB-05
Catalogue page: 95', NULL, '0', 'assets/supplier/p095-8177.webp'),
('QF-MB-05-WW', 'qf-mb-05-ww', 'A5 Size PU Leather Notebook with Elastic Band, Pen Holder · MB-05-WW', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A5 Size PU Leather Notebook with Elastic Band, Pen Holder. Product Size : 140 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A5 Size PU Leather Notebook with Elastic Band, Pen Holder. Product Size : 140 x 210 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MB-05-WW
Catalogue page: 95', NULL, '0', 'assets/supplier/p095-8164.webp'),
('QF-MB-06', 'qf-mb-06', 'A6 Size PU Leather Notebook with Elastic Band & Pen Holder · MB-06', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'A6 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 90 x 145 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'A6 Size PU Leather Notebook with Elastic Band & Pen Holder. Product Size : 90 x 145 x 15 mm, Printing Options : Screen Printing, UV Printing, Debossing', 'Supplier model: MB-06
Catalogue page: 96', NULL, '0', 'assets/supplier/p096-8312.webp'),
('QF-RNP-06', 'qf-rnp-06', 'Spiral notepad with recycled cardboard covers · RNP-06', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Spiral notepad with recycled cardboard covers', 'Spiral notepad with recycled cardboard covers. Bold cover design, with a die-cut showing the colors of the sticky notes inside. Notepad sheets in a striped format with a cutted area for a eco friendly promotional pen made from cardboard. Product Size : 145 x 175 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-06
Catalogue page: 96', NULL, '0', 'assets/supplier/p096-8301.webp');
INSERT INTO incoming_products VALUES
('QF-RNP-12', 'qf-rnp-12', 'Bamboo Notebook with Pen · RNP-12', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Bamboo Notebook with Pen. Made from Real wood with Recycled paper pages and a Recycled Pen. Product Size : 150 x 175 mm, Printing Options : Screen Printing, Laser Engraving', 'Bamboo Notebook with Pen. Made from Real wood with Recycled paper pages and a Recycled Pen. Product Size : 150 x 175 mm, Printing Options : Screen Printing, Laser Engraving', 'Supplier model: RNP-12
Catalogue page: 96', NULL, '0', 'assets/supplier/p096-8327.webp'),
('QF-RNP-10', 'qf-rnp-10', 'Spiral recycled notepad · RNP-10', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Spiral Recycled notepad in cardboard covers with smiley cut out, showing a first layer with a sticky 2 types of note & below is the second layer with a 50 sheet notepad in striped format', 'Spiral Recycled notepad in cardboard covers with smiley cut out, showing a first layer with a sticky 2 types of note & below is the second layer with a 50 sheet notepad in striped format. Product Size : 82 x 145 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-10
Catalogue page: 97', NULL, '0', 'assets/supplier/p097-8364.webp'),
('QF-RNP-08', 'qf-rnp-08', 'Eco-friendly notepad · RNP-08', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Eco-friendly material notepad with a flap area showing a different color of sticky notes, includes a pen with a recycled paper barrel. Product Size : 115 x 160 mm, Printing Options : Screen Printing, UV Printing', 'Eco-friendly material notepad with a flap area showing a different color of sticky notes, includes a pen with a recycled paper barrel. Product Size : 115 x 160 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-08
Catalogue page: 97', NULL, '0', 'assets/supplier/p097-8358.webp'),
('QF-RNP-04', 'qf-rnp-04', 'Recycled Spiral Notepad · RNP-04', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Recycled Spiral Notepad. Elastic fastening on the cover & matching color scheme of recycled pen. Product Size : 90 x 140 mm, Printing Options : Screen Printing, UV Printing', 'Recycled Spiral Notepad. Elastic fastening on the cover & matching color scheme of recycled pen. Product Size : 90 x 140 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-04
Catalogue page: 97', NULL, '0', 'assets/supplier/p097-8446.webp'),
('QF-RNP-02', 'qf-rnp-02', 'Recycled Spiral Notepad with Sticky notes and Pen in a magnetic flap · RNP-02', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Recycled Spiral Notepad with Sticky notes and Pen in a magnetic flap. 3 different sizes of sticky notes in different colours. Product Size : 90 x 150 mm, Printing Options : Screen Printing', 'Recycled Spiral Notepad with Sticky notes and Pen in a magnetic flap. 3 different sizes of sticky notes in different colours. Product Size : 90 x 150 mm, Printing Options : Screen Printing', 'Supplier model: RNP-02
Catalogue page: 97', NULL, '0', 'assets/supplier/p097-8382.webp'),
('QF-RNP-07', 'qf-rnp-07', 'Cardboard box which flips open to reveal a handy sticky note set · RNP-07', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Cardboard box which flips open to reveal a handy sticky note set', 'Cardboard box which flips open to reveal a handy sticky note set. It includes a block of multi coloured note paper, a pad of yellow adhesive notes, five pads of different coloured adhesive flags and a pen / accessories holder. Product Size : 90 x 90 x 90 mm Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-07
Catalogue page: 98', NULL, '0', 'assets/supplier/p098-8465.webp'),
('QF-RNP-11', 'qf-rnp-11', 'Notepad in wood like design · RNP-11', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Notepad in wood like design', 'Notepad in wood like design. Recycled cardboard ball pen included. Ecological design, with soft touch covers and elastic closure. With built-in ball pen holder, 70 sheet notepad with striped layout, 25 large and 125 mini sticky notes. Product Size : 105 x 155 x 23 mm Printing Options : Screen Printing', 'Supplier model: RNP-11
Catalogue page: 98', NULL, '0', 'assets/supplier/p098-8488.webp'),
('QF-RNP-09', 'qf-rnp-09', 'Tri-fold writing set with strap closure · RNP-09', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Tri-fold writing set with strap closure. Notepad in the center, pocket & sticky notes on the right panel. Pen, ruler, pencils, sharpener and eraser on left panel. Product Size : 150 x 210 x 25 mm. Printing Options : Screen Printing, UV Printing', 'Tri-fold writing set with strap closure. Notepad in the center, pocket & sticky notes on the right panel. Pen, ruler, pencils, sharpener and eraser on left panel. Product Size : 150 x 210 x 25 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-09
Catalogue page: 98', NULL, '0', 'assets/supplier/p098-8494.webp'),
('QF-GFK-10', 'qf-gfk-10', 'Eco-friendly Drawing Pad with Colored Pencils · GFK-10', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Eco-friendly Drawing Pad with Colored Pencils. Booktype opening, includes 12 sheets printed pages & 38 blank pages and 12 colors of pencils. Product Size : 95 x 108 x 15 mm, Printing Options : Screen Printing, UV Printing', 'Eco-friendly Drawing Pad with Colored Pencils. Booktype opening, includes 12 sheets printed pages & 38 blank pages and 12 colors of pencils. Product Size : 95 x 108 x 15 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: GFK-10
Catalogue page: 99', NULL, '0', 'assets/supplier/p099-8514.webp'),
('QF-MB-02', 'qf-mb-02', 'Leather box contains different types of sticky note and pad in different shapes and color · MB-02', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Leather box contains different types of sticky note and pad in different shapes and color. Product Size : 130 x 102 x 28 mm. Printing Options : Screen Printing, UV Printing', 'Leather box contains different types of sticky note and pad in different shapes and color. Product Size : 130 x 102 x 28 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: MB-02
Catalogue page: 99', NULL, '0', 'assets/supplier/p099-8523.webp'),
('QF-RNP-03', 'qf-rnp-03', 'Flap box that contains sheets of pad made from recycled material · RNP-03', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Flap box that contains sheets of pad made from recycled material. Pencil in natural color body. Product Size : 150 x 210 x 25 mm. Printing Options : Screen Printing, UV Printing', 'Flap box that contains sheets of pad made from recycled material. Pencil in natural color body. Product Size : 150 x 210 x 25 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: RNP-03
Catalogue page: 99', NULL, '0', 'assets/supplier/p099-85290.webp'),
('QF-MB-03', 'qf-mb-03', 'Zippered conference folder made from leather material · MB-03', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Zippered conference folder made from leather material. This folder includes a notepad and is equipped with a solar calculator, penholder and several organizer inserts. Product Size : 255 x 335 mm, Printing Options : Screen Printing', 'Zippered conference folder made from leather material. This folder includes a notepad and is equipped with a solar calculator, penholder and several organizer inserts. Product Size : 255 x 335 mm, Printing Options : Screen Printing', 'Supplier model: MB-03
Catalogue page: 100', NULL, '0', 'assets/supplier/p100-8545.webp'),
('QF-JU-FL-6000', 'qf-ju-fl-6000', 'Powerbank Portfolio · JU-FL-6000', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Powerbank Portfolio', 'Powerbank Portfolio. An Ideal gift for executives or corporate use. Light up logo & Metal magnetic clasp area for your Logo. Powerbank capacity : 6000 mAh with flip metal area for USB ports. Product Size : 185 x 220 x 30 mm. Printing Options : Laser Engraving ( Light-Up )', 'Supplier model: JU-FL-6000
Catalogue page: 101', NULL, '0', 'assets/supplier/p101-8584.webp'),
('QF-MB-08', 'qf-mb-08', 'Cover · MB-08', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Cover Material : PU leather or Black fabric', 'Cover Material : PU leather or Black fabric. Magnetic Clasp with metal for laser markings. Mobile phone pocket in front, & inside. Elastic Mobile holder & Pen holder. Notebook with lined pages. Product Size : 82 x 145 mm, Printing Options : Screen Printing, Laser Markings', 'Supplier model: MB-08
Catalogue page: 101', NULL, '0', 'assets/supplier/p101-8622.webp'),
('QF-MB-07', 'qf-mb-07', 'Portfolio Folders · MB-07', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Portfolio Folders', 'Portfolio Folders. Cover Material : PU leather & Black fabric with PU Magnetic Clasp with metal for laser markings. ID & Card Pockets, Mesh pocket for cables, Mobile Phone Strap & Holder. Product Size : 230 x 300 x 20 mm, Printing Options : Screen Printing, Laser Markings', 'Supplier model: MB-07
Catalogue page: 102', NULL, '0', 'assets/supplier/p102-8702.webp'),
('QF-MB-07-8000', 'qf-mb-07-8000', 'Portfolio Folders with Powerbank · MB-07-8000', 'office-essentials-and-writing-instruments', 'alqoud-catalogue', 'Portfolio Folders with Powerbank', 'Portfolio Folders with Powerbank. Cover Material : PU leather & Black fabric with PU Magnetic Clasp with metal for laser markings. ID & Card Pockets, Mesh pocket for cables, Mobile Phone Strap & Holder. Capacity : 8000 mAh. Product Size : 230 x 300 x 20 mm, Printing Options : Screen Printing, Laser Markings', 'Supplier model: MB-07-8000
Catalogue page: 102', NULL, '0', 'assets/supplier/p102-8682.webp'),
('QF-CSB-08-RE', 'qf-csb-08-re', 'Recycled Cotton Tote Bags with long handle · CSB-08-RE', 'travel-gear-and-bags', 'alqoud-catalogue', 'Recycled Cotton Tote Bags with long handle. Sustainable and Eco-friendly material. 145 gsm. Product Size : 380 x 410 mm. Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Recycled Cotton Tote Bags with long handle. Sustainable and Eco-friendly material. 145 gsm. Product Size : 380 x 410 mm. Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Supplier model: CSB-08-RE
Catalogue page: 104', NULL, '0', 'assets/supplier/p104-8876.webp'),
('QF-CSB-01-RE', 'qf-csb-01-re', '5 oz Recycled Cotton Bag with self fabric handle · CSB-01-RE', 'travel-gear-and-bags', 'alqoud-catalogue', '5 oz Recycled Cotton Bag with self fabric handle. Top quality, ECO-friendly, Perfect for retail & promotional use. Product Size : 380 x 420 mm. Printing Options : Screen Printing, Heat Transfer', '5 oz Recycled Cotton Bag with self fabric handle. Top quality, ECO-friendly, Perfect for retail & promotional use. Product Size : 380 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-01-RE
Catalogue page: 104', NULL, '0', 'assets/supplier/p104-8805.webp'),
('QF-CSB-01', 'qf-csb-01', '5 oz Cotton bags with self fabric handle, Great for single or full colour printing · CSB-01', 'travel-gear-and-bags', 'alqoud-catalogue', '5 oz Cotton bags with self fabric handle, Great for single or full colour printing. Product Size : 380 x 420mm. Printing Options : Screen Printing, Heat Transfer', '5 oz Cotton bags with self fabric handle, Great for single or full colour printing. Product Size : 380 x 420mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-01
Catalogue page: 104', NULL, '0', 'assets/supplier/p104-8902.webp'),
('QF-CSB-05', 'qf-csb-05', '8 oz - 100% Cotton Bag with cotton webbing handle · CSB-05', 'travel-gear-and-bags', 'alqoud-catalogue', '8 oz - 100% Cotton Bag with cotton webbing handle. Top quality, ECO-friendly. Can be branded with single or full colour printing. Product Size : 485 x 395 x 130 mm. Printing Options : Screen Printing, Heat Transfer', '8 oz - 100% Cotton Bag with cotton webbing handle. Top quality, ECO-friendly. Can be branded with single or full colour printing. Product Size : 485 x 395 x 130 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-05
Catalogue page: 105', NULL, '0', 'assets/supplier/p105-8960.webp'),
('QF-CSB-11', 'qf-csb-11', '10 oz Recycled Cotton Canvas Bag with self fabric · CSB-11', 'travel-gear-and-bags', 'alqoud-catalogue', '10 oz Recycled Cotton Canvas Bag with self fabric. Can be branded with single or full colour printing. Product Size : 380 x 415 x 100 mm. Printing Options : Screen Printing, Heat Transfer', '10 oz Recycled Cotton Canvas Bag with self fabric. Can be branded with single or full colour printing. Product Size : 380 x 415 x 100 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-11
Catalogue page: 105', NULL, '0', 'assets/supplier/p105-8993.webp'),
('QF-CSB-13-RE-NAT', 'qf-csb-13-re-nat', '8 oz Recycled Canvas Bag with gusset, Self fabric handle · CSB-13-RE-NAT', 'travel-gear-and-bags', 'alqoud-catalogue', '8 oz Recycled Canvas Bag with gusset, Self fabric handle. Product Size : 380 x 420 x 80 mm. Printing Options : Screen Printing, Heat Transfer', '8 oz Recycled Canvas Bag with gusset, Self fabric handle. Product Size : 380 x 420 x 80 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-13-RE-NAT
Catalogue page: 105', NULL, '0', 'assets/supplier/p105-9024.webp'),
('QF-JSB-01', 'qf-jsb-01', 'Jute Bag with cotton padded handle · JSB-01', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute Bag with cotton padded handle. Natural coloured jute bag with an attractive wooden lock button. Product Size : 430 x 330 x 190 mm, Printing Options : Screen Printing, Heat Transfer, Embroidery', 'Jute Bag with cotton padded handle. Natural coloured jute bag with an attractive wooden lock button. Product Size : 430 x 330 x 190 mm, Printing Options : Screen Printing, Heat Transfer, Embroidery', 'Supplier model: JSB-01
Catalogue page: 106', NULL, '0', 'assets/supplier/p106-9072.webp'),
('QF-JSB-06', 'qf-jsb-06', 'Jute Bag with cotton padded handle · JSB-06', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute Bag with cotton padded handle. White sided area to highlight your single or full color logo. Product Size : 400 x 330 x 150 mm, Printing Options : Screen Printing, Heat Transfer, Embroidery', 'Jute Bag with cotton padded handle. White sided area to highlight your single or full color logo. Product Size : 400 x 330 x 150 mm, Printing Options : Screen Printing, Heat Transfer, Embroidery', 'Supplier model: JSB-06
Catalogue page: 106', NULL, '0', 'assets/supplier/p106-9142.webp'),
('QF-JSB-17', 'qf-jsb-17', 'Solid Color Promotional Jute Bag · JSB-17', 'travel-gear-and-bags', 'alqoud-catalogue', 'Solid Color Promotional Jute Bag. Product Size : 300 x 300 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Solid Color Promotional Jute Bag. Product Size : 300 x 300 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-17
Catalogue page: 106', NULL, '0', 'assets/supplier/p106-9100.webp'),
('QF-JSB-07', 'qf-jsb-07', 'Promotional Jute Bags · JSB-07', 'travel-gear-and-bags', 'alqoud-catalogue', 'Promotional Jute Bags. Square shaped bag in full Jute material. Flat handle. Product Size : 300 x 300 x 190 mm, Printing Options : Screen Printing, Heat Transfer', 'Promotional Jute Bags. Square shaped bag in full Jute material. Flat handle. Product Size : 300 x 300 x 190 mm, Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-07
Catalogue page: 107', NULL, '0', 'assets/supplier/p107-91870.webp'),
('QF-JSB-13', 'qf-jsb-13', 'Promotional Jute Bags · JSB-13', 'travel-gear-and-bags', 'alqoud-catalogue', 'Promotional Jute Bags. Vertical shaped bag in full Jute material. White reinforced cotton handles with resistance up to 6kg weight. Product Size : 380 x 420 mm, Printing Options : Screen Printing, Heat Transfer', 'Promotional Jute Bags. Vertical shaped bag in full Jute material. White reinforced cotton handles with resistance up to 6kg weight. Product Size : 380 x 420 mm, Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-13
Catalogue page: 107', NULL, '0', 'assets/supplier/p107-9238.webp'),
('QF-JSB-12-W', 'qf-jsb-12-w', 'White Laminated JUCO Bag with cotton padded handle · JSB-12-W', 'travel-gear-and-bags', 'alqoud-catalogue', 'White Laminated JUCO Bag with cotton padded handle. Made from 72% Jute and 28% Cotton. Product Size : 300 x 300 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'White Laminated JUCO Bag with cotton padded handle. Made from 72% Jute and 28% Cotton. Product Size : 300 x 300 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-12-W
Catalogue page: 107', NULL, '0', 'assets/supplier/p107-9207.webp'),
('QF-JSB-13-NAT', 'qf-jsb-13-nat', 'Vertical 100% Recycled cotton bag with cotton webbing handle · JSB-13-NAT', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical 100% Recycled cotton bag with cotton webbing handle. Product Size : 380 x 420 mm, Printing Options : Screen Printing, Heat Transfer', 'Vertical 100% Recycled cotton bag with cotton webbing handle. Product Size : 380 x 420 mm, Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-13-NAT
Catalogue page: 107', NULL, '0', 'assets/supplier/p107-9255.webp'),
('QF-JSB-08', 'qf-jsb-08', 'Jute Bags with 8 oz canvas sides and cotton padded handles · JSB-08', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute Bags with 8 oz canvas sides and cotton padded handles. Jute bag with cotton pocket suitable for single or full color printing. Product Size : 450 x 350 x 120 mm. Printing Options : Screen Printing, Heat Transfer', 'Jute Bags with 8 oz canvas sides and cotton padded handles. Jute bag with cotton pocket suitable for single or full color printing. Product Size : 450 x 350 x 120 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-08
Catalogue page: 108', NULL, '0', 'assets/supplier/p108-9280.webp'),
('QF-JSB-09', 'qf-jsb-09', 'Jute Bags with canvas sides · JSB-09', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute Bags with canvas sides', 'Jute Bags with canvas sides. Jute bag with cotton pocket suitable for single or full color printing. Flat Jute material handles with resistance up to 6kg weight. Product Size : 280 x 340 x 140 mm. Printing Options : Screen Printing, Heat Transfer, Embroidery', 'Supplier model: JSB-09
Catalogue page: 108', NULL, '0', 'assets/supplier/p108-9303.webp'),
('QF-JSB-11', 'qf-jsb-11', 'Jute Bag with 10 oz canvas sides and cotton webbing handle · JSB-11', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute Bag with 10 oz canvas sides and cotton webbing handle. Jute bag with cotton on side area to highlight your single or full color logo. Product Size : 400 x 350 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Jute Bag with 10 oz canvas sides and cotton webbing handle. Jute bag with cotton on side area to highlight your single or full color logo. Product Size : 400 x 350 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-11
Catalogue page: 109', NULL, '0', 'assets/supplier/p109-94050.webp'),
('QF-JSB-15', 'qf-jsb-15', 'Jute and Cotton Laminated Beach Bag · JSB-15', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute and Cotton Laminated Beach Bag. Natural reinforced cotton handles. Product Size : 480 x 350 x 150 mm, Printing Options : Screen Printing, Heat Transfer', 'Jute and Cotton Laminated Beach Bag. Natural reinforced cotton handles. Product Size : 480 x 350 x 150 mm, Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-15
Catalogue page: 109', NULL, '0', 'assets/supplier/p109-9354.webp'),
('QF-JSB-14', 'qf-jsb-14', 'Jute and Cotton Beach Bag · JSB-14', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute and Cotton Beach Bag. Jute bag with cotton suitable for single or full color printing. Long and stitched finishing, reinforced handles made from cotton. Product Size : 480 x 350 x 150 mm, Printing Options : Screen Printing, Heat Transfer', 'Jute and Cotton Beach Bag. Jute bag with cotton suitable for single or full color printing. Long and stitched finishing, reinforced handles made from cotton. Product Size : 480 x 350 x 150 mm, Printing Options : Screen Printing, Heat Transfer', 'Supplier model: JSB-14
Catalogue page: 109', NULL, '0', 'assets/supplier/p109-9378.webp'),
('QF-CSB-20', 'qf-csb-20', 'Cotton Backpack, 1 main compartment with garterized pocket on sides · CSB-20', 'travel-gear-and-bags', 'alqoud-catalogue', 'Cotton Backpack, 1 main compartment with garterized pocket on sides. Front pocket with flap cover and wooden buttons. Back padded straps. Product Size : 400 x 570 x 170 mm Printing Options : Screen Printing, Heat Transfer', 'Cotton Backpack, 1 main compartment with garterized pocket on sides. Front pocket with flap cover and wooden buttons. Back padded straps. Product Size : 400 x 570 x 170 mm Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-20
Catalogue page: 110', NULL, '0', 'assets/supplier/p110-9416.webp'),
('QF-SB-14', 'qf-sb-14', 'Backpack made from waterproof material with a roll top closure · SB-14', 'travel-gear-and-bags', 'alqoud-catalogue', 'Backpack made from waterproof material with a roll top closure. front zippered pocket with reflector and back padded straps. Product Size : 400 x 550 x 150 mm Printing Options : Screen Printing', 'Backpack made from waterproof material with a roll top closure. front zippered pocket with reflector and back padded straps. Product Size : 400 x 550 x 150 mm Printing Options : Screen Printing', 'Supplier model: SB-14
Catalogue page: 111', NULL, '0', 'assets/supplier/p111-9478.webp'),
('QF-SB-20', 'qf-sb-20', 'Anti-theft Business waterproof, backpack · SB-20', 'travel-gear-and-bags', 'alqoud-catalogue', 'Anti-theft Business waterproof, backpack', 'Anti-theft Business waterproof, backpack. USB output for charging any mobile device. 2 pad pocket compartments for laptops up to 15 inches and tablets up to 10 inches. Shoulder and back straps with ergonomic padding. Product Size : 350 x 450 x110 mm. Printing Options : Screen Printing', 'Supplier model: SB-20
Catalogue page: 111', NULL, '0', 'assets/supplier/p111-9494.webp'),
('QF-SB-04-GY', 'qf-sb-04-gy', 'Promotional Backpack · SB-04-GY', 'travel-gear-and-bags', 'alqoud-catalogue', 'Promotional Backpack. 1 main zipper & 1 side zipper. Padded shoulder strap. Color : Grey | Interior Color : Black. Product Size : 400 x 450 x 170 mm. Printing Options : Screen Printing, Heat Transfer', 'Promotional Backpack. 1 main zipper & 1 side zipper. Padded shoulder strap. Color : Grey | Interior Color : Black. Product Size : 400 x 450 x 170 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-04-GY
Catalogue page: 112', NULL, '0', 'assets/supplier/p112-9542.webp'),
('QF-SB-03', 'qf-sb-03', '15.6” Laptop Backpack · SB-03', 'travel-gear-and-bags', 'alqoud-catalogue', '15.6” Laptop Backpack. Tablet Pocket, Padded shoulder strap, space for folders & files. 2 Zipper main zipper. Product Size : 300 x 400 x 100 mm. Printing Options : Screen Printing, Heat Transfer', '15.6” Laptop Backpack. Tablet Pocket, Padded shoulder strap, space for folders & files. 2 Zipper main zipper. Product Size : 300 x 400 x 100 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-03
Catalogue page: 112', NULL, '0', 'assets/supplier/p112-9516.webp'),
('QF-SB-05', 'qf-sb-05', '15.6” Laptop Backpack , Front, Back, Side & Strap Pockets, Padded shoulder strap · SB-05', 'travel-gear-and-bags', 'alqoud-catalogue', '15.6” Laptop Backpack , Front, Back, Side & Strap Pockets, Padded shoulder strap. Full Black with Leather. Product Size : 350 x 450 x 150 mm. Printing Options : Heat Transfer', '15.6” Laptop Backpack , Front, Back, Side & Strap Pockets, Padded shoulder strap. Full Black with Leather. Product Size : 350 x 450 x 150 mm. Printing Options : Heat Transfer', 'Supplier model: SB-05
Catalogue page: 112', NULL, '0', 'assets/supplier/p112-9530.webp'),
('QF-SB-16', 'qf-sb-16', 'Two-tone Backpack with zipper closure · SB-16', 'travel-gear-and-bags', 'alqoud-catalogue', 'Two-tone Backpack with zipper closure. Padded strap. Two front pockets, mesh side pockets. Product Size : approx. 400 x 500 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Two-tone Backpack with zipper closure. Padded strap. Two front pockets, mesh side pockets. Product Size : approx. 400 x 500 x 150 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-16
Catalogue page: 113', NULL, '0', 'assets/supplier/p113-9571.webp'),
('QF-SB-13', 'qf-sb-13', 'Polyester backpack with zipper closure and front pockets · SB-13', 'travel-gear-and-bags', 'alqoud-catalogue', 'Polyester backpack with zipper closure and front pockets', 'Polyester backpack with zipper closure and front pockets. with back and padded shoulder straps, mesh pockets on sides, Padded compartment up to 15” laptops or tablets. Product Size : approx. 400 x 500 x 150 mm Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-13
Catalogue page: 113', NULL, '0', 'assets/supplier/p113-9577.webp'),
('QF-SB-12', 'qf-sb-12', 'Two-tone Backpack with zipper closure · SB-12', 'travel-gear-and-bags', 'alqoud-catalogue', 'Two-tone Backpack with zipper closure. Padded strap. Product Size : approx. 390 x 590 x 175 mm. Printing Options : Screen Printing, Heat Transfer', 'Two-tone Backpack with zipper closure. Padded strap. Product Size : approx. 390 x 590 x 175 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-12
Catalogue page: 113', NULL, '0', 'assets/supplier/p113-9565.webp'),
('QF-SB-10', 'qf-sb-10', 'Backpack with zipped front pocket · SB-10', 'travel-gear-and-bags', 'alqoud-catalogue', 'Backpack with zipped front pocket. Padded straps and back. Product Size : 310 x 410 x 120 mm. Printing Options : Screen Printing, Heat Transfer', 'Backpack with zipped front pocket. Padded straps and back. Product Size : 310 x 410 x 120 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-10
Catalogue page: 114', NULL, '0', 'assets/supplier/p114-9808.webp'),
('QF-SB-02', 'qf-sb-02', 'Small Backpack with front Pocket · SB-02', 'travel-gear-and-bags', 'alqoud-catalogue', 'Small Backpack with front Pocket. Two side, Mesh pocket for bottles, Padded shoulder strap. Product Size : 340 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Small Backpack with front Pocket. Two side, Mesh pocket for bottles, Padded shoulder strap. Product Size : 340 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-02
Catalogue page: 114', NULL, '0', 'assets/supplier/p114-9808.webp'),
('QF-SB-09', 'qf-sb-09', 'Gym Bag · SB-09', 'travel-gear-and-bags', 'alqoud-catalogue', 'Gym Bag. High Quality fabric with Grey interior, 1 zipper pocket, shoe compartment, mesh pocket for bottles, adjustable shoulder strap. Product Size : 530 x 270 x 245 mm. Printing Options : Screen Printing, Heat Transfer', 'Gym Bag. High Quality fabric with Grey interior, 1 zipper pocket, shoe compartment, mesh pocket for bottles, adjustable shoulder strap. Product Size : 530 x 270 x 245 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-09
Catalogue page: 114', NULL, '0', 'assets/supplier/p114-9751.webp'),
('QF-CSB-10', 'qf-csb-10', 'Travel Gear And Bags · CSB-10', 'travel-gear-and-bags', 'alqoud-catalogue', 'Canvas Drawstring bag, consisting of a cotton cord that goes through a seam around an opening & closing the bag. Product Size : 340 x 420 mm, Printing Options : Screen Printing, Heat Transfer', 'Canvas Drawstring bag, consisting of a cotton cord that goes through a seam around an opening & closing the bag. Product Size : 340 x 420 mm, Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-10
Catalogue page: 115', NULL, '0', 'assets/supplier/p115-9947.webp'),
('QF-SB-01', 'qf-sb-01', 'Promotional Polyester String Bag · SB-01', 'travel-gear-and-bags', 'alqoud-catalogue', 'Promotional Polyester String Bag. Multi-function, Light weight, easy to carry. Can be used as a storage bag in sports, yoga, travel or other trips. Product Size : 340 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Promotional Polyester String Bag. Multi-function, Light weight, easy to carry. Can be used as a storage bag in sports, yoga, travel or other trips. Product Size : 340 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-01
Catalogue page: 115', NULL, '0', 'assets/supplier/p115-99410.webp'),
('QF-CSB-09', 'qf-csb-09', 'Recycled Cotton String Bag · CSB-09', 'travel-gear-and-bags', 'alqoud-catalogue', 'Recycled Cotton String Bag. Multi-function, Lightweight, easy to carry. Can be used as a bag in sports, yoga, travel or other trips. Product Size : 340 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Recycled Cotton String Bag. Multi-function, Lightweight, easy to carry. Can be used as a bag in sports, yoga, travel or other trips. Product Size : 340 x 420 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CSB-09
Catalogue page: 115', NULL, '0', 'assets/supplier/p115-9975.webp'),
('QF-DB', 'qf-db', 'Promotional Document Bag · DB', 'travel-gear-and-bags', 'alqoud-catalogue', 'Promotional Document Bag. Great for storing folders, paper works & stuffs. Product Size : 370 x 270 mm. Printing Options : Screen Printing, Heat Transfer', 'Promotional Document Bag. Great for storing folders, paper works & stuffs. Product Size : 370 x 270 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: DB
Catalogue page: 116', NULL, '0', 'assets/supplier/p116-9993.webp'),
('QF-SB-06', 'qf-sb-06', 'Document Bag · SB-06', 'travel-gear-and-bags', 'alqoud-catalogue', 'Document Bag. Interior with cushion protection for your Laptop & Tablets. Front & back zipper pocket, Padded shoulder strap. Product Size : 350 x 260 x 70 mm. Printing Options : Screen Printing, Heat Transfer', 'Document Bag. Interior with cushion protection for your Laptop & Tablets. Front & back zipper pocket, Padded shoulder strap. Product Size : 350 x 260 x 70 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-06
Catalogue page: 116', NULL, '0', 'assets/supplier/p116-100530.webp'),
('QF-SB-07', 'qf-sb-07', 'Multifunction Bag · SB-07', 'travel-gear-and-bags', 'alqoud-catalogue', 'Multifunction Bag. 2 front pockets. Inside paddings. Adjustable shoulder strap, with reinforcement. Product Size : 380 x 30 x 80 mm Printing Options : Screen Printing, Heat Transfer', 'Multifunction Bag. 2 front pockets. Inside paddings. Adjustable shoulder strap, with reinforcement. Product Size : 380 x 30 x 80 mm Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-07
Catalogue page: 116', NULL, '0', 'assets/supplier/p116-100530.webp'),
('QF-CB-BK', 'qf-cb-bk', 'Cooler Bag · CB-BK', 'travel-gear-and-bags', 'alqoud-catalogue', 'Cooler Bag. Great for summer time or just simply for any simple occasion. Zippered main compartment with insulation foam inside. Product Size : 200 x 180 x 130 mm. Printing Options : Screen Printing, Heat Transfer', 'Cooler Bag. Great for summer time or just simply for any simple occasion. Zippered main compartment with insulation foam inside. Product Size : 200 x 180 x 130 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CB-BK
Catalogue page: 117', NULL, '0', 'assets/supplier/p117-10090.webp'),
('QF-SB-11', 'qf-sb-11', 'Reusable foldable shopping trolley bag, Great for outdoor or indoor essential daily bag · SB-11', 'travel-gear-and-bags', 'alqoud-catalogue', 'Reusable foldable shopping trolley bag, Great for outdoor or indoor essential daily bag. Smart collapsible design for saving room & effort. Product Size : 400 x 600 x 135 mm. Printing Options : Screen Printing, Heat Transfer', 'Reusable foldable shopping trolley bag, Great for outdoor or indoor essential daily bag. Smart collapsible design for saving room & effort. Product Size : 400 x 600 x 135 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: SB-11
Catalogue page: 117', NULL, '0', 'assets/supplier/p117-10064.webp'),
('QF-CB-02-BK', 'qf-cb-02-bk', 'Promotional Cooler Backpack · CB-02-BK', 'travel-gear-and-bags', 'alqoud-catalogue', 'Promotional Cooler Backpack. Zippered main compartment with insulation foam interior. Adjustable shoulder strap. Product Size : 300 x 520 x 250 mm. Printing Options : Screen Printing, Heat Transfer', 'Promotional Cooler Backpack. Zippered main compartment with insulation foam interior. Adjustable shoulder strap. Product Size : 300 x 520 x 250 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: CB-02-BK
Catalogue page: 117', NULL, '0', 'assets/supplier/p117-10078.webp'),
('QF-NW-1H', 'qf-nw-1h', 'Horizontal non-woven bag · NW-1H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-1H', 'Horizontal non-woven bag · NW-1H', 'Supplier model: NW-1H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50295.webp'),
('QF-NW-3H', 'qf-nw-3h', 'Horizontal non-woven bag · NW-3H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-3H', 'Horizontal non-woven bag · NW-3H', 'Supplier model: NW-3H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50296.webp'),
('QF-NW-4H', 'qf-nw-4h', 'Horizontal non-woven bag · NW-4H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-4H', 'Horizontal non-woven bag · NW-4H', 'Supplier model: NW-4H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50297.webp'),
('QF-NW-2H', 'qf-nw-2h', 'Horizontal non-woven bag · NW-2H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-2H', 'Horizontal non-woven bag · NW-2H', 'Supplier model: NW-2H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50298.webp'),
('QF-NW-5H', 'qf-nw-5h', 'Horizontal non-woven bag · NW-5H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-5H', 'Horizontal non-woven bag · NW-5H', 'Supplier model: NW-5H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50299.webp'),
('QF-NW-11H', 'qf-nw-11h', 'Horizontal non-woven bag · NW-11H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-11H', 'Horizontal non-woven bag · NW-11H', 'Supplier model: NW-11H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50300.webp'),
('QF-NW-12H', 'qf-nw-12h', 'Horizontal non-woven bag · NW-12H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-12H', 'Horizontal non-woven bag · NW-12H', 'Supplier model: NW-12H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50301.webp'),
('QF-NW-13H', 'qf-nw-13h', 'Horizontal non-woven bag · NW-13H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-13H', 'Horizontal non-woven bag · NW-13H', 'Supplier model: NW-13H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50302.webp'),
('QF-NW-15H', 'qf-nw-15h', 'Horizontal non-woven bag · NW-15H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-15H', 'Horizontal non-woven bag · NW-15H', 'Supplier model: NW-15H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50303.webp'),
('QF-NW-7H', 'qf-nw-7h', 'Horizontal non-woven bag · NW-7H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-7H', 'Horizontal non-woven bag · NW-7H', 'Supplier model: NW-7H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50304.webp'),
('QF-NW-6H', 'qf-nw-6h', 'Horizontal non-woven bag · NW-6H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-6H', 'Horizontal non-woven bag · NW-6H', 'Supplier model: NW-6H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50305.webp'),
('QF-NW-10H', 'qf-nw-10h', 'Horizontal non-woven bag · NW-10H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-10H', 'Horizontal non-woven bag · NW-10H', 'Supplier model: NW-10H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50306.webp'),
('QF-NW-9H', 'qf-nw-9h', 'Horizontal non-woven bag · NW-9H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-9H', 'Horizontal non-woven bag · NW-9H', 'Supplier model: NW-9H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50307.webp'),
('QF-NW-8H', 'qf-nw-8h', 'Horizontal non-woven bag · NW-8H', 'travel-gear-and-bags', 'alqoud-catalogue', 'Horizontal non-woven bag · NW-8H', 'Horizontal non-woven bag · NW-8H', 'Supplier model: NW-8H
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50308.webp'),
('QF-NW-1V', 'qf-nw-1v', 'Vertical non-woven bag · NW-1V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-1V', 'Vertical non-woven bag · NW-1V', 'Supplier model: NW-1V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50309.webp'),
('QF-NW-3V', 'qf-nw-3v', 'Vertical non-woven bag · NW-3V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-3V', 'Vertical non-woven bag · NW-3V', 'Supplier model: NW-3V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50310.webp'),
('QF-NW-4V', 'qf-nw-4v', 'Vertical non-woven bag · NW-4V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-4V', 'Vertical non-woven bag · NW-4V', 'Supplier model: NW-4V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50311.webp'),
('QF-NW-6V', 'qf-nw-6v', 'Vertical non-woven bag · NW-6V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-6V', 'Vertical non-woven bag · NW-6V', 'Supplier model: NW-6V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50312.webp'),
('QF-NW-2V', 'qf-nw-2v', 'Vertical non-woven bag · NW-2V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-2V', 'Vertical non-woven bag · NW-2V', 'Supplier model: NW-2V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50313.webp'),
('QF-NW-7V', 'qf-nw-7v', 'Vertical non-woven bag · NW-7V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-7V', 'Vertical non-woven bag · NW-7V', 'Supplier model: NW-7V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50314.webp'),
('QF-NW-5V', 'qf-nw-5v', 'Vertical non-woven bag · NW-5V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-5V', 'Vertical non-woven bag · NW-5V', 'Supplier model: NW-5V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50315.webp'),
('QF-NW-15V', 'qf-nw-15v', 'Vertical non-woven bag · NW-15V', 'travel-gear-and-bags', 'alqoud-catalogue', 'Vertical non-woven bag · NW-15V', 'Vertical non-woven bag · NW-15V', 'Supplier model: NW-15V
Catalogue page: 118', NULL, '0', 'assets/supplier/p118-50316.webp'),
('QF-NW-SUB-6V', 'qf-nw-sub-6v', 'White non-woven bag · NW-SUB-6V', 'travel-gear-and-bags', 'alqoud-catalogue', 'White non-woven bag. Product Size : 300 x 380 x 120 mm Printing Options : Sublimation', 'White non-woven bag. Product Size : 300 x 380 x 120 mm Printing Options : Sublimation', 'Supplier model: NW-SUB-6V
Catalogue page: 119', NULL, '0', 'assets/supplier/p119-10315.webp'),
('QF-NW-SUB', 'qf-nw-sub', 'White non-woven bag · NW-SUB', 'travel-gear-and-bags', 'alqoud-catalogue', 'White non-woven bag. Product Size : 370 x 390 mm Printing Options : Sublimation. ( edge-to-edge printing )', 'White non-woven bag. Product Size : 370 x 390 mm Printing Options : Sublimation. ( edge-to-edge printing )', 'Supplier model: NW-SUB
Catalogue page: 119', NULL, '0', 'assets/supplier/p119-10310.webp'),
('QF-NW-SUB-A5H', 'qf-nw-sub-a5h', 'for Sublimation · NW-SUB-A5H', 'travel-gear-and-bags', 'alqoud-catalogue', 'for Sublimation', 'for Sublimation', 'Supplier model: NW-SUB-A5H
Catalogue page: 119', NULL, '0', 'assets/supplier/p119-10351.webp');
INSERT INTO incoming_products VALUES
('QF-NW-A5-BK', 'qf-nw-a5-bk', 'for Screen Printing · NW-A5-BK', 'travel-gear-and-bags', 'alqoud-catalogue', 'for Screen Printing', 'for Screen Printing', 'Supplier model: NW-A5-BK
Catalogue page: 119', NULL, '0', 'assets/supplier/p119-10310.webp'),
('QF-NW-SUB-A4H', 'qf-nw-sub-a4h', 'for Sublimation · NW-SUB-A4H', 'travel-gear-and-bags', 'alqoud-catalogue', 'for Sublimation', 'for Sublimation', 'Supplier model: NW-SUB-A4H
Catalogue page: 119', NULL, '0', 'assets/supplier/p119-10363.webp'),
('QF-NW-A4-BK', 'qf-nw-a4-bk', 'for Screen Printing · NW-A4-BK', 'travel-gear-and-bags', 'alqoud-catalogue', 'for Screen Printing', 'for Screen Printing', 'Supplier model: NW-A4-BK
Catalogue page: 119', NULL, '0', 'assets/supplier/p119-10381.webp'),
('QF-PCH-03', 'qf-pch-03', 'Drawstring Cotton Pouch Bag · PCH-03', 'travel-gear-and-bags', 'alqoud-catalogue', 'Drawstring Cotton Pouch Bag. Can be used as a gift or goodie bag when combining products or even simply to improve the presentation of a single gift or giveaway. Product Size : 150 x 205 mm. Printing Options : Screen Printing, Heat Transfer', 'Drawstring Cotton Pouch Bag. Can be used as a gift or goodie bag when combining products or even simply to improve the presentation of a single gift or giveaway. Product Size : 150 x 205 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: PCH-03
Catalogue page: 120', NULL, '0', 'assets/supplier/p120-10498.webp'),
('QF-PCH-04', 'qf-pch-04', 'Drawstring Cotton Pouch Bag · PCH-04', 'travel-gear-and-bags', 'alqoud-catalogue', 'Drawstring Cotton Pouch Bag. Bag with one side Drawstring and Wooden Beads Design. Can be used as a gift or goodie bag when combining products. Product Size : 190 x 245 mm. Printing Options : Screen Printing, Heat Transfer', 'Drawstring Cotton Pouch Bag. Bag with one side Drawstring and Wooden Beads Design. Can be used as a gift or goodie bag when combining products. Product Size : 190 x 245 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: PCH-04
Catalogue page: 120', NULL, '0', 'assets/supplier/p120-10515.webp'),
('QF-PCH-006-NAT', 'qf-pch-006-nat', '8oz Natural Jute with cotton zipper pouch · PCH-006-NAT', 'travel-gear-and-bags', 'alqoud-catalogue', '8oz Natural Jute with cotton zipper pouch. Lightweight and spacious. Multipurpose, great used as cosmetics, toiletry, medicine or travel pouch. Product Size : 200 x 150 x 60 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', '8oz Natural Jute with cotton zipper pouch. Lightweight and spacious. Multipurpose, great used as cosmetics, toiletry, medicine or travel pouch. Product Size : 200 x 150 x 60 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Supplier model: PCH-006-NAT
Catalogue page: 121', NULL, '0', 'assets/supplier/p121-10563.webp'),
('QF-PCH-007', 'qf-pch-007', 'Jute zipper pouch · PCH-007', 'travel-gear-and-bags', 'alqoud-catalogue', 'Jute zipper pouch. Lightweight and durable. Eco-friendly pouch made from natural jute material. Product Size : 225 x 155 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Jute zipper pouch. Lightweight and durable. Eco-friendly pouch made from natural jute material. Product Size : 225 x 155 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Supplier model: PCH-007
Catalogue page: 121', NULL, '0', 'assets/supplier/p121-10542.webp'),
('QF-PCH-005', 'qf-pch-005', '6oz Cotton Zipper Pouch · PCH-005', 'travel-gear-and-bags', 'alqoud-catalogue', '6oz Cotton Zipper Pouch. Lightweight and Durable. Made from Natural Cotton (cream) and Recyced Cotton (black). Perfect for organizing and storing things. Product Size : 210 x 160 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', '6oz Cotton Zipper Pouch. Lightweight and Durable. Made from Natural Cotton (cream) and Recyced Cotton (black). Perfect for organizing and storing things. Product Size : 210 x 160 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Supplier model: PCH-005
Catalogue page: 121', NULL, '0', 'assets/supplier/p121-10531.webp'),
('QF-PCH-008', 'qf-pch-008', '6oz Cotton pouch with front zipper · PCH-008', 'travel-gear-and-bags', 'alqoud-catalogue', '6oz Cotton pouch with front zipper. Made from Natural Cotton & Recyced Cotton (black). Multipurpose - perfect for organizing or storing small things. Product Size : 210 x 130 x 30 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', '6oz Cotton pouch with front zipper. Made from Natural Cotton & Recyced Cotton (black). Multipurpose - perfect for organizing or storing small things. Product Size : 210 x 130 x 30 mm, Printing Options : Screen Printing, Heat Transfer, DTF Printing', 'Supplier model: PCH-008
Catalogue page: 122', NULL, '0', 'assets/supplier/p122-10622.webp'),
('QF-PCH-01', 'qf-pch-01', 'Cotton canvas pouch with coloured bottom and matching zipper puller · PCH-01', 'travel-gear-and-bags', 'alqoud-catalogue', 'Cotton canvas pouch with coloured bottom and matching zipper puller. Product Size : 210 x 160 x 65 mm. Printing Options : Screen Printing, Heat Transfer', 'Cotton canvas pouch with coloured bottom and matching zipper puller. Product Size : 210 x 160 x 65 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: PCH-01
Catalogue page: 122', NULL, '0', 'assets/supplier/p122-10594.webp'),
('QF-HYG-28', 'qf-hyg-28', 'Zipper Pouch with Transparent Window · HYG-28', 'travel-gear-and-bags', 'alqoud-catalogue', 'Zipper Pouch with Transparent Window. Red pouch made from 600D Polyester material with a clear transparent area on front to have a view on the inside products. Product Size : 210 x 140 mm. Printing Options : Screen Printing, Heat Transfer', 'Zipper Pouch with Transparent Window. Red pouch made from 600D Polyester material with a clear transparent area on front to have a view on the inside products. Product Size : 210 x 140 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: HYG-28
Catalogue page: 122', NULL, '0', 'assets/supplier/p122-10619.webp'),
('QF-GFK-01', 'qf-gfk-01', 'Pencil Pouch · GFK-01', 'travel-gear-and-bags', 'alqoud-catalogue', 'Pencil Pouch. Non-woven pouch material with zipper. Great for single or multi-color printing. Product Size : 150 x 80 mm. Printing Options : Screen Printing, Heat Transfer', 'Pencil Pouch. Non-woven pouch material with zipper. Great for single or multi-color printing. Product Size : 150 x 80 mm. Printing Options : Screen Printing, Heat Transfer', 'Supplier model: GFK-01
Catalogue page: 122', NULL, '0', 'assets/supplier/p122-106070.webp'),
('QF-TM-040', 'qf-tm-040', 'Double-wall stainless steel vacuum bottle · TM-040', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double-wall Stainless Steel Vacuum Bottles with easy-to-carry handles and trendy Matt finish colors Product Size : 95 x 300 mm, Printing Options : Screen Printing, Laser Markings, Sublimation, 360° UV Printing', 'Double-wall Stainless Steel Vacuum Bottles with easy-to-carry handles and trendy Matt finish colors Product Size : 95 x 300 mm, Printing Options : Screen Printing, Laser Markings, Sublimation, 360° UV Printing', 'Supplier model: TM-040
Catalogue page: 124', NULL, '0', 'assets/supplier/p124-10687.webp'),
('QF-TM-041', 'qf-tm-041', 'Double-wall Stainless Steel Vacuum Bottles with easy-to-carry handle · TM-041', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double-wall Stainless Steel Vacuum Bottles with easy-to-carry handle. Matt finish body, Spill proof lid & insulated feature. Product Size : 80 x 300 mm, Printing Options : Screen Printing, Laser Markings, 360° UV Printing', 'Double-wall Stainless Steel Vacuum Bottles with easy-to-carry handle. Matt finish body, Spill proof lid & insulated feature. Product Size : 80 x 300 mm, Printing Options : Screen Printing, Laser Markings, 360° UV Printing', 'Supplier model: TM-041
Catalogue page: 124', NULL, '0', 'assets/supplier/p124-10669.webp'),
('QF-TM-015-BK', 'qf-tm-015-bk', 'Matte black double-wall bottle · TM-015-BK', 'drinkware-and-tableware', 'alqoud-catalogue', 'A Matte black texture double wall stainless steel bottle, Silver twist top lid holds a silicone ring to prevent leakage. Product Size : 80 x 260 mm, Printing Options : Screen Printing, Laser Markings, UV Printing', 'A Matte black texture double wall stainless steel bottle, Silver twist top lid holds a silicone ring to prevent leakage. Product Size : 80 x 260 mm, Printing Options : Screen Printing, Laser Markings, UV Printing', 'Supplier model: TM-015-BK
Catalogue page: 124', NULL, '0', 'assets/supplier/p124-10779.webp'),
('QF-TM-013', 'qf-tm-013', 'Double-wall stainless steel vacuum flask with Bamboo lid and easy-carry handle · TM-013', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double-wall stainless steel vacuum flask with Bamboo lid and easy-carry handle. Product Size : 70 x 255 mm, Printing Options : Screen Printing, Sublimation, 360° UV Printing', 'Double-wall stainless steel vacuum flask with Bamboo lid and easy-carry handle. Product Size : 70 x 255 mm, Printing Options : Screen Printing, Sublimation, 360° UV Printing', 'Supplier model: TM-013
Catalogue page: 125', NULL, '0', 'assets/supplier/p125-10811.webp'),
('QF-TM-017-BK', 'qf-tm-017-bk', 'Double wall stainless steel and bamboo flask · TM-017-BK', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double wall stainless steel and bamboo flask. Black lid with a black handle and a removable tea infuser. Product Size : 75x 285 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Double wall stainless steel and bamboo flask. Black lid with a black handle and a removable tea infuser. Product Size : 75x 285 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Supplier model: TM-017-BK
Catalogue page: 125', NULL, '0', 'assets/supplier/p125-10867.webp'),
('QF-TM-011-BK', 'qf-tm-011-bk', 'Bamboo stainless steel flask · TM-011-BK', 'drinkware-and-tableware', 'alqoud-catalogue', 'Bamboo Flask, Double wall stainless steel flask with black lid with a black handle and a removable tea infuser. Product Size : 65 x 235 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Bamboo Flask, Double wall stainless steel flask with black lid with a black handle and a removable tea infuser. Product Size : 65 x 235 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Supplier model: TM-011-BK
Catalogue page: 125', NULL, '0', 'assets/supplier/p125-10903.webp'),
('QF-TM-012', 'qf-tm-012', 'Bamboo Thermos Flask · TM-012', 'drinkware-and-tableware', 'alqoud-catalogue', 'Bamboo Thermos Flask. Made from bamboo & double wall stainless steel interior. Product Size : 65 x 255 mm, Printing Options : Screen Printing, Laser Engraving. 360° UV Printing', 'Bamboo Thermos Flask. Made from bamboo & double wall stainless steel interior. Product Size : 65 x 255 mm, Printing Options : Screen Printing, Laser Engraving. 360° UV Printing', 'Supplier model: TM-012
Catalogue page: 126', NULL, '0', 'assets/supplier/p126-10927.webp'),
('QF-TM-018', 'qf-tm-018', 'Bamboo Flask with Temperature Display · TM-018', 'drinkware-and-tableware', 'alqoud-catalogue', 'Bamboo Flask with Temperature Display. Thermos flask with filter, Made from bamboo & double wall stainless steel interior. Product Size : 70 x 250 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Bamboo Flask with Temperature Display. Thermos flask with filter, Made from bamboo & double wall stainless steel interior. Product Size : 70 x 250 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Supplier model: TM-018
Catalogue page: 126', NULL, '0', 'assets/supplier/p126-11005.webp'),
('QF-TM-011', 'qf-tm-011', 'Stainless Steel Bamboo Flask · TM-011', 'drinkware-and-tableware', 'alqoud-catalogue', 'Stainless Steel Bamboo Flask. Thermos flask with tea infuser, Made from bamboo & double wall stainless steel interior. Product Size : 63 x 225 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Stainless Steel Bamboo Flask. Thermos flask with tea infuser, Made from bamboo & double wall stainless steel interior. Product Size : 63 x 225 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Supplier model: TM-011
Catalogue page: 126', NULL, '0', 'assets/supplier/p126-10937.webp'),
('QF-TM-034-NAT', 'qf-tm-034-nat', 'Glass Bottle with bamboo lid & Eco-friendly sleeve · TM-034-NAT', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glass Bottle with bamboo lid & Eco-friendly sleeve. Product Size : 95 x 230 mm, Printing Options : Screen Printing, UV Printing, DTF Printing, 360° UV Printing', 'Glass Bottle with bamboo lid & Eco-friendly sleeve. Product Size : 95 x 230 mm, Printing Options : Screen Printing, UV Printing, DTF Printing, 360° UV Printing', 'Supplier model: TM-034-NAT
Catalogue page: 127', NULL, '0', 'assets/supplier/p127-11055.webp'),
('QF-TM-036', 'qf-tm-036', 'Glass bottle with Sadu sleeve · TM-036', 'drinkware-and-tableware', 'alqoud-catalogue', 'Sadu Design Sleeve - Double wall in high borosilicate glass bottle and black lid with tea infuser. Product Size : 70 x 230 mm, Printing Options : Screen Printing', 'Sadu Design Sleeve - Double wall in high borosilicate glass bottle and black lid with tea infuser. Product Size : 70 x 230 mm, Printing Options : Screen Printing', 'Supplier model: TM-036
Catalogue page: 127', NULL, '0', 'assets/supplier/p127-11135.webp'),
('QF-TM-014', 'qf-tm-014', 'Double-wall in high borosilicate glass bottle and bamboo lid with tea infuser · TM-014', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double-wall in high borosilicate glass bottle and bamboo lid with tea infuser. Product Size : 70 x 230 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Double-wall in high borosilicate glass bottle and bamboo lid with tea infuser. Product Size : 70 x 230 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Supplier model: TM-014
Catalogue page: 127', NULL, '0', 'assets/supplier/p127-11061.webp'),
('QF-TM-009', 'qf-tm-009', 'Matte Stainless Steel Travel Bottle · TM-009', 'drinkware-and-tableware', 'alqoud-catalogue', 'Matte Stainless Steel Travel Bottle. Product Size : 70 x 270 mm. Printing Options : Screen Printing, Laser Markings, 360° UV Printing', 'Matte Stainless Steel Travel Bottle. Product Size : 70 x 270 mm. Printing Options : Screen Printing, Laser Markings, 360° UV Printing', 'Supplier model: TM-009
Catalogue page: 128', NULL, '0', 'assets/supplier/p128-11194.webp'),
('QF-144', 'qf-144', 'Glossy Stainless Steel Travel Bottle · 144', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glossy Stainless Steel Travel Bottle. Product Size : 70 x 270 mm. Printing Options : Sublimation, 360° UV Printing', 'Glossy Stainless Steel Travel Bottle. Product Size : 70 x 270 mm. Printing Options : Sublimation, 360° UV Printing', 'Supplier model: 144
Catalogue page: 128', NULL, '0', 'assets/supplier/p128-11184.webp'),
('QF-TM-004-CL', 'qf-tm-004-cl', 'Plastic Transparent Bottle with Stainless Cap & Base · TM-004-CL', 'drinkware-and-tableware', 'alqoud-catalogue', 'Plastic Transparent Bottle with Stainless Cap & Base. Product Size : 70 x 270 mm, Printing Options : Screen Printing, UV Printing, 360° UV Printing', 'Plastic Transparent Bottle with Stainless Cap & Base. Product Size : 70 x 270 mm, Printing Options : Screen Printing, UV Printing, 360° UV Printing', 'Supplier model: TM-004-CL
Catalogue page: 128', NULL, '0', 'assets/supplier/p128-11175.webp'),
('QF-141-W', 'qf-141-w', 'Single-wall Aluminum Bottle, screw cap with practical integrated handle · 141-W', 'drinkware-and-tableware', 'alqoud-catalogue', 'Single-wall Aluminum Bottle, screw cap with practical integrated handle. Perfect for sublimation. Product Size : 75 x 250 mm, Printing Options : Sublimation, 360° UV Printing', 'Single-wall Aluminum Bottle, screw cap with practical integrated handle. Perfect for sublimation. Product Size : 75 x 250 mm, Printing Options : Sublimation, 360° UV Printing', 'Supplier model: 141-W
Catalogue page: 129', NULL, '0', 'assets/supplier/p129-11347.webp'),
('QF-140', 'qf-140', 'Single-wall Sports Bottle, Matte texture aluminum body with carabiner clip · 140', 'drinkware-and-tableware', 'alqoud-catalogue', 'Single-wall Sports Bottle, Matte texture aluminum body with carabiner clip. Product Size : 73 x 260 mm Printing Options : Screen Printing, Sublimation, 360° UV Printing', 'Single-wall Sports Bottle, Matte texture aluminum body with carabiner clip. Product Size : 73 x 260 mm Printing Options : Screen Printing, Sublimation, 360° UV Printing', 'Supplier model: 140
Catalogue page: 129', NULL, '0', 'assets/supplier/p129-11308.webp'),
('QF-TM-032-BM', 'qf-tm-032-bm', 'Bottle in combination of bamboo and glass materials · TM-032-BM', 'drinkware-and-tableware', 'alqoud-catalogue', 'Bottle in combination of bamboo and glass materials. Screw on bamboo lid and an elegant, eco-inspired sleeve. Product Size : 65 x 230 mm. Printing Options : Heat Transfer, Screen Printing, 360° UV Printing', 'Bottle in combination of bamboo and glass materials. Screw on bamboo lid and an elegant, eco-inspired sleeve. Product Size : 65 x 230 mm. Printing Options : Heat Transfer, Screen Printing, 360° UV Printing', 'Supplier model: TM-032-BM
Catalogue page: 130', NULL, '0', 'assets/supplier/p130-11384.webp'),
('QF-TM-008', 'qf-tm-008', 'Glass and stainless steel bottle with softshell Polyester coloured sleeve · TM-008', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glass and stainless steel bottle with softshell Polyester coloured sleeve. Product Size : 65 x 225 mm. Printing Options : Heat Transfer, Screen Printing, 360° UV Printing', 'Glass and stainless steel bottle with softshell Polyester coloured sleeve. Product Size : 65 x 225 mm. Printing Options : Heat Transfer, Screen Printing, 360° UV Printing', 'Supplier model: TM-008
Catalogue page: 130', NULL, '0', 'assets/supplier/p130-11364.webp'),
('QF-TM-033-CL', 'qf-tm-033-cl', 'RPET Sports Bottle with String Handle · TM-033-CL', 'drinkware-and-tableware', 'alqoud-catalogue', 'RPET Sports Bottle with String Handle. Made from Recycled materials. Product Size : 65 x 210 mm, Printing Options : Screen Printing, UV Printing, 360° UV Printing', 'RPET Sports Bottle with String Handle. Made from Recycled materials. Product Size : 65 x 210 mm, Printing Options : Screen Printing, UV Printing, 360° UV Printing', 'Supplier model: TM-033-CL
Catalogue page: 130', NULL, '0', 'assets/supplier/p130-11425.webp'),
('QF-TM-003', 'qf-tm-003', 'A5 memo water bottle · TM-003', 'drinkware-and-tableware', 'alqoud-catalogue', 'A5 Memo water bottles are designed to fit stylishly into handbags, backpacks, laptop bags and more. Slim design to fit easily. Made from AS Plastic. Product Size : 130 x 210 x 32 mm, Printing Options : Screen Printing, UV Printing', 'A5 Memo water bottles are designed to fit stylishly into handbags, backpacks, laptop bags and more. Slim design to fit easily. Made from AS Plastic. Product Size : 130 x 210 x 32 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: TM-003
Catalogue page: 131', NULL, '0', 'assets/supplier/p131-11467.webp'),
('QF-TM-007', 'qf-tm-007', 'Promotional Travel Bottle with Straw · TM-007', 'drinkware-and-tableware', 'alqoud-catalogue', 'Promotional Travel Bottle with Straw. Clear Body with 4 Strips of Silicone Band. Tritan Plastic. Product Size : 75 x 230 mm, Printing Options : Screen Printing, UV Printing', 'Promotional Travel Bottle with Straw. Clear Body with 4 Strips of Silicone Band. Tritan Plastic. Product Size : 75 x 230 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: TM-007
Catalogue page: 131', NULL, '0', 'assets/supplier/p131-11552.webp'),
('QF-TM-002', 'qf-tm-002', 'Bottle with Fruit Infuser · TM-002', 'drinkware-and-tableware', 'alqoud-catalogue', 'Bottle with Fruit Infuser', 'Bottle with Fruit Infuser. Simply pop in your favourite fruits & you’re good to go -so let this be your daily water bottle! Design comes with a foldable handle & nozzle for easy drinking! Product Size : 68 x 245 mm, Printing Options : Screen Printing, 360° UV Printing', 'Supplier model: TM-002
Catalogue page: 131', NULL, '0', 'assets/supplier/p131-11435.webp'),
('QF-TM-005', 'qf-tm-005', 'Double wall Travel Tumbler with Clear lid · TM-005', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double wall Travel Tumbler with Clear lid. Product Size : 75 x 190 mm. Printing Options : Screen Printing, UV Printing, 360° UV Printing', 'Double wall Travel Tumbler with Clear lid. Product Size : 75 x 190 mm. Printing Options : Screen Printing, UV Printing, 360° UV Printing', 'Supplier model: TM-005
Catalogue page: 132', NULL, '0', 'assets/supplier/p132-11720.webp'),
('QF-TM-001', 'qf-tm-001', 'Promotional Travel Tumbler · TM-001', 'drinkware-and-tableware', 'alqoud-catalogue', 'Promotional Travel Tumbler Product Size : 70 x 180 mm. Printing Options : Digital Printing', 'Promotional Travel Tumbler Product Size : 70 x 180 mm. Printing Options : Digital Printing', 'Supplier model: TM-001
Catalogue page: 132', NULL, '0', 'assets/supplier/p132-116420.webp'),
('QF-TM-006', 'qf-tm-006', 'Stainless Steel Travel Tumbler · TM-006', 'drinkware-and-tableware', 'alqoud-catalogue', 'Stainless Steel Travel Tumbler Product Size : 85 x 195 mm. Printing Options : Digital Printing', 'Stainless Steel Travel Tumbler Product Size : 85 x 195 mm. Printing Options : Digital Printing', 'Supplier model: TM-006
Catalogue page: 132', NULL, '0', 'assets/supplier/p132-11745.webp'),
('QF-TM-042', 'qf-tm-042', 'Double-wall vacuum stainless steel insulated tumbler with handle and straw · TM-042', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double-wall vacuum stainless steel insulated tumbler with handle and straw. Product Size : 90 x 240 mm, Printing Options : Screen Printing, Sublimation, 360° UV Printing', 'Double-wall vacuum stainless steel insulated tumbler with handle and straw. Product Size : 90 x 240 mm, Printing Options : Screen Printing, Sublimation, 360° UV Printing', 'Supplier model: TM-042
Catalogue page: 132', NULL, '0', 'assets/supplier/p132-11618.webp'),
('QF-151', 'qf-151', 'Travel Mug made with ceramic material, and a touch of Cork material as base · 151', 'drinkware-and-tableware', 'alqoud-catalogue', 'Travel Mug made with ceramic material, and a touch of Cork material as base. Spill proof Clear lid. Product Size : 88 x 110 mm, Printing Options : Screen Printing, Sublimation', 'Travel Mug made with ceramic material, and a touch of Cork material as base. Spill proof Clear lid. Product Size : 88 x 110 mm, Printing Options : Screen Printing, Sublimation', 'Supplier model: 151
Catalogue page: 133', NULL, '0', 'assets/supplier/p133-11860.webp'),
('QF-TM-016', 'qf-tm-016', 'Stainless Steel double-wall body, and a touch of bamboo material · TM-016', 'drinkware-and-tableware', 'alqoud-catalogue', 'Stainless Steel double-wall body, and a touch of bamboo material. Spill proof Transparent PVC lid. Product Size : 85 x 185 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Stainless Steel double-wall body, and a touch of bamboo material. Spill proof Transparent PVC lid. Product Size : 85 x 185 mm, Printing Options : Screen Printing, Laser Engraving, 360° UV Printing', 'Supplier model: TM-016
Catalogue page: 133', NULL, '0', 'assets/supplier/p133-11828.webp'),
('QF-TM-010', 'qf-tm-010', 'Stainless Steel double wall body, and a touch of Cork material as base · TM-010', 'drinkware-and-tableware', 'alqoud-catalogue', 'Stainless Steel double wall body, and a touch of Cork material as base. Spill proof Transparent PVC lid. Product Size : 80 x 175 mm, Printing Options : Screen Printing (black), Sublimation (white), 360° UV Printing', 'Stainless Steel double wall body, and a touch of Cork material as base. Spill proof Transparent PVC lid. Product Size : 80 x 175 mm, Printing Options : Screen Printing (black), Sublimation (white), 360° UV Printing', 'Supplier model: TM-010
Catalogue page: 133', NULL, '0', 'assets/supplier/p133-11843.webp'),
('QF-TM-024-BM', 'qf-tm-024-bm', 'Travel Mug made with ceramic material, and a touch of Bamboo material on the lid and handle · TM-024-BM', 'drinkware-and-tableware', 'alqoud-catalogue', 'Travel Mug made with ceramic material, and a touch of Bamboo material on the lid and handle. Product Size : 80 x 110 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Travel Mug made with ceramic material, and a touch of Bamboo material on the lid and handle. Product Size : 80 x 110 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: TM-024-BM
Catalogue page: 134', NULL, '0', 'assets/supplier/p134-11889.webp'),
('QF-TM-030', 'qf-tm-030', 'Double-walled borosilicate glass travel cup with bamboo lid · TM-030', 'drinkware-and-tableware', 'alqoud-catalogue', 'Double-walled borosilicate glass travel cup with bamboo lid', 'Double-walled borosilicate glass travel cup with bamboo lid. Capacity up to 320 ml, Ideal for cold or hot liquids, Lid with silicone insulation that facilitates the transport of the glass avoiding splashes. Microwave & dishwasher safe, when lid is removed. Product Size : 88 × 130 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving. - Lid Area', 'Supplier model: TM-030
Catalogue page: 134', NULL, '0', 'assets/supplier/p134-11899.webp'),
('QF-TM-031', 'qf-tm-031', 'Travel Cup is made from borosilicate glass, offering exceptional resistance & durability · TM-031', 'drinkware-and-tableware', 'alqoud-catalogue', 'Travel Cup is made from borosilicate glass, offering exceptional resistance & durability', 'Travel Cup is made from borosilicate glass, offering exceptional resistance & durability. Also includes a lid and spoon with each mug, made from polished bamboo, presented in cardboard box. Product Size : 100 x 117 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving. - Lid Area', 'Supplier model: TM-031
Catalogue page: 134', NULL, '0', 'assets/supplier/p134-11905.webp'),
('QF-TM-020', 'qf-tm-020', 'Wheat Straw Cup with Silicone lid and band · TM-020', 'drinkware-and-tableware', 'alqoud-catalogue', 'Wheat Straw Cup with Silicone lid and band. Product Size : 95 x 115 mm. Printing Options : Screen Printing', 'Wheat Straw Cup with Silicone lid and band. Product Size : 95 x 115 mm. Printing Options : Screen Printing', 'Supplier model: TM-020
Catalogue page: 135', NULL, '0', 'assets/supplier/p135-12019.webp'),
('QF-TM-021', 'qf-tm-021', 'Bamboo Fiber Cup with Silicone lid and band · TM-021', 'drinkware-and-tableware', 'alqoud-catalogue', 'Bamboo Fiber Cup with Silicone lid and band. Product Size : 95 x 115 mm, Printing Options : Screen Printing', 'Bamboo Fiber Cup with Silicone lid and band. Product Size : 95 x 115 mm, Printing Options : Screen Printing', 'Supplier model: TM-021
Catalogue page: 135', NULL, '0', 'assets/supplier/p135-12019.webp'),
('QF-TM-035-FRS', 'qf-tm-035-frs', 'Frosted Glass with Straw & Bamboo Lid · TM-035-FRS', 'drinkware-and-tableware', 'alqoud-catalogue', 'Frosted Glass with Straw & Bamboo Lid', 'Frosted Glass with Straw & Bamboo Lid. Our glass is made of high borosilicate material and resistant to high and low temperatures. The eco-friendly lid is completely BPA-free; silica gasket seals to achieve maximum spill-proof capability. The splash-proof sliding cover. Product Size : 75 x 140 mm. Printing Options : Sublimation, Screen Printing', 'Supplier model: TM-035-FRS
Catalogue page: 135', NULL, '0', 'assets/supplier/p135-11934.webp'),
('QF-TM-023-BM', 'qf-tm-023-bm', 'Travel Cup · TM-023-BM', 'drinkware-and-tableware', 'alqoud-catalogue', 'Travel Cup', 'Travel Cup. Single wall tumbler in 65% PLA corn and 35% wheat straw with bamboo lid and cork grip. It is made from fermented plant starch which is free of toxics. Product Size : 85 x 130 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving. - Lid Area', 'Supplier model: TM-023-BM
Catalogue page: 135', NULL, '0', 'assets/supplier/p135-12013.webp'),
('QF-167-BK-M', 'qf-167-bk-m', 'Matte Black Color changing mugs, look simple enough at first glance · 167-BK-M', 'drinkware-and-tableware', 'alqoud-catalogue', 'Matte Black Color changing mugs, look simple enough at first glance', 'Matte Black Color changing mugs, look simple enough at first glance. But pouring any hot drink into the heat sensitive glossy black ceramic mug reveals a special surprise. Product Size : 80 x 95 mm. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 167-BK-M
Catalogue page: 137', NULL, '0', 'assets/supplier/p137-12043.webp'),
('QF-147-D', 'qf-147-d', 'White ceramic mug with glossy finish for sublimation printing · 147-D', 'drinkware-and-tableware', 'alqoud-catalogue', 'White ceramic mug with glossy finish for sublimation printing. Product Size : 80 x 95 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'White ceramic mug with glossy finish for sublimation printing. Product Size : 80 x 95 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 147-D
Catalogue page: 137', NULL, '0', 'assets/supplier/p137-12060.webp'),
('QF-MU-CE147B-WHT', 'qf-mu-ce147b-wht', 'White Sublimation Ceramic Mugs with white window-type carton packing box · MU-CE147B-WHT', 'drinkware-and-tableware', 'alqoud-catalogue', 'White Sublimation Ceramic Mugs with white window-type carton packing box. Product Size : 80 x 95 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'White Sublimation Ceramic Mugs with white window-type carton packing box. Product Size : 80 x 95 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: MU-CE147B-WHT
Catalogue page: 137', NULL, '0', 'assets/supplier/p137-12077.webp'),
('QF-148', 'qf-148', 'White Glossy Finish Sublimation Ceramic Mug · 148', 'drinkware-and-tableware', 'alqoud-catalogue', 'White Glossy Finish Sublimation Ceramic Mug. Product Size : 85 x 115 mm. Capacity : 440 ml - 15 oz. Printing Options : Sublimation', 'White Glossy Finish Sublimation Ceramic Mug. Product Size : 85 x 115 mm. Capacity : 440 ml - 15 oz. Printing Options : Sublimation', 'Supplier model: 148
Catalogue page: 137', NULL, '0', 'assets/supplier/p137-12051.webp'),
('QF-175-S', 'qf-175-s', 'Glossy Finish Silver Sublimation Ceramic Mug · 175-S', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glossy Finish Silver Sublimation Ceramic Mug Product Size : 80 x 98 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Glossy Finish Silver Sublimation Ceramic Mug Product Size : 80 x 98 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 175-S
Catalogue page: 138', NULL, '0', 'assets/supplier/p138-12090.webp'),
('QF-175-G', 'qf-175-g', 'Glossy Finish Gold Sublimation Ceramic Mug · 175-G', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glossy Finish Gold Sublimation Ceramic Mug Product Size : 80 x 98 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Glossy Finish Gold Sublimation Ceramic Mug Product Size : 80 x 98 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 175-G
Catalogue page: 138', NULL, '0', 'assets/supplier/p138-12096.webp'),
('QF-172', 'qf-172', 'Glossy Finish Black Sublimation Ceramic Mug with White Printable Area · 172', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glossy Finish Black Sublimation Ceramic Mug with White Printable Area. Product Size : 80 x 98 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Glossy Finish Black Sublimation Ceramic Mug with White Printable Area. Product Size : 80 x 98 mm Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 172
Catalogue page: 138', NULL, '0', 'assets/supplier/p138-12102.webp'),
('QF-191', 'qf-191', 'Ceramic Mug with a Heart-shaped Handle · 191', 'drinkware-and-tableware', 'alqoud-catalogue', 'Ceramic Mug with a Heart-shaped Handle. White mug with glossy finish, Delivered in set of two mugs. Perfect gift for couples in love. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Ceramic Mug with a Heart-shaped Handle. White mug with glossy finish, Delivered in set of two mugs. Perfect gift for couples in love. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 191
Catalogue page: 138', NULL, '0', 'assets/supplier/p138-12108.webp'),
('QF-170', 'qf-170', 'Two-Tone Ceramic Mug with Spoon · 170', 'drinkware-and-tableware', 'alqoud-catalogue', 'Two-Tone Ceramic Mug with Spoon Product Size : 80 x 102 mm. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Two-Tone Ceramic Mug with Spoon Product Size : 80 x 102 mm. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 170
Catalogue page: 139', NULL, '0', 'assets/supplier/p139-12256.webp'),
('QF-168', 'qf-168', 'Two-Tone Ceramic Mug · 168', 'drinkware-and-tableware', 'alqoud-catalogue', 'Two-Tone Ceramic Mug Product Size : 85 x 125 mm. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Two-Tone Ceramic Mug Product Size : 85 x 125 mm. Capacity : 325 ml - 11 oz. Printing Options : Sublimation', 'Supplier model: 168
Catalogue page: 139', NULL, '0', 'assets/supplier/p139-12232.webp'),
('QF-146N', 'qf-146n', 'Heart-handle ceramic mug · 146N', 'drinkware-and-tableware', 'alqoud-catalogue', 'Ceramic mug with a heart shaped handle & matching color of silicone cap to avoid leaks & non-slip silicone base. Product Size : 85 x 125 mm, Printing Options : Sublimation', 'Ceramic mug with a heart shaped handle & matching color of silicone cap to avoid leaks & non-slip silicone base. Product Size : 85 x 125 mm, Printing Options : Sublimation', 'Supplier model: 146N
Catalogue page: 139', NULL, '0', 'assets/supplier/p139-12203.webp'),
('QF-180', 'qf-180', 'Ceramic Tea Cup with Saucer & spoon · 180', 'drinkware-and-tableware', 'alqoud-catalogue', 'Ceramic Tea Cup with Saucer & spoon. Product Size : 50 x 80 mm. Capacity : 120 ml - 4 oz. Printing Options : Sublimation', 'Ceramic Tea Cup with Saucer & spoon. Product Size : 50 x 80 mm. Capacity : 120 ml - 4 oz. Printing Options : Sublimation', 'Supplier model: 180
Catalogue page: 140', NULL, '0', 'assets/supplier/p140-12283.webp'),
('QF-154', 'qf-154', 'Ceramic Tea Cup · 154', 'drinkware-and-tableware', 'alqoud-catalogue', 'Ceramic Tea Cup Product Size : 50 x 80 mm. Capacity : 180 ml - 6 oz. Printing Options : Sublimation', 'Ceramic Tea Cup Product Size : 50 x 80 mm. Capacity : 180 ml - 6 oz. Printing Options : Sublimation', 'Supplier model: 154
Catalogue page: 140', NULL, '0', 'assets/supplier/p140-12283.webp'),
('QF-MU-CE187-WHT', 'qf-mu-ce187-wht', 'Ceramic Tea Cup with Saucer Cup Size · MU-CE187-WHT', 'drinkware-and-tableware', 'alqoud-catalogue', 'Ceramic Tea Cup with Saucer Cup Size : 85 x 50 x 60 mm. Saucer Size : 105 x 15 mm. Capacity : 100 oz. Weight : 200 grams. Printing Options : Sublimation, DTF Printing', 'Ceramic Tea Cup with Saucer Cup Size : 85 x 50 x 60 mm. Saucer Size : 105 x 15 mm. Capacity : 100 oz. Weight : 200 grams. Printing Options : Sublimation, DTF Printing', 'Supplier model: MU-CE187-WHT
Catalogue page: 140', NULL, '0', 'assets/supplier/p140-12278.webp'),
('QF-MU-CE188-WHT', 'qf-mu-ce188-wht', 'Ceramic Tea Cup with Saucer Cup Size · MU-CE188-WHT', 'drinkware-and-tableware', 'alqoud-catalogue', 'Ceramic Tea Cup with Saucer Cup Size : 80 x 45 x 55 mm. Saucer Size : 110 x 17 mm. Capacity : 77 oz. Weight : 244 grams. Printing Options : Sublimation, DTF Printing', 'Ceramic Tea Cup with Saucer Cup Size : 80 x 45 x 55 mm. Saucer Size : 110 x 17 mm. Capacity : 77 oz. Weight : 244 grams. Printing Options : Sublimation, DTF Printing', 'Supplier model: MU-CE188-WHT
Catalogue page: 140', NULL, '0', 'assets/supplier/p140-12268.webp'),
('QF-TM-050-BK', 'qf-tm-050-bk', 'Stainless Steel Arabic Coffee Cup · TM-050-BK', 'drinkware-and-tableware', 'alqoud-catalogue', 'Stainless Steel Arabic Coffee Cup. Lightweight and easy to carry. Product Size : 65 x 45 mm. Printing Options : Laser Markings', 'Stainless Steel Arabic Coffee Cup. Lightweight and easy to carry. Product Size : 65 x 45 mm. Printing Options : Laser Markings', 'Supplier model: TM-050-BK
Catalogue page: 141', NULL, '0', 'assets/supplier/p141-1233001.webp'),
('QF-182', 'qf-182', 'Conical Short Glass with Gold rims · 182', 'drinkware-and-tableware', 'alqoud-catalogue', 'Conical Short Glass with Gold rims. Product Size : 45 x 60 mm. Capacity : 44 ml - 1.5 oz. Printing Options : Sublimation', 'Conical Short Glass with Gold rims. Product Size : 45 x 60 mm. Capacity : 44 ml - 1.5 oz. Printing Options : Sublimation', 'Supplier model: 182
Catalogue page: 141', NULL, '0', 'assets/supplier/p141-12336.webp'),
('QF-149', 'qf-149', 'White Glossy Ceramic Beer Mug · 149', 'drinkware-and-tableware', 'alqoud-catalogue', 'White Glossy Ceramic Beer Mug Product Size : 78 x 160 mm. Capacity : 590 ml - 20 oz. Printing Options : Sublimation', 'White Glossy Ceramic Beer Mug Product Size : 78 x 160 mm. Capacity : 590 ml - 20 oz. Printing Options : Sublimation', 'Supplier model: 149
Catalogue page: 141', NULL, '0', 'assets/supplier/p141-12390.webp'),
('QF-155', 'qf-155', 'Glossy Finish Sublimation Ceramic Mug · 155', 'drinkware-and-tableware', 'alqoud-catalogue', 'Glossy Finish Sublimation Ceramic Mug Product Size : 70 x 105 mm. Capacity : 295 ml - 10 oz. Printing Options : Sublimation', 'Glossy Finish Sublimation Ceramic Mug Product Size : 70 x 105 mm. Capacity : 295 ml - 10 oz. Printing Options : Sublimation', 'Supplier model: 155
Catalogue page: 141', NULL, '0', 'assets/supplier/p141-12378.webp'),
('QF-169', 'qf-169', 'Curve Edges White Glossy Ceramic Mug · 169', 'drinkware-and-tableware', 'alqoud-catalogue', 'Curve Edges White Glossy Ceramic Mug Product Size : 70 x 105 mm. Capacity : 295 ml - 10 oz. Printing Options : Sublimation', 'Curve Edges White Glossy Ceramic Mug Product Size : 70 x 105 mm. Capacity : 295 ml - 10 oz. Printing Options : Sublimation', 'Supplier model: 169
Catalogue page: 141', NULL, '0', 'assets/supplier/p141-12384.webp'),
('QF-COA-01', 'qf-coa-01', 'Black Slate Coaster · COA-01', 'drinkware-and-tableware', 'alqoud-catalogue', 'Black Slate Coaster. made from natural stone material. This coaster make an impressive gift. Product Size : 100 x 100 mm. Printing Options : Laser Engraving, Screen Printing', 'Black Slate Coaster. made from natural stone material. This coaster make an impressive gift. Product Size : 100 x 100 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: COA-01
Catalogue page: 142', NULL, '0', 'assets/supplier/p142-12445.webp'),
('QF-COA-02', 'qf-coa-02', 'Cork Coaster · COA-02', 'drinkware-and-tableware', 'alqoud-catalogue', 'Cork Coaster. Durable and practical. Perfect for daily use and as tableware decoration. Product Size : 100 mm (dia). 5mm thickness. Printing Options : Screen Printing', 'Cork Coaster. Durable and practical. Perfect for daily use and as tableware decoration. Product Size : 100 mm (dia). 5mm thickness. Printing Options : Screen Printing', 'Supplier model: COA-02
Catalogue page: 142', NULL, '0', 'assets/supplier/p142-12439.webp'),
('QF-COA-03', 'qf-coa-03', 'Set of 4 coasters made of bamboo · COA-03', 'drinkware-and-tableware', 'alqoud-catalogue', 'Set of 4 coasters made of bamboo. Presented in a bamboo holder. Product Size : 110 x 35 x 110 mm. Printing Options : Laser Engraving, Screen Printing', 'Set of 4 coasters made of bamboo. Presented in a bamboo holder. Product Size : 110 x 35 x 110 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: COA-03
Catalogue page: 143', NULL, '0', 'assets/supplier/p143-12456.webp'),
('QF-224', 'qf-224', 'Square shaped with rounded corners · 224', 'drinkware-and-tableware', 'alqoud-catalogue', 'Square shaped with rounded corners. Made from Hardboard material. Product Size : 100 x 100 mm. Printing Options : Sublimation', 'Square shaped with rounded corners. Made from Hardboard material. Product Size : 100 x 100 mm. Printing Options : Sublimation', 'Supplier model: 224
Catalogue page: 143', NULL, '0', 'assets/supplier/p143-12462.webp'),
('QF-219-F', 'qf-219-f', 'Square Glass Tea Coaster · 219-F', 'drinkware-and-tableware', 'alqoud-catalogue', 'Square Glass Tea Coaster Product Size : 100 x 100 mm. Printing Options : Sublimation', 'Square Glass Tea Coaster Product Size : 100 x 100 mm. Printing Options : Sublimation', 'Supplier model: 219-F
Catalogue page: 143', NULL, '0', 'assets/supplier/p143-12479.webp'),
('QF-220-F', 'qf-220-f', 'Round Glass Tea Coaster · 220-F', 'drinkware-and-tableware', 'alqoud-catalogue', 'Round Glass Tea Coaster Product Size : 100 x 100 mm. Printing Options : Sublimation', 'Round Glass Tea Coaster Product Size : 100 x 100 mm. Printing Options : Sublimation', 'Supplier model: 220-F
Catalogue page: 143', NULL, '0', 'assets/supplier/p143-12501.webp'),
('QF-LUN-GLB', 'qf-lun-glb', 'Lunchbox in glass with bamboo lid and silicone band · LUN-GLB', 'drinkware-and-tableware', 'alqoud-catalogue', 'Lunchbox in glass with bamboo lid and silicone band. Product Size : 200 x 150 x 60 mm. 900 ml Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Lunchbox in glass with bamboo lid and silicone band. Product Size : 200 x 150 x 60 mm. 900 ml Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Supplier model: LUN-GLB
Catalogue page: 145', NULL, '0', 'assets/supplier/p145-12541.webp'),
('QF-LUN-SSB', 'qf-lun-ssb', 'Promotional Lunch Box · LUN-SSB', 'drinkware-and-tableware', 'alqoud-catalogue', 'Promotional Lunch Box. The lunch box is made of robust stainless steel & bamboo. Product Size : 166 x 130 x 60 mm. 1000 ml Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Promotional Lunch Box. The lunch box is made of robust stainless steel & bamboo. Product Size : 166 x 130 x 60 mm. 1000 ml Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Supplier model: LUN-SSB
Catalogue page: 145', NULL, '0', 'assets/supplier/p145-12554.webp'),
('QF-LUN-WS', 'qf-lun-ws', 'Lunch box made from a combination of wheat straw & PP material · LUN-WS', 'drinkware-and-tableware', 'alqoud-catalogue', 'Lunch box made from a combination of wheat straw & PP material', 'Lunch box made from a combination of wheat straw & PP material. BPA free material, suitable for dishwasher, microwave oven and freezer. Includes an band with a fork and a knife. Product Size : 165 x 120 x 55 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: LUN-WS
Catalogue page: 146', NULL, '0', 'assets/supplier/p146-12577.webp'),
('QF-KFS-WS', 'qf-kfs-ws', 'Cutlery Set · KFS-WS', 'drinkware-and-tableware', 'alqoud-catalogue', 'Cutlery Set', 'Cutlery Set. A compact and convenient alternative to single-use plastic cutlery. Make a natural choice with our Wheat Straw Cutlery Set consisting of a knife, spoon and fork packed in a convenient wheat straw box. Product Size : 200 x 20 x 55 mm. Printing Options : Screen Printing, UV Printing', 'Supplier model: KFS-WS
Catalogue page: 146', NULL, '0', 'assets/supplier/p146-12584.webp'),
('QF-LUN-WSB', 'qf-lun-wsb', 'Eco-friendly lunchbox made of 50% PP and 50% wheat straw · LUN-WSB', 'drinkware-and-tableware', 'alqoud-catalogue', 'Eco-friendly lunchbox made of 50% PP and 50% wheat straw. With a matching bamboo lid and elastic closure strap. Product Size : 185 x 105 x 105 mm. Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Eco-friendly lunchbox made of 50% PP and 50% wheat straw. With a matching bamboo lid and elastic closure strap. Product Size : 185 x 105 x 105 mm. Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: LUN-WSB
Catalogue page: 146', NULL, '0', 'assets/supplier/p146-12597.webp');
INSERT INTO incoming_products VALUES
('QF-KH-9-BM', 'qf-kh-9-bm', 'Round Bamboo and Metal Keychain · KH-9-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Round Bamboo and Metal Keychain. Product Size : 38 x 75 x 4 mm. Printing Options : Screen Printing, Laser Engraving, Laser Markings', 'Round Bamboo and Metal Keychain. Product Size : 38 x 75 x 4 mm. Printing Options : Screen Printing, Laser Engraving, Laser Markings', 'Supplier model: KH-9-BM
Catalogue page: 148', NULL, '0', 'assets/supplier/p148-12668.webp'),
('QF-KH-10-BM', 'qf-kh-10-bm', 'Rectangular Bamboo and Metal Keychain · KH-10-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Bamboo and Metal Keychain. Product Size : 23 x 83 x 6 mm. Printing Options : Screen Printing, Laser Engraving, Laser Markings', 'Rectangular Bamboo and Metal Keychain. Product Size : 23 x 83 x 6 mm. Printing Options : Screen Printing, Laser Engraving, Laser Markings', 'Supplier model: KH-10-BM
Catalogue page: 148', NULL, '0', 'assets/supplier/p148-12686.webp'),
('QF-KH-11-BM', 'qf-kh-11-bm', 'House Shaped Bamboo and Metal Keychain · KH-11-BM', 'promotional-giveaways', 'alqoud-catalogue', 'House Shaped Bamboo and Metal Keychain. Product Size : 40 x 70 x 2 mm. Printing Options : Laser Engraving, Laser Markings', 'House Shaped Bamboo and Metal Keychain. Product Size : 40 x 70 x 2 mm. Printing Options : Laser Engraving, Laser Markings', 'Supplier model: KH-11-BM
Catalogue page: 148', NULL, '0', 'assets/supplier/p148-12703.webp'),
('QF-KH-12-CO', 'qf-kh-12-co', 'Cork PU Keychain · KH-12-CO', 'promotional-giveaways', 'alqoud-catalogue', 'Cork PU Keychain. Product Size : 38 x 93 x 2 mm. Printing Options : Screen Printing', 'Cork PU Keychain. Product Size : 38 x 93 x 2 mm. Printing Options : Screen Printing', 'Supplier model: KH-12-CO
Catalogue page: 148', NULL, '0', 'assets/supplier/p148-12645.webp'),
('QF-KH-13-BM', 'qf-kh-13-bm', 'Bamboo and Metal Keychain · KH-13-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Bamboo and Metal Keychain. Product Size : 32 x 85 x 3.5 mm Printing Options : Screen Printing, Laser Engraving', 'Bamboo and Metal Keychain. Product Size : 32 x 85 x 3.5 mm Printing Options : Screen Printing, Laser Engraving', 'Supplier model: KH-13-BM
Catalogue page: 148', NULL, '0', 'assets/supplier/p148-12712.webp'),
('QF-KH-2', 'qf-kh-2', 'Metal with Strap Keychain · KH-2', 'promotional-giveaways', 'alqoud-catalogue', 'Metal with Strap Keychain. 2 side printing area. Product Size : 55 x 20 mm. Printing Options : Laser Markings', 'Metal with Strap Keychain. 2 side printing area. Product Size : 55 x 20 mm. Printing Options : Laser Markings', 'Supplier model: KH-2
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-127340.webp'),
('QF-KH-3', 'qf-kh-3', 'Long Metal Keychain · KH-3', 'promotional-giveaways', 'alqoud-catalogue', 'Long Metal Keychain. 2 side printing area. Product Size : 55 x 15 mm. Printing Options : Laser Markings', 'Long Metal Keychain. 2 side printing area. Product Size : 55 x 15 mm. Printing Options : Laser Markings', 'Supplier model: KH-3
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-12728.webp'),
('QF-KH-3-BK', 'qf-kh-3-bk', 'Long Black Metal Keychain · KH-3-BK', 'promotional-giveaways', 'alqoud-catalogue', 'Long Black Metal Keychain. 2 side printing area. Product Size : 55 x 15 mm. Printing Options : Laser Markings', 'Long Black Metal Keychain. 2 side printing area. Product Size : 55 x 15 mm. Printing Options : Laser Markings', 'Supplier model: KH-3-BK
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-12740.webp'),
('QF-22-BK', 'qf-22-bk', 'Round Shaped Metal Keychain · 22-BK', 'promotional-giveaways', 'alqoud-catalogue', 'Round Shaped Metal Keychain. 1 side printing area. Product Size : 45 x 40 mm. Printing Options : Laser Markings', 'Round Shaped Metal Keychain. 1 side printing area. Product Size : 45 x 40 mm. Printing Options : Laser Markings', 'Supplier model: 22-BK
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-127460.webp'),
('QF-23-BK', 'qf-23-bk', 'Rectangular Shaped Metal Keychain · 23-BK', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Shaped Metal Keychain. 1 side printing area. Product Size : 50 x 32 mm. Printing Options : Laser Markings', 'Rectangular Shaped Metal Keychain. 1 side printing area. Product Size : 50 x 32 mm. Printing Options : Laser Markings', 'Supplier model: 23-BK
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-127580.webp'),
('QF-25-BK', 'qf-25-bk', 'Rectangular Oval Shaped Metal Keychain · 25-BK', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Oval Shaped Metal Keychain. 1 side printing area. Product Size : 55 x 25 mm. Printing Options : Laser Markings', 'Rectangular Oval Shaped Metal Keychain. 1 side printing area. Product Size : 55 x 25 mm. Printing Options : Laser Markings', 'Supplier model: 25-BK
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-127520.webp'),
('QF-KH-7-BM', 'qf-kh-7-bm', 'Round Metal Keychain with Bamboo · KH-7-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Round Metal Keychain with Bamboo Product Size : 40 x 75 x 4 mm. Printing Options : Laser Engraving, Screen Printing', 'Round Metal Keychain with Bamboo Product Size : 40 x 75 x 4 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: KH-7-BM
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-12718.webp'),
('QF-KH-8-BM', 'qf-kh-8-bm', 'Rectangular Metal Keychain with Bamboo · KH-8-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Metal Keychain with Bamboo Product Size : 32 x 76 x 4 mm. Printing Options : Laser Engraving, Screen Printing', 'Rectangular Metal Keychain with Bamboo Product Size : 32 x 76 x 4 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: KH-8-BM
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-12760.webp'),
('QF-KH-6', 'qf-kh-6', 'Round Wooden Keychain with Metal Ring 2 side printing area · KH-6', 'promotional-giveaways', 'alqoud-catalogue', 'Round Wooden Keychain with Metal Ring 2 side printing area. Product Size : 80 x 44 x 9 mm. Printing Options : Laser Engraving, Screen Printing', 'Round Wooden Keychain with Metal Ring 2 side printing area. Product Size : 80 x 44 x 9 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: KH-6
Catalogue page: 149', NULL, '0', 'assets/supplier/p149-12765.webp'),
('QF-20', 'qf-20', 'Oval Shaped Metal Keychain · 20', 'promotional-giveaways', 'alqoud-catalogue', 'Oval Shaped Metal Keychain. 1 side printing area. Product Size : 50 x 28 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Oval Shaped Metal Keychain. 1 side printing area. Product Size : 50 x 28 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 20
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-127920.webp'),
('QF-24', 'qf-24', 'Square Shaped Metal Keychain · 24', 'promotional-giveaways', 'alqoud-catalogue', 'Square Shaped Metal Keychain. 1 side printing area. Product Size : 30 x 38 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Square Shaped Metal Keychain. 1 side printing area. Product Size : 30 x 38 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 24
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-127800.webp'),
('QF-26', 'qf-26', 'Oval Shaped Metal Keychain · 26', 'promotional-giveaways', 'alqoud-catalogue', 'Oval Shaped Metal Keychain. 1 side printing area. Product Size : 55 x 27 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Oval Shaped Metal Keychain. 1 side printing area. Product Size : 55 x 27 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 26
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-127860.webp'),
('QF-22', 'qf-22', 'Round Shaped Metal Keychain · 22', 'promotional-giveaways', 'alqoud-catalogue', 'Round Shaped Metal Keychain. 1 side printing area. Product Size : 45 x 40 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Round Shaped Metal Keychain. 1 side printing area. Product Size : 45 x 40 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 22
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-128010.webp'),
('QF-23', 'qf-23', 'Rectangular Shaped Metal Keychain · 23', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Shaped Metal Keychain. 1 side printing area. Product Size : 50 x 32 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Rectangular Shaped Metal Keychain. 1 side printing area. Product Size : 50 x 32 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 23
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-128120.webp'),
('QF-25', 'qf-25', 'Rectangular Oval Shaped Metal Keychain · 25', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Oval Shaped Metal Keychain. 1 side printing area. Product Size : 55 x 25 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Rectangular Oval Shaped Metal Keychain. 1 side printing area. Product Size : 55 x 25 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 25
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-128070.webp'),
('QF-27', 'qf-27', 'Round Shaped Metal Keychain · 27', 'promotional-giveaways', 'alqoud-catalogue', 'Round Shaped Metal Keychain. 2 side printing area. Product Size : 40 x 30 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Round Shaped Metal Keychain. 2 side printing area. Product Size : 40 x 30 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 27
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-128290.webp'),
('QF-28', 'qf-28', 'Oval Shaped Metal Keychain · 28', 'promotional-giveaways', 'alqoud-catalogue', 'Oval Shaped Metal Keychain. 2 side printing area. Product Size : 44 x 24 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Oval Shaped Metal Keychain. 2 side printing area. Product Size : 44 x 24 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 28
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-128240.webp'),
('QF-29', 'qf-29', 'Rectangular Shaped Metal Keychain · 29', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Shaped Metal Keychain. 2 side printing area. Product Size : 53 x 28 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Rectangular Shaped Metal Keychain. 2 side printing area. Product Size : 53 x 28 mm. Printing Options : Laser Markings, Digital Printing with Epoxy', 'Supplier model: 29
Catalogue page: 150', NULL, '0', 'assets/supplier/p150-128180.webp'),
('QF-HYG-23', 'qf-hyg-23', 'Touch-Free Keychain · HYG-23', 'promotional-giveaways', 'alqoud-catalogue', 'Touch-Free Keychain. Avoid direct contact with high-touch surfaces like public doors, store checkouts and shared buttons. Product Size : 67 x 30 x 5 mm. Printing Options : Laser Markings', 'Touch-Free Keychain. Avoid direct contact with high-touch surfaces like public doors, store checkouts and shared buttons. Product Size : 67 x 30 x 5 mm. Printing Options : Laser Markings', 'Supplier model: HYG-23
Catalogue page: 151', NULL, '0', 'assets/supplier/p151-12838.webp'),
('QF-35', 'qf-35', 'Metal Keychain with Colored Strap · 35', 'promotional-giveaways', 'alqoud-catalogue', 'Metal Keychain with Colored Strap. Product Size : 60 x 28 mm. Printing Options : Digital Printing with Epoxy', 'Metal Keychain with Colored Strap. Product Size : 60 x 28 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 35
Catalogue page: 151', NULL, '0', 'assets/supplier/p151-12877.webp'),
('QF-KH-1', 'qf-kh-1', 'Rectangular Metal Keychain with Leather Strap · KH-1', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Metal Keychain with Leather Strap. Product Size : 90 x 20 mm. Printing Options : Laser Markings', 'Rectangular Metal Keychain with Leather Strap. Product Size : 90 x 20 mm. Printing Options : Laser Markings', 'Supplier model: KH-1
Catalogue page: 151', NULL, '0', 'assets/supplier/p151-12939.webp'),
('QF-KH-4', 'qf-kh-4', 'Rectangular Plate Keychain · KH-4', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Plate Keychain. Product Size : 29 x 40 x 4 mm. Printing Options : Laser Markings', 'Rectangular Plate Keychain. Product Size : 29 x 40 x 4 mm. Printing Options : Laser Markings', 'Supplier model: KH-4
Catalogue page: 151', NULL, '0', 'assets/supplier/p151-129330.webp'),
('QF-PILL-B1', 'qf-pill-b1', 'Promotional Pill Box · PILL-B1', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional Pill Box. A multi-compartment white plastic box with a easy slide open, compliance aid for storing doses of medications. Product Size : 90 x 55 mm. Printing Options : UV Printing', 'Promotional Pill Box. A multi-compartment white plastic box with a easy slide open, compliance aid for storing doses of medications. Product Size : 90 x 55 mm. Printing Options : UV Printing', 'Supplier model: PILL-B1
Catalogue page: 152', NULL, '0', 'assets/supplier/p152-12984.webp'),
('QF-LTR-W', 'qf-ltr-w', 'Promotional Lighter · LTR-W', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional Lighter. Portable device used to create a flame, and to ignite a variety of materials, such as cigars, candles or more. Product Size : 24 x 80 mm. Printing Options : UV Printing', 'Promotional Lighter. Portable device used to create a flame, and to ignite a variety of materials, such as cigars, candles or more. Product Size : 24 x 80 mm. Printing Options : UV Printing', 'Supplier model: LTR-W
Catalogue page: 152', NULL, '0', 'assets/supplier/p152-129730.webp'),
('QF-AF-001', 'qf-af-001', 'Promotional Flash Light · AF-001', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional Flash Light. Aluminum Light weight, Small & Portable Design. Battery : AAA ( not included ) Product Size : 82 x 24 mm. Printing Options : Laser Markings', 'Promotional Flash Light. Aluminum Light weight, Small & Portable Design. Battery : AAA ( not included ) Product Size : 82 x 24 mm. Printing Options : Laser Markings', 'Supplier model: AF-001
Catalogue page: 152', NULL, '0', 'assets/supplier/p152-12965.webp'),
('QF-LO-01-RE', 'qf-lo-01-re', 'Bamboo Letter Opener · LO-01-RE', 'promotional-giveaways', 'alqoud-catalogue', 'Bamboo Letter Opener. White plastic with bamboo trims. Product Size : 80 x 50 x 5 mm. Printing Options : UV Printing, Screen Printing, Laser Engraving, DTF Printing', 'Bamboo Letter Opener. White plastic with bamboo trims. Product Size : 80 x 50 x 5 mm. Printing Options : UV Printing, Screen Printing, Laser Engraving, DTF Printing', 'Supplier model: LO-01-RE
Catalogue page: 153', NULL, '0', 'assets/supplier/p153-13031.webp'),
('QF-CAND-01', 'qf-cand-01', 'Scented candle in glass, with natural wooden lid and vanilla scent · CAND-01', 'promotional-giveaways', 'alqoud-catalogue', 'Scented candle in glass, with natural wooden lid and vanilla scent. Product Size : 70 x 90 mm. Printing Options : Laser Engraving, Screen Printing', 'Scented candle in glass, with natural wooden lid and vanilla scent. Product Size : 70 x 90 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CAND-01
Catalogue page: 153', NULL, '0', 'assets/supplier/p153-13056.webp'),
('QF-GFK-12', 'qf-gfk-12', 'Classic wooden Yoyo · GFK-12', 'promotional-giveaways', 'alqoud-catalogue', 'Classic wooden Yoyo. Fun and entertaining game that stood the test of time. A popular fun spinning toy that you can decorate! String is 100cm long. Product Size : 50 (dia) x 26 mm. Printing Options : Laser Engraving, Screen Printing', 'Classic wooden Yoyo. Fun and entertaining game that stood the test of time. A popular fun spinning toy that you can decorate! String is 100cm long. Product Size : 50 (dia) x 26 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: GFK-12
Catalogue page: 153', NULL, '0', 'assets/supplier/p153-13062.webp'),
('QF-PP-02', 'qf-pp-02', '60 pcs - Sublimation Puzzles · PP-02', 'promotional-giveaways', 'alqoud-catalogue', '60 pcs - Sublimation Puzzles. Hardboard material. Product Size : 246 x 170mm. Printing Options : Sublimation', '60 pcs - Sublimation Puzzles. Hardboard material. Product Size : 246 x 170mm. Printing Options : Sublimation', 'Supplier model: PP-02
Catalogue page: 154', NULL, '0', 'assets/supplier/p154-13085.webp'),
('QF-PP-03', 'qf-pp-03', '30 pcs - Sublimation Puzzles · PP-03', 'promotional-giveaways', 'alqoud-catalogue', '30 pcs - Sublimation Puzzles. Hardboard material. Product Size : 246 x 170mm. Printing Options : Sublimation', '30 pcs - Sublimation Puzzles. Hardboard material. Product Size : 246 x 170mm. Printing Options : Sublimation', 'Supplier model: PP-03
Catalogue page: 154', NULL, '0', 'assets/supplier/p154-13091.webp'),
('QF-PP-04', 'qf-pp-04', '75 pcs - Heart Sublimation Puzzles · PP-04', 'promotional-giveaways', 'alqoud-catalogue', '75 pcs - Heart Sublimation Puzzles. Hardboard material. Product Size : 190 x 190 mm. Printing Options : Sublimation', '75 pcs - Heart Sublimation Puzzles. Hardboard material. Product Size : 190 x 190 mm. Printing Options : Sublimation', 'Supplier model: PP-04
Catalogue page: 154', NULL, '0', 'assets/supplier/p154-13079.webp'),
('QF-PP-05', 'qf-pp-05', '80 pcs - Sublimation Puzzles · PP-05', 'promotional-giveaways', 'alqoud-catalogue', '80 pcs - Sublimation Puzzles. Cardboard material. Product Size : 200 x 145 mm. Printing Options : Sublimation', '80 pcs - Sublimation Puzzles. Cardboard material. Product Size : 200 x 145 mm. Printing Options : Sublimation', 'Supplier model: PP-05
Catalogue page: 154', NULL, '0', 'assets/supplier/p154-13098.webp'),
('QF-PP-06', 'qf-pp-06', '126 pcs - Cardboard Puzzles · PP-06', 'promotional-giveaways', 'alqoud-catalogue', '126 pcs - Cardboard Puzzles. Product Size : 270 x 180 mm. Printing Options : Sublimation', '126 pcs - Cardboard Puzzles. Product Size : 270 x 180 mm. Printing Options : Sublimation', 'Supplier model: PP-06
Catalogue page: 155', NULL, '0', 'assets/supplier/p155-13148.webp'),
('QF-PP-09', 'qf-pp-09', '36 pcs - Cardboard Puzzles · PP-09', 'promotional-giveaways', 'alqoud-catalogue', '36 pcs - Cardboard Puzzles. Product Size : 270 x 180 mm. Printing Options : Sublimation', '36 pcs - Cardboard Puzzles. Product Size : 270 x 180 mm. Printing Options : Sublimation', 'Supplier model: PP-09
Catalogue page: 155', NULL, '0', 'assets/supplier/p155-13133.webp'),
('QF-PP-10', 'qf-pp-10', '252 pcs - Cardboard Puzzles · PP-10', 'promotional-giveaways', 'alqoud-catalogue', '252 pcs - Cardboard Puzzles. Product Size : 342 x 254 mm. Printing Options : Sublimation', '252 pcs - Cardboard Puzzles. Product Size : 342 x 254 mm. Printing Options : Sublimation', 'Supplier model: PP-10
Catalogue page: 155', NULL, '0', 'assets/supplier/p155-13145.webp'),
('QF-PP-08', 'qf-pp-08', '21 pcs - UAE Hardboard Puzzles · PP-08', 'promotional-giveaways', 'alqoud-catalogue', '21 pcs - UAE Hardboard Puzzles. Product Size : 250 x 210 mm. Printing Options : Sublimation', '21 pcs - UAE Hardboard Puzzles. Product Size : 250 x 210 mm. Printing Options : Sublimation', 'Supplier model: PP-08
Catalogue page: 155', NULL, '0', 'assets/supplier/p155-131530.webp'),
('QF-GFK-11', 'qf-gfk-11', 'Spin Puzzle Balls · GFK-11', 'promotional-giveaways', 'alqoud-catalogue', 'Spin Puzzle Balls. ABS Plastic material. Product Size : 58 mm (dia). Printing Options : UV Printing', 'Spin Puzzle Balls. ABS Plastic material. Product Size : 58 mm (dia). Printing Options : UV Printing', 'Supplier model: GFK-11
Catalogue page: 155', NULL, '0', 'assets/supplier/p155-13159.webp'),
('QF-PP-01', 'qf-pp-01', 'Slide Puzzle · PP-01', 'promotional-giveaways', 'alqoud-catalogue', 'Slide Puzzle. ABS Plastic material. Product Size : 75 x 90 mm. Printing Options : UV Printing', 'Slide Puzzle. ABS Plastic material. Product Size : 75 x 90 mm. Printing Options : UV Printing', 'Supplier model: PP-01
Catalogue page: 155', NULL, '0', 'assets/supplier/p155-13139.webp'),
('QF-TB-02', 'qf-tb-02', 'Promotional Teddy Bears · TB-02', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional Teddy Bears. Plush toys for promotions available in a brown color and wearing a white T-shirt. Product Size : Available in 3 different sizes. Printing Options : Heat Transfer', 'Promotional Teddy Bears. Plush toys for promotions available in a brown color and wearing a white T-shirt. Product Size : Available in 3 different sizes. Printing Options : Heat Transfer', 'Supplier model: TB-02
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-132160.webp'),
('QF-TB-03', 'qf-tb-03', 'Promotional Camel Toy · TB-03', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional Camel Toy. Plush toys for promotions available in a brown color with a white blanket. Product Size : Available in 2 different sizes. Printing Options : Heat Transfer', 'Promotional Camel Toy. Plush toys for promotions available in a brown color with a white blanket. Product Size : Available in 2 different sizes. Printing Options : Heat Transfer', 'Supplier model: TB-03
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-13327.webp'),
('QF-TB-02-C', 'qf-tb-02-c', 'Promotional teddy bear · TB-02-C', 'promotional-giveaways', 'alqoud-catalogue', '30cm height', '30cm height', 'Supplier model: TB-02-C
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-13198.webp'),
('QF-TB-02-B', 'qf-tb-02-b', 'Promotional teddy bear · TB-02-B', 'promotional-giveaways', 'alqoud-catalogue', '25cm height', '25cm height', 'Supplier model: TB-02-B
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-13204.webp'),
('QF-TB-02-A', 'qf-tb-02-a', 'Promotional teddy bear · TB-02-A', 'promotional-giveaways', 'alqoud-catalogue', '20cm height', '20cm height', 'Supplier model: TB-02-A
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-13210.webp'),
('QF-TB-03-BRW-35', 'qf-tb-03-brw-35', 'Promotional camel toy · TB-03-BRW-35', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional camel toy · TB-03-BRW-35', 'Promotional camel toy · TB-03-BRW-35', 'Supplier model: TB-03-BRW-35
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-13318.webp'),
('QF-TB-03-BRW-25', 'qf-tb-03-brw-25', 'Promotional camel toy · TB-03-BRW-25', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional camel toy · TB-03-BRW-25', 'Promotional camel toy · TB-03-BRW-25', 'Supplier model: TB-03-BRW-25
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-13312.webp'),
('QF-707', 'qf-707', 'Promotional Cushions · 707', 'promotional-giveaways', 'alqoud-catalogue', 'Promotional Cushions. Made from polyester and cotton material. Product Size : 355 x 405 mm. Printing Options : Sublimation', 'Promotional Cushions. Made from polyester and cotton material. Product Size : 355 x 405 mm. Printing Options : Sublimation', 'Supplier model: 707
Catalogue page: 156', NULL, '0', 'assets/supplier/p156-132350.webp'),
('QF-242', 'qf-242', 'Heart Ornament · 242', 'promotional-giveaways', 'alqoud-catalogue', 'Heart Ornament', 'Heart Ornament', 'Supplier model: 242
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-13363.webp'),
('QF-244', 'qf-244', 'Heart Ornament · 244', 'promotional-giveaways', 'alqoud-catalogue', 'Heart Ornament', 'Heart Ornament', 'Supplier model: 244
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-13369.webp'),
('QF-247', 'qf-247', 'Snowflakes Ornament · 247', 'promotional-giveaways', 'alqoud-catalogue', 'Snowflakes Ornament', 'Snowflakes Ornament', 'Supplier model: 247
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-13351.webp'),
('QF-250', 'qf-250', 'Bell Ornament Size · 250', 'promotional-giveaways', 'alqoud-catalogue', 'Bell Ornament Size : 60 x 80 mm Printing Options', 'Bell Ornament Size : 60 x 80 mm Printing Options', 'Supplier model: 250
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-13345.webp'),
('QF-245', 'qf-245', 'Oval Ornament Size · 245', 'promotional-giveaways', 'alqoud-catalogue', 'Oval Ornament Size : 70 x 90 mm Printing Options', 'Oval Ornament Size : 70 x 90 mm Printing Options', 'Supplier model: 245
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-13375.webp'),
('QF-248', 'qf-248', 'Round Ornament · 248', 'promotional-giveaways', 'alqoud-catalogue', 'Round Ornament', 'Round Ornament', 'Supplier model: 248
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-13357.webp'),
('QF-142', 'qf-142', 'Ceramic Coin Bank · 142', 'promotional-giveaways', 'alqoud-catalogue', 'Ceramic Coin Bank. A container with a slot in the top for keeping money. Product Size : 80 x 98 mm, Printing Options : Sublimation', 'Ceramic Coin Bank. A container with a slot in the top for keeping money. Product Size : 80 x 98 mm, Printing Options : Sublimation', 'Supplier model: 142
Catalogue page: 157', NULL, '0', 'assets/supplier/p157-1337701.webp'),
('QF-HYG-15', 'qf-hyg-15', 'Card Shape Sanitizer Spray · HYG-15', 'promotional-giveaways', 'alqoud-catalogue', 'Card Shape Sanitizer Spray. 20ml/.68 oz of 70% alcohol. Product Size : 55 x 87 mm. Printing Options : Digital Printing Sticker', 'Card Shape Sanitizer Spray. 20ml/.68 oz of 70% alcohol. Product Size : 55 x 87 mm. Printing Options : Digital Printing Sticker', 'Supplier model: HYG-15
Catalogue page: 158', NULL, '0', 'assets/supplier/p158-13387.webp'),
('QF-HYG-09', 'qf-hyg-09', 'Hand Sanitizer Gel · HYG-09', 'promotional-giveaways', 'alqoud-catalogue', 'Hand Sanitizer Gel. Capacity : 60 ml. Product Size : 45 x 93 x 25 mm. Printing Options : Digital Printing Sticker', 'Hand Sanitizer Gel. Capacity : 60 ml. Product Size : 45 x 93 x 25 mm. Printing Options : Digital Printing Sticker', 'Supplier model: HYG-09
Catalogue page: 158', NULL, '0', 'assets/supplier/p158-13397.webp'),
('QF-HYG-09-C', 'qf-hyg-09-c', 'Hand Sanitizer Gel with Carabiner · HYG-09-C', 'promotional-giveaways', 'alqoud-catalogue', 'Hand Sanitizer Gel with Carabiner. Capacity : 60 ml. Product Size : 45 x 115 x 32 mm. Printing Options : Digital Printing Sticker', 'Hand Sanitizer Gel with Carabiner. Capacity : 60 ml. Product Size : 45 x 115 x 32 mm. Printing Options : Digital Printing Sticker', 'Supplier model: HYG-09-C
Catalogue page: 158', NULL, '0', 'assets/supplier/p158-13400.webp'),
('QF-HYG-32', 'qf-hyg-32', 'Sanitizer Bottle · HYG-32', 'promotional-giveaways', 'alqoud-catalogue', 'Sanitizer Bottle. Capacity : 60 ml. Product Size : 35 x 98 mm. Printing Options : Digital Printing Sticker', 'Sanitizer Bottle. Capacity : 60 ml. Product Size : 35 x 98 mm. Printing Options : Digital Printing Sticker', 'Supplier model: HYG-32
Catalogue page: 158', NULL, '0', 'assets/supplier/p158-13406.webp'),
('QF-HYG-13-60', 'qf-hyg-13-60', 'Hand Sanitizer Gel · HYG-13-60', 'promotional-giveaways', 'alqoud-catalogue', 'Hand Sanitizer Gel. Capacity : 60 ml. Sanitizer gel, 70% Ethyl Alcohol Product Size : 40 x 100 x 25 mm. Printing Options : Digital Printing Sticker', 'Hand Sanitizer Gel. Capacity : 60 ml. Sanitizer gel, 70% Ethyl Alcohol Product Size : 40 x 100 x 25 mm. Printing Options : Digital Printing Sticker', 'Supplier model: HYG-13-60
Catalogue page: 158', NULL, '0', 'assets/supplier/p158-13418.webp'),
('QF-HYG-24', 'qf-hyg-24', 'Pocket Sanitizer Spray · HYG-24', 'promotional-giveaways', 'alqoud-catalogue', 'Pocket Sanitizer Spray. Frosted Finish bottle with push button sprayer. Product Size : 22 x 138 x 15 mm. Printing Options : Digital Printing Sticker', 'Pocket Sanitizer Spray. Frosted Finish bottle with push button sprayer. Product Size : 22 x 138 x 15 mm. Printing Options : Digital Printing Sticker', 'Supplier model: HYG-24
Catalogue page: 158', NULL, '0', 'assets/supplier/p158-13430.webp'),
('QF-409', 'qf-409', 'Biodegradable Button Badge with Backside Pin/Clip · 409', 'promotional-giveaways', 'alqoud-catalogue', 'Biodegradable Button Badge with Backside Pin/Clip. Recyclable & CO2 neutral. Natural haptics and top-quality looks. Product Size : 56 mm. Printing Options : Digital Printing', 'Biodegradable Button Badge with Backside Pin/Clip. Recyclable & CO2 neutral. Natural haptics and top-quality looks. Product Size : 56 mm. Printing Options : Digital Printing', 'Supplier model: 409
Catalogue page: 159', NULL, '0', 'assets/supplier/p159-13469.webp'),
('QF-629-M', 'qf-629-m', 'Metal card holder · 629-M', 'promotional-giveaways', 'alqoud-catalogue', 'Metal card holder · 629-M', 'Metal card holder · 629-M', 'Supplier model: 629-M
Catalogue page: 160', NULL, '0', 'assets/supplier/p160-13552.webp'),
('QF-629-P', 'qf-629-p', 'Metal Badge · 629-P', 'promotional-giveaways', 'alqoud-catalogue', 'Metal Badge : Plastic Badge', 'Metal Badge : Plastic Badge', 'Supplier model: 629-P
Catalogue page: 160', NULL, '0', 'assets/supplier/p160-13552.webp'),
('QF-406', 'qf-406', 'Hexagon Button Badges · 406', 'promotional-giveaways', 'alqoud-catalogue', 'Hexagon Button Badges. Button badges that are quite unique and look great with our high quality printing. Backside with Pin. Product Size : 65 x 60 mm. Printing Options : Digital Printing', 'Hexagon Button Badges. Button badges that are quite unique and look great with our high quality printing. Backside with Pin. Product Size : 65 x 60 mm. Printing Options : Digital Printing', 'Supplier model: 406
Catalogue page: 160', NULL, '0', 'assets/supplier/p160-135400.webp'),
('QF-630', 'qf-630', 'Plastic Button Badges with Keychain attachment · 630', 'promotional-giveaways', 'alqoud-catalogue', 'Plastic Button Badges with Keychain attachment. Product Size : 44mm. Printing Options : Digital Printing', 'Plastic Button Badges with Keychain attachment. Product Size : 44mm. Printing Options : Digital Printing', 'Supplier model: 630
Catalogue page: 160', NULL, '0', 'assets/supplier/p160-13574.webp'),
('QF-405-N', 'qf-405-n', 'American Metal Button Badges with Bottle opener · 405-N', 'promotional-giveaways', 'alqoud-catalogue', 'American Metal Button Badges with Bottle opener. ( Optional Keyring attachment ) Product Size : 56mm. Printing Options : Digital Printing', 'American Metal Button Badges with Bottle opener. ( Optional Keyring attachment ) Product Size : 56mm. Printing Options : Digital Printing', 'Supplier model: 405-N
Catalogue page: 160', NULL, '0', 'assets/supplier/p160-13582.webp'),
('QF-644', 'qf-644', 'Photo Button with Coin bank · 644', 'promotional-giveaways', 'alqoud-catalogue', 'Photo Button with Coin bank. for Wall or Table placement. Product Size : 158 mm Printing Options : Digital Printing', 'Photo Button with Coin bank. for Wall or Table placement. Product Size : 158 mm Printing Options : Digital Printing', 'Supplier model: 644
Catalogue page: 161', NULL, '0', 'assets/supplier/p161-13671.webp'),
('QF-642', 'qf-642', 'Photo Button with Analog Clock · 642', 'promotional-giveaways', 'alqoud-catalogue', 'Photo Button with Analog Clock. for Wall or Table placement. Product Size : 158 mm Printing Options : Digital Printing', 'Photo Button with Analog Clock. for Wall or Table placement. Product Size : 158 mm Printing Options : Digital Printing', 'Supplier model: 642
Catalogue page: 161', NULL, '0', 'assets/supplier/p161-13677.webp'),
('QF-643', 'qf-643', 'Photo Button with Analog Clock · 643', 'promotional-giveaways', 'alqoud-catalogue', 'Photo Button with Analog Clock. Built-in stander for Table placement. Product Size : 158 mm Printing Options : Digital Printing', 'Photo Button with Analog Clock. Built-in stander for Table placement. Product Size : 158 mm Printing Options : Digital Printing', 'Supplier model: 643
Catalogue page: 161', NULL, '0', 'assets/supplier/p161-13683.webp'),
('QF-157-F', 'qf-157-f', 'Frosted Foldable Plastic Display Stand · 157-F', 'promotional-giveaways', 'alqoud-catalogue', 'Frosted Foldable Plastic Display Stand. Optional Stand for your Button Plate. Product Size : 105 x 180 mm', 'Frosted Foldable Plastic Display Stand. Optional Stand for your Button Plate. Product Size : 105 x 180 mm', 'Supplier model: 157-F
Catalogue page: 161', NULL, '0', 'assets/supplier/p161-13689.webp'),
('QF-157-M', 'qf-157-m', 'Silver Metal Easel · 157-M', 'promotional-giveaways', 'alqoud-catalogue', 'Silver Metal Easel. Optional Stand for your Button Plate. Product Size : 50 x 140 mm', 'Silver Metal Easel. Optional Stand for your Button Plate. Product Size : 50 x 140 mm', 'Supplier model: 157-M
Catalogue page: 161', NULL, '0', 'assets/supplier/p161-13683.webp'),
('QF-BCH-01', 'qf-bch-01', 'Steel Business Card Holder · BCH-01', 'promotional-giveaways', 'alqoud-catalogue', 'Steel Business Card Holder. Classic stainless steel that makes it easy for you keep your contact cards clean and unbent. Product Size : 94 x 60 mm, Printing Options : Screen Printing, Laser Markings', 'Steel Business Card Holder. Classic stainless steel that makes it easy for you keep your contact cards clean and unbent. Product Size : 94 x 60 mm, Printing Options : Screen Printing, Laser Markings', 'Supplier model: BCH-01
Catalogue page: 162', NULL, '0', 'assets/supplier/p162-13724.webp'),
('QF-BCH-02', 'qf-bch-02', 'Card Holder with RFID Protection · BCH-02', 'promotional-giveaways', 'alqoud-catalogue', 'Card Holder with RFID Protection. Pull down button for easy card retrieval. Product Size : 95 x 63 mm Printing Options : Laser Markings', 'Card Holder with RFID Protection. Pull down button for easy card retrieval. Product Size : 95 x 63 mm Printing Options : Laser Markings', 'Supplier model: BCH-02
Catalogue page: 162', NULL, '0', 'assets/supplier/p162-13730.webp'),
('QF-BCH-03', 'qf-bch-03', 'Card holder with RFID Protection, Two pocket on front & large pocket on side · BCH-03', 'promotional-giveaways', 'alqoud-catalogue', 'Card holder with RFID Protection, Two pocket on front & large pocket on side. Product Size : 68 x 106 mm, Printing Options : Screen Printing', 'Card holder with RFID Protection, Two pocket on front & large pocket on side. Product Size : 68 x 106 mm, Printing Options : Screen Printing', 'Supplier model: BCH-03
Catalogue page: 162', NULL, '0', 'assets/supplier/p162-13736.webp'),
('QF-BCH-04-GRY', 'qf-bch-04-gry', 'RPET Fabric & Stainless Steel Business Card Holder · BCH-04-GRY', 'promotional-giveaways', 'alqoud-catalogue', 'RPET Fabric & Stainless Steel Business Card Holder Product Size : 95 x 65 x 13 mm. Printing Options : Laser Markings', 'RPET Fabric & Stainless Steel Business Card Holder Product Size : 95 x 65 x 13 mm. Printing Options : Laser Markings', 'Supplier model: BCH-04-GRY
Catalogue page: 163', NULL, '0', 'assets/supplier/p163-13765.webp'),
('QF-HSW-01', 'qf-hsw-01', 'RFID Protected Business & Credit Card Wallet · HSW-01', 'promotional-giveaways', 'alqoud-catalogue', 'RFID Protected Business & Credit Card Wallet. ID Window. Two credit card slots. Business cards compartment. Product Size : 75 x 105 mm. Printing Options : Laser Markings', 'RFID Protected Business & Credit Card Wallet. ID Window. Two credit card slots. Business cards compartment. Product Size : 75 x 105 mm. Printing Options : Laser Markings', 'Supplier model: HSW-01
Catalogue page: 163', NULL, '0', 'assets/supplier/p163-13770.webp');
INSERT INTO incoming_products VALUES
('QF-HSW-02', 'qf-hsw-02', 'RFID Protected Slim Wallet · HSW-02', 'promotional-giveaways', 'alqoud-catalogue', 'RFID Protected Slim Wallet. Eight card pockets. Currency compartment. Two multi-purpose pockets. Exterior pocket. Product Size : 110 x 90 mm. Printing Options : Laser Markings', 'RFID Protected Slim Wallet. Eight card pockets. Currency compartment. Two multi-purpose pockets. Exterior pocket. Product Size : 110 x 90 mm. Printing Options : Laser Markings', 'Supplier model: HSW-02
Catalogue page: 163', NULL, '0', 'assets/supplier/p163-13787.webp'),
('QF-TLS-01', 'qf-tls-01', 'Travel set in black pouch · TLS-01', 'promotional-giveaways', 'alqoud-catalogue', 'Travel set in black pouch. Includes neck pillow, sleeping mask, earplugs and socks. Supplied with 190T pouch. Packing Size : 15 x 200 mm. Printing Options : Screen Printing', 'Travel set in black pouch. Includes neck pillow, sleeping mask, earplugs and socks. Supplied with 190T pouch. Packing Size : 15 x 200 mm. Printing Options : Screen Printing', 'Supplier model: TLS-01
Catalogue page: 164', NULL, '0', 'assets/supplier/p164-13860.webp'),
('QF-NP-01-GY', 'qf-np-01-gy', 'Inflatable Neck Pillow · NP-01-GY', 'promotional-giveaways', 'alqoud-catalogue', 'Inflatable Neck Pillow', 'Inflatable Neck Pillow. Inflatable neck rest that supports your head. The air-filled cushion is covered in washable, soft suede-like material, and deflates so it can be packed in your carry-on. Packing Size : 175 x 120 mm. Printing Options : Screen Printing', 'Supplier model: NP-01-GY
Catalogue page: 164', NULL, '0', 'assets/supplier/p164-13860.webp'),
('QF-DB-03', 'qf-db-03', 'Leather Passport Cover · DB-03', 'promotional-giveaways', 'alqoud-catalogue', 'Leather Passport Cover. Pouch for your passport protection. Product Size : 100 x 140 mm. Printing Options : Laser Engraving, Screen Printing. UV Printing', 'Leather Passport Cover. Pouch for your passport protection. Product Size : 100 x 140 mm. Printing Options : Laser Engraving, Screen Printing. UV Printing', 'Supplier model: DB-03
Catalogue page: 165', NULL, '0', 'assets/supplier/p165-13901.webp'),
('QF-DB-02', 'qf-db-02', 'Travel Document Pouch · DB-02', 'promotional-giveaways', 'alqoud-catalogue', 'Travel Document Pouch. Horizontal Pouch for your passport & other documents. Product Size : 275 x 130 mm. Printing Options : Heat Transfer, Screen Printing', 'Travel Document Pouch. Horizontal Pouch for your passport & other documents. Product Size : 275 x 130 mm. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: DB-02
Catalogue page: 165', NULL, '0', 'assets/supplier/p165-138950.webp'),
('QF-018', 'qf-018', 'Digital Luggage Scale · 018', 'promotional-giveaways', 'alqoud-catalogue', 'Digital Luggage Scale', 'Digital Luggage Scale. Easy to use & lightweight, Perfect size to take with you on your travels so you can check your luggage weight before the return journey as well. Measures up to 40 kg. Product Size : 80 x 175 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: 018
Catalogue page: 165', NULL, '0', 'assets/supplier/p165-13924.webp'),
('QF-LUG-02', 'qf-lug-02', 'Plastic Tag with Rubber Attachment · LUG-02', 'promotional-giveaways', 'alqoud-catalogue', 'Plastic Tag with Rubber Attachment. Product Size : 55 x 75 mm, Printing Options : Screen Printing, UV Printing', 'Plastic Tag with Rubber Attachment. Product Size : 55 x 75 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: LUG-02
Catalogue page: 165', NULL, '0', 'assets/supplier/p165-13883.webp'),
('QF-016', 'qf-016', 'Anti-stress Balls · 016', 'promotional-giveaways', 'alqoud-catalogue', 'Anti-stress Balls. Made of squishy foam material, the feeling of squeezing these balls provides an immediate sense of satisfaction for those seeking a way to rid their stress. Product Size : 70 mm. Printing Options : UV Printing', 'Anti-stress Balls. Made of squishy foam material, the feeling of squeezing these balls provides an immediate sense of satisfaction for those seeking a way to rid their stress. Product Size : 70 mm. Printing Options : UV Printing', 'Supplier model: 016
Catalogue page: 166', NULL, '0', 'assets/supplier/p166-13965.webp'),
('QF-017', 'qf-017', 'Anti-stress cube · 017', 'promotional-giveaways', 'alqoud-catalogue', 'Anti-Stress Cubes are available in a five different colours and can be completely personalized with full color UV printing for greater brand identity. Product Size : 53 mm. Printing Options : UV Printing', 'Anti-Stress Cubes are available in a five different colours and can be completely personalized with full color UV printing for greater brand identity. Product Size : 53 mm. Printing Options : UV Printing', 'Supplier model: 017
Catalogue page: 166', NULL, '0', 'assets/supplier/p166-13950.webp'),
('QF-016-WN', 'qf-016-wn', 'Anti Stress - Round Flat Surface · 016-WN', 'promotional-giveaways', 'alqoud-catalogue', 'Anti Stress - Round Flat Surface. Round shape with flat surface for your logo. Product Size : 75 mm. Printing Options : UV Printing', 'Anti Stress - Round Flat Surface. Round shape with flat surface for your logo. Product Size : 75 mm. Printing Options : UV Printing', 'Supplier model: 016-WN
Catalogue page: 166', NULL, '0', 'assets/supplier/p166-13965.webp'),
('QF-016-H', 'qf-016-h', 'Heart shaped Anti-Stress Squishy · 016-H', 'promotional-giveaways', 'alqoud-catalogue', 'Heart shaped Anti-Stress Squishy. Give a heart to show your clients you care. Product Size : 65 x 70 x 50 mm. Printing Options : UV Printing', 'Heart shaped Anti-Stress Squishy. Give a heart to show your clients you care. Product Size : 65 x 70 x 50 mm. Printing Options : UV Printing', 'Supplier model: 016-H
Catalogue page: 166', NULL, '0', 'assets/supplier/p166-13953.webp'),
('QF-016-YS', 'qf-016-ys', 'Smiley Face Anti-Stress Ball · 016-YS', 'promotional-giveaways', 'alqoud-catalogue', 'Smiley Face Anti-Stress Ball. Yellow foam ball sporting a cheerful expression. Product Size : 70 mm. Printing Options : UV Printing', 'Smiley Face Anti-Stress Ball. Yellow foam ball sporting a cheerful expression. Product Size : 70 mm. Printing Options : UV Printing', 'Supplier model: 016-YS
Catalogue page: 166', NULL, '0', 'assets/supplier/p166-13959.webp'),
('QF-014', 'qf-014', 'Silicone Wristband · 014', 'promotional-giveaways', 'alqoud-catalogue', 'Silicone Wristband. They’re an economical choice yet extremely durable, lightweight, washable and comfortable for everyday wear. Product Size : 100 x 12 mm. Printing Options : Screen Printing', 'Silicone Wristband. They’re an economical choice yet extremely durable, lightweight, washable and comfortable for everyday wear. Product Size : 100 x 12 mm. Printing Options : Screen Printing', 'Supplier model: 014
Catalogue page: 167', NULL, '0', 'assets/supplier/p167-1398101.webp'),
('QF-TWB', 'qf-twb', 'Tyvek wristband · TWB', 'promotional-giveaways', 'alqoud-catalogue', 'Tyvek wristbands provide an economical and secure way to identify customers across countless types of events. Printing Options : Screen Printing', 'Tyvek wristbands provide an economical and secure way to identify customers across countless types of events. Printing Options : Screen Printing', 'Supplier model: TWB
Catalogue page: 167', NULL, '0', 'assets/supplier/p167-1399101.webp'),
('QF-SWW', 'qf-sww', 'Silicone LED Wristwatch · SWW', 'promotional-giveaways', 'alqoud-catalogue', 'Silicone LED Wristwatch. Durable, lightweight and comfortable for everyday wear. Product Size : 235 x 20 mm. Printing Options : Screen Printing', 'Silicone LED Wristwatch. Durable, lightweight and comfortable for everyday wear. Product Size : 235 x 20 mm. Printing Options : Screen Printing', 'Supplier model: SWW
Catalogue page: 167', NULL, '0', 'assets/supplier/p167-140100.webp'),
('QF-WCP-C5', 'qf-wcp-c5', 'Wireless Charger Clock · WCP-C5', 'promotional-giveaways', 'alqoud-catalogue', 'Wireless Charger Clock. Analog Clock. Coils : 1 pc, Input : DV 5V-2A, Wireless Output: 5W. Product Size : 120 x 77 x 83 mm, Printing Options : Screen Printing, UV Printing', 'Wireless Charger Clock. Analog Clock. Coils : 1 pc, Input : DV 5V-2A, Wireless Output: 5W. Product Size : 120 x 77 x 83 mm, Printing Options : Screen Printing, UV Printing', 'Supplier model: WCP-C5
Catalogue page: 169', NULL, '0', 'assets/supplier/p169-14058.webp'),
('QF-CLK-16-BM', 'qf-clk-16-bm', 'Triangular Wooden Desk Clock · CLK-16-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Triangular Wooden Desk Clock. LCD display with easy to read digits. 12/24hr format. Alarm & Temperature function. Product Size : 122 x 70 x 80 mm. Printing Options : Laser Engraving, Screen Printing', 'Triangular Wooden Desk Clock. LCD display with easy to read digits. 12/24hr format. Alarm & Temperature function. Product Size : 122 x 70 x 80 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CLK-16-BM
Catalogue page: 169', NULL, '0', 'assets/supplier/p169-14091.webp'),
('QF-CLK-15-BM', 'qf-clk-15-bm', 'Rectangular Bamboo Desk Clock & Eco-Friendly Analog Clocks function · CLK-15-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Rectangular Bamboo Desk Clock & Eco-Friendly Analog Clocks function. Product Size : 162 x 86 x 38 mm. Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Rectangular Bamboo Desk Clock & Eco-Friendly Analog Clocks function. Product Size : 162 x 86 x 38 mm. Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Supplier model: CLK-15-BM
Catalogue page: 169', NULL, '0', 'assets/supplier/p169-14107.webp'),
('QF-JU-WCP-CLK', 'qf-ju-wcp-clk', 'Bamboo Wireless Charger with Clock & Thermome- ter · JU-WCP-CLK', 'promotional-giveaways', 'alqoud-catalogue', 'Bamboo Wireless Charger with Clock & Thermometer', 'Bamboo Wireless Charger with Clock & Thermometer. Pure bamboo texture surface, Stylish appearance. Integrated LED digital display. Packed in white cardboard box. Product Size : 170 x 45 x 80 mm, Printing Options : Screen Printing, UV Printing, Laser Engraving', 'Supplier model: JU-WCP-CLK
Catalogue page: 169', NULL, '0', 'assets/supplier/p169-14107.webp'),
('QF-CLK-13-BM', 'qf-clk-13-bm', 'Bamboo Desk/Wall Clock · CLK-13-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Bamboo Desk/Wall Clock', 'Bamboo Desk/Wall Clock. LCD display with easy to read digits. 12/24hr format. Alarm,Calendar, Forcast & Temperature function. Date and weekday, display. Product Size : 130 x 130 x 24 mm. Printing Options : Laser Engraving, Screen Printing, UV Printing', 'Supplier model: CLK-13-BM
Catalogue page: 170', NULL, '0', 'assets/supplier/p170-14143.webp'),
('QF-CLK-14-BM', 'qf-clk-14-bm', 'Bamboo Photo Frame with Clock · CLK-14-BM', 'promotional-giveaways', 'alqoud-catalogue', 'Bamboo Photo Frame with Clock. LCD display with easy to read digits. 12/24hr format. Alarm, calendar, forcast & temperature function. Date and weekday display. Product Size : 185 x 185 x 20 mm. Printing Options : Laser Engraving, Screen Printing', 'Bamboo Photo Frame with Clock. LCD display with easy to read digits. 12/24hr format. Alarm, calendar, forcast & temperature function. Date and weekday display. Product Size : 185 x 185 x 20 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CLK-14-BM
Catalogue page: 170', NULL, '0', 'assets/supplier/p170-14148.webp'),
('QF-CLK-12', 'qf-clk-12', 'Digital Table Clock · CLK-12', 'promotional-giveaways', 'alqoud-catalogue', 'Digital Table Clock. Multi Display Digital Clock, Clock, Month, Date & Temperature with Alarm & Snooze Function. Product Size : 230 x 140 x 25 mm. Printing Options : UV Printing, Screen Printing', 'Digital Table Clock. Multi Display Digital Clock, Clock, Month, Date & Temperature with Alarm & Snooze Function. Product Size : 230 x 140 x 25 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: CLK-12
Catalogue page: 170', NULL, '0', 'assets/supplier/p170-14115.webp'),
('QF-WA-07LS', 'qf-wa-07ls', 'Watch Size · WA-07LS', 'promotional-giveaways', 'alqoud-catalogue', 'Watch Size: 30mm & 35mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Watch Size: 30mm & 35mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-07LS
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50502.webp'),
('QF-WA-07LG', 'qf-wa-07lg', 'Watch Size · WA-07LG', 'promotional-giveaways', 'alqoud-catalogue', 'Watch Size: 30mm & 35mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Watch Size: 30mm & 35mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-07LG
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50503.webp'),
('QF-WA-09G', 'qf-wa-09g', 'Gents Watch · WA-09G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Printing Options : • Metal Marking on Back', 'Gents Watch : 43mm. Printing Options : • Metal Marking on Back', 'Supplier model: WA-09G
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50504.webp'),
('QF-WA-11G', 'qf-wa-11g', 'Gents Watch · WA-11G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 44mm. • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 44mm. • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-11G
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50505.webp'),
('QF-WA-08G', 'qf-wa-08g', 'Gents Watch · WA-08G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 41mm. • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 41mm. • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-08G
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50506.webp'),
('QF-WA-25', 'qf-wa-25', 'Gents Watch · WA-25', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Ladies Watch : 30mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 43mm. Ladies Watch : 30mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-25
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50507.webp'),
('QF-WA-12G', 'qf-wa-12g', 'Gents Watch · WA-12G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 44mm. • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 44mm. • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-12G
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50508.webp'),
('QF-WA-13', 'qf-wa-13', 'Gents Watch · WA-13', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 46mm. • Metal Marking on Back', 'Gents Watch : 46mm. • Metal Marking on Back', 'Supplier model: WA-13
Catalogue page: 171', NULL, '0', 'assets/supplier/p171-50509.webp'),
('QF-WA-01', 'qf-wa-01', 'Gents Watch · WA-01', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-01
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50510.webp'),
('QF-WA-02', 'qf-wa-02', 'Gents Watch · WA-02', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-02
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50511.webp'),
('QF-WA-03', 'qf-wa-03', 'Gents Watch · WA-03', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-03
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50512.webp'),
('QF-WA-04', 'qf-wa-04', 'Gents Watch · WA-04', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-04
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50513.webp'),
('QF-WA-05', 'qf-wa-05', 'Gents Watch · WA-05', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 43mm. Ladies Watch : 32mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-05
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50515.webp'),
('QF-WA-06G', 'qf-wa-06g', 'Gents Watch · WA-06G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 40mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 40mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-06G
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50516.webp'),
('QF-WA-10', 'qf-wa-10', 'Gents Watch · WA-10', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 46mm. Ladies Watch : 46mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 46mm. Ladies Watch : 46mm. Printing Options : • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-10
Catalogue page: 172', NULL, '0', 'assets/supplier/p172-50517.webp'),
('QF-WA-15G', 'qf-wa-15g', 'Gents Watch · WA-15G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. • Metal Marking on Back', 'Gents Watch : 43mm. • Metal Marking on Back', 'Supplier model: WA-15G
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50518.webp'),
('QF-WA-14G', 'qf-wa-14g', 'Gents Watch · WA-14G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 46mm. • Full Color Logo on Dial • Metal Marking on Back', 'Gents Watch : 46mm. • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-14G
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50519.webp'),
('QF-WA-16', 'qf-wa-16', 'Gents Watch · WA-16', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 46mm. • Metal Marking on Back', 'Gents Watch : 46mm. • Metal Marking on Back', 'Supplier model: WA-16
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50520.webp'),
('QF-WA-17', 'qf-wa-17', 'Gents Watch · WA-17', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 46mm. • Metal Marking on Back', 'Gents Watch : 46mm. • Metal Marking on Back', 'Supplier model: WA-17
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50521.webp'),
('QF-WA-18G', 'qf-wa-18g', 'Gents Watch · WA-18G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 46mm. • Metal Marking on Back', 'Gents Watch : 46mm. • Metal Marking on Back', 'Supplier model: WA-18G
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50522.webp'),
('QF-WA-19G', 'qf-wa-19g', 'Gents Watch · WA-19G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. • Metal Marking on Back', 'Gents Watch : 43mm. • Metal Marking on Back', 'Supplier model: WA-19G
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50523.webp'),
('QF-WA-22G', 'qf-wa-22g', 'Gents Watch · WA-22G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. • Metal Marking on Back', 'Gents Watch : 43mm. • Metal Marking on Back', 'Supplier model: WA-22G
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50524.webp'),
('QF-WA-21G', 'qf-wa-21g', 'Gents Watch · WA-21G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 45mm. • Metal Marking on Back', 'Gents Watch : 45mm. • Metal Marking on Back', 'Supplier model: WA-21G
Catalogue page: 173', NULL, '0', 'assets/supplier/p173-50525.webp'),
('QF-WA-23G', 'qf-wa-23g', 'Gents Watch · WA-23G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 42mm. • Metal Marking on Back', 'Gents Watch : 42mm. • Metal Marking on Back', 'Supplier model: WA-23G
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-50526.webp'),
('QF-WA-24G', 'qf-wa-24g', 'Gents Watch · WA-24G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 44mm. • Metal Marking on Back', 'Gents Watch : 44mm. • Metal Marking on Back', 'Supplier model: WA-24G
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-50527.webp'),
('QF-WA-10G', 'qf-wa-10g', 'Gents Watch · WA-10G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. • Full color design', 'Gents Watch : 43mm. • Full color design', 'Supplier model: WA-10G
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-147260.webp'),
('QF-WA-25GP', 'qf-wa-25gp', 'Gents Watch · WA-25GP', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 43mm. • Full color design', 'Gents Watch : 43mm. • Full color design', 'Supplier model: WA-25GP
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-50530.webp'),
('QF-WA-25LP', 'qf-wa-25lp', 'Ladies Watch · WA-25LP', 'promotional-giveaways', 'alqoud-catalogue', 'Ladies Watch : 30mm. • Full color design', 'Ladies Watch : 30mm. • Full color design', 'Supplier model: WA-25LP
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-50531.webp'),
('QF-WA-26G', 'qf-wa-26g', 'Gents Watch · WA-26G', 'promotional-giveaways', 'alqoud-catalogue', 'Gents Watch : 42mm. • Metal Marking on Back', 'Gents Watch : 42mm. • Metal Marking on Back', 'Supplier model: WA-26G
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-50532.webp'),
('QF-WA-20', 'qf-wa-20', 'Keychain Watch · WA-20', 'promotional-giveaways', 'alqoud-catalogue', 'Keychain Watch : 46mm. • Full Color Logo on Dial • Metal Marking on Back', 'Keychain Watch : 46mm. • Full Color Logo on Dial • Metal Marking on Back', 'Supplier model: WA-20
Catalogue page: 174', NULL, '0', 'assets/supplier/p174-50533.webp'),
('QF-P176-BASIC-COLORED-T-SHIRT', 'qf-p176-basic-colored-t-shirt', 'Basic Colored T-shirt', 'apparel-and-headwear', 'alqoud-catalogue', 'Basic Colored T-shirt', 'Basic Colored T-shirt', 'Catalogue page: 176', NULL, '0', 'assets/supplier/p176-14780.webp'),
('QF-P176-BASIC-COLORED-POLO-SHIRT', 'qf-p176-basic-colored-polo-shirt', 'Basic Colored Polo-shirt', 'apparel-and-headwear', 'alqoud-catalogue', 'Basic Colored Polo-shirt', 'Basic Colored Polo-shirt', 'Catalogue page: 176', NULL, '0', 'assets/supplier/p176-14783.webp'),
('QF-P177-NEXTT-LEVEL-POLO-SHIRTS', 'qf-p177-nextt-level-polo-shirts', 'Polo Shirts', 'apparel-and-headwear', 'alqoud-catalogue', 'Polo Shirts', 'Polo Shirts', 'Catalogue page: 177', NULL, '0', 'assets/supplier/p177-14827.webp'),
('QF-SV-01', 'qf-sv-01', 'Reflective Safety Vest · SV-01', 'apparel-and-headwear', 'alqoud-catalogue', 'Reflective Safety Vest. Approved according to CE safety regulations. With double reflective strip around the body and velcro closures. ISO Certified, European Standard, 120 GSM Polyester. Printing Options : Screen Printing', 'Reflective Safety Vest. Approved according to CE safety regulations. With double reflective strip around the body and velcro closures. ISO Certified, European Standard, 120 GSM Polyester. Printing Options : Screen Printing', 'Supplier model: SV-01
Catalogue page: 178', NULL, '0', 'assets/supplier/p178-14880.webp'),
('QF-183', 'qf-183', 'Sublimation Tie · 183', 'apparel-and-headwear', 'alqoud-catalogue', 'Sublimation Tie. White tie is made of polyester, a soft and comfortable material. Relatively narrow tie that is fashionable & looks good with full color printing. Printing Options : Sublimation', 'Sublimation Tie. White tie is made of polyester, a soft and comfortable material. Relatively narrow tie that is fashionable & looks good with full color printing. Printing Options : Sublimation', 'Supplier model: 183
Catalogue page: 179', NULL, '0', 'assets/supplier/p179-14902.webp'),
('QF-SC-03', 'qf-sc-03', 'Promotional Scarf · SC-03', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Scarf. White polyester scarf with fringes on both ends. Soft material for your full color printing. Product Size : 60 x 92 mm. Printing Options : Sublimation', 'Promotional Scarf. White polyester scarf with fringes on both ends. Soft material for your full color printing. Product Size : 60 x 92 mm. Printing Options : Sublimation', 'Supplier model: SC-03
Catalogue page: 179', NULL, '0', 'assets/supplier/p179-14908.webp'),
('QF-SG', 'qf-sg', 'Promotional Glasses tinted to protect the eyes from sunlight or glare · SG', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Glasses tinted to protect the eyes from sunlight or glare. White Glasses is great for full colour printing. Black Glasses for single colour printing. Printing Options : Screen Printing, UV Printing', 'Promotional Glasses tinted to protect the eyes from sunlight or glare. White Glasses is great for full colour printing. Black Glasses for single colour printing. Printing Options : Screen Printing, UV Printing', 'Supplier model: SG
Catalogue page: 179', NULL, '0', 'assets/supplier/p179-14918.webp'),
('QF-CAP-KC-01', 'qf-cap-kc-01', 'Full White Kid’s Size Heavy Brushed Cotton Cap · CAP-KC-01', 'apparel-and-headwear', 'alqoud-catalogue', 'Full White Kid’s Size Heavy Brushed Cotton Cap. 5 Panel Children’s Brushed Cotton Cap with Velcro backstrap closure. Printing Options : Heat Transfer', 'Full White Kid’s Size Heavy Brushed Cotton Cap. 5 Panel Children’s Brushed Cotton Cap with Velcro backstrap closure. Printing Options : Heat Transfer', 'Supplier model: CAP-KC-01
Catalogue page: 179', NULL, '0', 'assets/supplier/p179-14944.webp'),
('QF-CAP-M', 'qf-cap-m', 'Promotional Caps - Soft Mesh Material · CAP-M', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Caps - Soft Mesh Material. 5 Panel Soft Mesh Sandwich Cap with Flexible Fit Elastic Band. Product Size : 270 x 195 mm. Printing Options : Embroidery, Heat Transfer, Screen Printing', 'Promotional Caps - Soft Mesh Material. 5 Panel Soft Mesh Sandwich Cap with Flexible Fit Elastic Band. Product Size : 270 x 195 mm. Printing Options : Embroidery, Heat Transfer, Screen Printing', 'Supplier model: CAP-M
Catalogue page: 179', NULL, '0', 'assets/supplier/p179-14938.webp'),
('QF-AP-C', 'qf-ap-c', 'Cotton Apron with Pocket · AP-C', 'apparel-and-headwear', 'alqoud-catalogue', 'Cotton Apron with Pocket', 'Cotton Apron with Pocket. A protective garment worn over the front of one''s clothes. A great way to promote your brands in a cafe, restaurant or even on personal use. 100% cotton material. Product Size : 60 x 92 mm. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: AP-C
Catalogue page: 179', NULL, '0', 'assets/supplier/p179-149290.webp'),
('QF-FLS-GL', 'qf-fls-gl', 'Flag Stand with Metal Pole & Glass Base · FLS-GL', 'apparel-and-headwear', 'alqoud-catalogue', 'Flag Stand with Metal Pole & Glass Base. Product Size : Pole/Base - 78x288mm, Flag - 300x200mm', 'Flag Stand with Metal Pole & Glass Base. Product Size : Pole/Base - 78x288mm, Flag - 300x200mm', 'Supplier model: FLS-GL
Catalogue page: 180', NULL, '0', 'assets/supplier/p180-15080.webp'),
('QF-FLS-MTL', 'qf-fls-mtl', 'Flag Stand with Metal Pole & Silver Base · FLS-MTL', 'apparel-and-headwear', 'alqoud-catalogue', 'Flag Stand with Metal Pole & Silver Base. Product Size : Pole/Base - 70x365mm, Flag - 300x200mm', 'Flag Stand with Metal Pole & Silver Base. Product Size : Pole/Base - 70x365mm, Flag - 300x200mm', 'Supplier model: FLS-MTL
Catalogue page: 180', NULL, '0', 'assets/supplier/p180-15110.webp'),
('QF-DSH-09', 'qf-dsh-09', 'Metal Silver Colour Desk Sign Holder with the stand · DSH-09', 'apparel-and-headwear', 'alqoud-catalogue', 'Metal Silver Colour Desk Sign Holder with the stand. Product Size : 70 x 60 mm Printing Options : Digital Printing', 'Metal Silver Colour Desk Sign Holder with the stand. Product Size : 70 x 60 mm Printing Options : Digital Printing', 'Supplier model: DSH-09
Catalogue page: 181', NULL, '0', 'assets/supplier/p181-15127.webp'),
('QF-DSH-11', 'qf-dsh-11', 'Silver Desk Sign Holder · DSH-11', 'apparel-and-headwear', 'alqoud-catalogue', 'Silver Desk Sign Holder. Metal slide plate for your desk can be printed with full color printing. Product Size : 255 x 55 mm. Printing Options : Sublimation on aluminum plate', 'Silver Desk Sign Holder. Metal slide plate for your desk can be printed with full color printing. Product Size : 255 x 55 mm. Printing Options : Sublimation on aluminum plate', 'Supplier model: DSH-11
Catalogue page: 181', NULL, '0', 'assets/supplier/p181-15145.webp'),
('QF-DSH-12', 'qf-dsh-12', 'Bronze Desk Sign Holder · DSH-12', 'apparel-and-headwear', 'alqoud-catalogue', 'Bronze Desk Sign Holder. Metal slide plate for your desk can be printed with full color printing. Product Size : 255 x 55 mm. Printing Options : Sublimation on aluminum plate', 'Bronze Desk Sign Holder. Metal slide plate for your desk can be printed with full color printing. Product Size : 255 x 55 mm. Printing Options : Sublimation on aluminum plate', 'Supplier model: DSH-12
Catalogue page: 181', NULL, '0', 'assets/supplier/p181-151630.webp'),
('QF-DSH-13', 'qf-dsh-13', 'Black Desk Sign Holder · DSH-13', 'apparel-and-headwear', 'alqoud-catalogue', 'Black Desk Sign Holder. Metal slide plate for your desk can be printed with full color printing. Product Size : 255 x 55 mm. Printing Options : Screen Printing on aluminum plate', 'Black Desk Sign Holder. Metal slide plate for your desk can be printed with full color printing. Product Size : 255 x 55 mm. Printing Options : Screen Printing on aluminum plate', 'Supplier model: DSH-13
Catalogue page: 181', NULL, '0', 'assets/supplier/p181-15139.webp'),
('QF-DSH-07', 'qf-dsh-07', 'Transparent Acrylic Desk Sign Holder with separate stand · DSH-07', 'apparel-and-headwear', 'alqoud-catalogue', 'Transparent Acrylic Desk Sign Holder with separate stand. Product Size : 210 x 50 mm. Printing Options : Digital Printing', 'Transparent Acrylic Desk Sign Holder with separate stand. Product Size : 210 x 50 mm. Printing Options : Digital Printing', 'Supplier model: DSH-07
Catalogue page: 181', NULL, '0', 'assets/supplier/p181-15169.webp'),
('QF-DSH-10', 'qf-dsh-10', 'Transparent Acrylic Desk Sign Holder with separate Silver coloured stand · DSH-10', 'apparel-and-headwear', 'alqoud-catalogue', 'Transparent Acrylic Desk Sign Holder with separate Silver coloured stand. Product Size : 210 x 100 mm. Printing Options : Digital Printing', 'Transparent Acrylic Desk Sign Holder with separate Silver coloured stand. Product Size : 210 x 100 mm. Printing Options : Digital Printing', 'Supplier model: DSH-10
Catalogue page: 181', NULL, '0', 'assets/supplier/p181-151750.webp'),
('QF-DSH-01', 'qf-dsh-01', 'Transparent Acrylic Desk Sign Holder with the stand · DSH-01', 'apparel-and-headwear', 'alqoud-catalogue', 'Transparent Acrylic Desk Sign Holder with the stand. Product Size : Available in 3 different sizes. Printing Options : Digital Printing', 'Transparent Acrylic Desk Sign Holder with the stand. Product Size : Available in 3 different sizes. Printing Options : Digital Printing', 'Supplier model: DSH-01
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15189.webp'),
('QF-DSH-02', 'qf-dsh-02', 'Transparent Acrylic Desk Sign Holder with the stand · DSH-02', 'apparel-and-headwear', 'alqoud-catalogue', 'Transparent Acrylic Desk Sign Holder with the stand. Product Size : Available in 3 different sizes. Printing Options : Digital Printing', 'Transparent Acrylic Desk Sign Holder with the stand. Product Size : Available in 3 different sizes. Printing Options : Digital Printing', 'Supplier model: DSH-02
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15219.webp'),
('QF-DSH-03', 'qf-dsh-03', 'Transparent Acrylic Desk Sign Holder with the stand · DSH-03', 'apparel-and-headwear', 'alqoud-catalogue', 'Transparent Acrylic Desk Sign Holder with the stand. Product Size : Available in 3 different sizes. Printing Options : Digital Printing', 'Transparent Acrylic Desk Sign Holder with the stand. Product Size : Available in 3 different sizes. Printing Options : Digital Printing', 'Supplier model: DSH-03
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15189.webp'),
('QF-WSH-03', 'qf-wsh-03', 'Promotional Giveaways · WSH-03', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Giveaways · WSH-03', 'Promotional Giveaways · WSH-03', 'Supplier model: WSH-03
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15219.webp'),
('QF-WSH-01', 'qf-wsh-01', 'Promotional Giveaways · WSH-01', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Giveaways · WSH-01', 'Promotional Giveaways · WSH-01', 'Supplier model: WSH-01
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15219.webp'),
('QF-WSH-04', 'qf-wsh-04', 'Promotional Giveaways · WSH-04', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Giveaways · WSH-04', 'Promotional Giveaways · WSH-04', 'Supplier model: WSH-04
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15207.webp'),
('QF-WSH-02', 'qf-wsh-02', 'Promotional Giveaways · WSH-02', 'apparel-and-headwear', 'alqoud-catalogue', 'Promotional Giveaways · WSH-02', 'Promotional Giveaways · WSH-02', 'Supplier model: WSH-02
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15207.webp'),
('QF-WSH-06-BK', 'qf-wsh-06-bk', 'Wall Sign Holder · WSH-06-BK', 'apparel-and-headwear', 'alqoud-catalogue', 'Wall Sign Holder. Made from Aluminum material. Product Size : 210 x 105mm. Printing Options : Digital Printing', 'Wall Sign Holder. Made from Aluminum material. Product Size : 210 x 105mm. Printing Options : Digital Printing', 'Supplier model: WSH-06-BK
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15231.webp'),
('QF-WSH-05-SL', 'qf-wsh-05-sl', 'Wall Sign Holder · WSH-05-SL', 'apparel-and-headwear', 'alqoud-catalogue', 'Wall Sign Holder. Made from Aluminum material. Product Size : 210 x 105mm. Printing Options : Digital Printing', 'Wall Sign Holder. Made from Aluminum material. Product Size : 210 x 105mm. Printing Options : Digital Printing', 'Supplier model: WSH-05-SL
Catalogue page: 182', NULL, '0', 'assets/supplier/p182-15259.webp'),
('QF-2044-G', 'qf-2044-g', 'Gold Round Rope Design Metal Badges · 2044-G', 'pins-and-badges', 'alqoud-catalogue', '13 mm Metal Badge', '13 mm Metal Badge', 'Supplier model: 2044-G
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15379.webp');
INSERT INTO incoming_products VALUES
('QF-2045-G', 'qf-2045-g', 'Gold Round Rope Design Metal Badges · 2045-G', 'pins-and-badges', 'alqoud-catalogue', '22 mm Metal Badge', '22 mm Metal Badge', 'Supplier model: 2045-G
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15372.webp'),
('QF-2046-G', 'qf-2046-g', 'Gold Round Rope Design Metal Badges · 2046-G', 'pins-and-badges', 'alqoud-catalogue', '27 mm Metal Badge', '27 mm Metal Badge', 'Supplier model: 2046-G
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15365.webp'),
('QF-2047-G', 'qf-2047-g', 'Gold Round Rope Design Metal Badges · 2047-G', 'pins-and-badges', 'alqoud-catalogue', '37 mm Metal Badge', '37 mm Metal Badge', 'Supplier model: 2047-G
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15358.webp'),
('QF-2048-G', 'qf-2048-g', 'Gold Round Rope Design Metal Badges · 2048-G', 'pins-and-badges', 'alqoud-catalogue', '47 mm Metal Badge', '47 mm Metal Badge', 'Supplier model: 2048-G
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15352.webp'),
('QF-2044-S', 'qf-2044-s', 'Silver Round Rope Design Metal Badges · 2044-S', 'pins-and-badges', 'alqoud-catalogue', '13 mm Metal Badge', '13 mm Metal Badge', 'Supplier model: 2044-S
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15398.webp'),
('QF-2045-S', 'qf-2045-s', 'Silver Round Rope Design Metal Badges · 2045-S', 'pins-and-badges', 'alqoud-catalogue', '22 mm Metal Badge', '22 mm Metal Badge', 'Supplier model: 2045-S
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15412.webp'),
('QF-2046-S', 'qf-2046-s', 'Silver Round Rope Design Metal Badges · 2046-S', 'pins-and-badges', 'alqoud-catalogue', '27 mm Metal Badge', '27 mm Metal Badge', 'Supplier model: 2046-S
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15405.webp'),
('QF-2047-S', 'qf-2047-s', 'Silver Round Rope Design Metal Badges · 2047-S', 'pins-and-badges', 'alqoud-catalogue', '37 mm Metal Badge', '37 mm Metal Badge', 'Supplier model: 2047-S
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15391.webp'),
('QF-2048-S', 'qf-2048-s', 'Silver Round Rope Design Metal Badges · 2048-S', 'pins-and-badges', 'alqoud-catalogue', '47 mm Metal Badge', '47 mm Metal Badge', 'Supplier model: 2048-S
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15385.webp'),
('QF-2044-B', 'qf-2044-b', 'Bronze Round Rope Design Metal Badges · 2044-B', 'pins-and-badges', 'alqoud-catalogue', '13 mm Metal Badge', '13 mm Metal Badge', 'Supplier model: 2044-B
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15432.webp'),
('QF-2046-B', 'qf-2046-b', 'Bronze Round Rope Design Metal Badges · 2046-B', 'pins-and-badges', 'alqoud-catalogue', '27 mm Metal Badge', '27 mm Metal Badge', 'Supplier model: 2046-B
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-15418.webp'),
('QF-2047-B', 'qf-2047-b', 'Bronze Round Rope Design Metal Badges · 2047-B', 'pins-and-badges', 'alqoud-catalogue', '37 mm Metal Badge', '37 mm Metal Badge', 'Supplier model: 2047-B
Catalogue page: 184', NULL, '0', 'assets/supplier/p184-1534601.webp'),
('QF-2040-G', 'qf-2040-g', 'Gold Oval Rope Design Metal Badges · 2040-G', 'pins-and-badges', 'alqoud-catalogue', '22 x 15 mm Metal Badge', '22 x 15 mm Metal Badge', 'Supplier model: 2040-G
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15465.webp'),
('QF-2041-G', 'qf-2041-g', '22 x 15 mm Metal Badge · 2041-G', 'pins-and-badges', 'alqoud-catalogue', '28 x 20 mm Metal Badge', '28 x 20 mm Metal Badge', 'Supplier model: 2041-G
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15458.webp'),
('QF-2042-G', 'qf-2042-g', '28 x 20 mm Metal Badge · 2042-G', 'pins-and-badges', 'alqoud-catalogue', '37 x 26 mm Metal Badge', '37 x 26 mm Metal Badge', 'Supplier model: 2042-G
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15452.webp'),
('QF-2043-G', 'qf-2043-g', '37 x 26 mm Metal Badge · 2043-G', 'pins-and-badges', 'alqoud-catalogue', '47 x 31 mm Metal Badge', '47 x 31 mm Metal Badge', 'Supplier model: 2043-G
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15446.webp'),
('QF-2040-N', 'qf-2040-n', 'Silver Oval Rope Design Metal Badges · 2040-N', 'pins-and-badges', 'alqoud-catalogue', '22 x 15 mm Metal Badge', '22 x 15 mm Metal Badge', 'Supplier model: 2040-N
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15472.webp'),
('QF-2041-N', 'qf-2041-n', '22 x 15 mm Metal Badge · 2041-N', 'pins-and-badges', 'alqoud-catalogue', '28 x 20 mm Metal Badge', '28 x 20 mm Metal Badge', 'Supplier model: 2041-N
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15491.webp'),
('QF-2042-N', 'qf-2042-n', '28 x 20 mm Metal Badge · 2042-N', 'pins-and-badges', 'alqoud-catalogue', '37 x 26 mm Metal Badge', '37 x 26 mm Metal Badge', 'Supplier model: 2042-N
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15484.webp'),
('QF-2043-N', 'qf-2043-n', '37 x 26 mm Metal Badge · 2043-N', 'pins-and-badges', 'alqoud-catalogue', '47 x 31 mm Metal Badge', '47 x 31 mm Metal Badge', 'Supplier model: 2043-N
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15478.webp'),
('QF-2040-B', 'qf-2040-b', 'Bronze Oval Rope Design Metal Badges · 2040-B', 'pins-and-badges', 'alqoud-catalogue', '22 x 15 mm Metal Badge', '22 x 15 mm Metal Badge', 'Supplier model: 2040-B
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15509.webp'),
('QF-2041-B', 'qf-2041-b', '22 x 15 mm Metal Badge · 2041-B', 'pins-and-badges', 'alqoud-catalogue', '28 x 20 mm Metal Badge', '28 x 20 mm Metal Badge', 'Supplier model: 2041-B
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15515.webp'),
('QF-2042-B', 'qf-2042-b', '28 x 20 mm Metal Badge · 2042-B', 'pins-and-badges', 'alqoud-catalogue', '37 x 26 mm Metal Badge', '37 x 26 mm Metal Badge', 'Supplier model: 2042-B
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15502.webp'),
('QF-2043-B', 'qf-2043-b', '37 x 26 mm Metal Badge · 2043-B', 'pins-and-badges', 'alqoud-catalogue', '47 x 31 mm Metal Badge', '47 x 31 mm Metal Badge', 'Supplier model: 2043-B
Catalogue page: 185', NULL, '0', 'assets/supplier/p185-15497.webp'),
('QF-2037-G', 'qf-2037-g', 'Gold Round Flower Design Metal Badges · 2037-G', 'pins-and-badges', 'alqoud-catalogue', '20 mm Metal Badge', '20 mm Metal Badge', 'Supplier model: 2037-G
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15544.webp'),
('QF-2038-G', 'qf-2038-g', 'Gold Round Flower Design Metal Badges · 2038-G', 'pins-and-badges', 'alqoud-catalogue', '25 mm Metal Badge', '25 mm Metal Badge', 'Supplier model: 2038-G
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15537.webp'),
('QF-2039-G', 'qf-2039-g', 'Gold Round Flower Design Metal Badges · 2039-G', 'pins-and-badges', 'alqoud-catalogue', '35 mm Metal Badge', '35 mm Metal Badge', 'Supplier model: 2039-G
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15532.webp'),
('QF-2037-N', 'qf-2037-n', 'Silver Round Flower Design Metal Badges · 2037-N', 'pins-and-badges', 'alqoud-catalogue', '20 mm Metal Badge', '20 mm Metal Badge', 'Supplier model: 2037-N
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15553.webp'),
('QF-2038-N', 'qf-2038-n', 'Silver Round Flower Design Metal Badges · 2038-N', 'pins-and-badges', 'alqoud-catalogue', '25 mm Metal Badge', '25 mm Metal Badge', 'Supplier model: 2038-N
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15550.webp'),
('QF-2039-N', 'qf-2039-n', 'Silver Round Flower Design Metal Badges · 2039-N', 'pins-and-badges', 'alqoud-catalogue', '35 mm Metal Badge', '35 mm Metal Badge', 'Supplier model: 2039-N
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15547.webp'),
('QF-2037-B', 'qf-2037-b', 'Bronze Round Flower Design Metal Badges · 2037-B', 'pins-and-badges', 'alqoud-catalogue', '13 mm Metal Badge', '13 mm Metal Badge', 'Supplier model: 2037-B
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15572.webp'),
('QF-2038-B', 'qf-2038-b', 'Bronze Round Flower Design Metal Badges · 2038-B', 'pins-and-badges', 'alqoud-catalogue', '27 mm Metal Badge', '27 mm Metal Badge', 'Supplier model: 2038-B
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15565.webp'),
('QF-2039-B', 'qf-2039-b', 'Bronze Round Flower Design Metal Badges · 2039-B', 'pins-and-badges', 'alqoud-catalogue', '37 mm Metal Badge', '37 mm Metal Badge', 'Supplier model: 2039-B
Catalogue page: 186', NULL, '0', 'assets/supplier/p186-15559.webp'),
('QF-2029', 'qf-2029', 'Flat Oval Metal Badges · 2029', 'pins-and-badges', 'alqoud-catalogue', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 45 x 20 mm. Printing Options : Digital Printing with Epoxy. Laser Markings', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 45 x 20 mm. Printing Options : Digital Printing with Epoxy. Laser Markings', 'Supplier model: 2029
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15580.webp'),
('QF-2028', 'qf-2028', 'Flat Oval Metal Badges · 2028', 'pins-and-badges', 'alqoud-catalogue', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 35 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 35 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2028
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15589.webp'),
('QF-2027', 'qf-2027', 'Flat Oval Metal Badges · 2027', 'pins-and-badges', 'alqoud-catalogue', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 25 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 25 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2027
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15598.webp'),
('QF-2033', 'qf-2033', 'Flat Oval Metal Badges · 2033', 'pins-and-badges', 'alqoud-catalogue', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 25 x 18 mm. Printing Options : Digital Printing with Epoxy', 'Flat Oval Metal Badges. Backside Options : Pin, Butterfly Clutch or Magnet. Product Size : 25 x 18 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2033
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15607.webp'),
('QF-2026-G', 'qf-2026-g', 'Metal badge · 2026-G', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2026-G
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15718.webp'),
('QF-2083-G', 'qf-2083-g', 'Metal badge · 2083-G', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2083-G
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15724.webp'),
('QF-2025-G', 'qf-2025-g', 'Metal badge · 2025-G', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2025-G
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15727.webp'),
('QF-2024-G', 'qf-2024-g', 'Metal badge · 2024-G', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2024-G
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15730.webp'),
('QF-2034-G', 'qf-2034-g', 'Metal badge · 2034-G', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2034-G
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15733.webp'),
('QF-2026-SS', 'qf-2026-ss', 'Metal badge · 2026-SS', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2026-SS
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15686.webp'),
('QF-2083-SS', 'qf-2083-ss', 'Metal badge · 2083-SS', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2083-SS
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15692.webp'),
('QF-2025-N', 'qf-2025-n', 'Metal badge · 2025-N', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2025-N
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15698.webp'),
('QF-2024-N', 'qf-2024-n', 'Metal badge · 2024-N', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2024-N
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15705.webp'),
('QF-2034-N', 'qf-2034-n', 'Metal badge · 2034-N', 'pins-and-badges', 'alqoud-catalogue', 'Product Size', 'Product Size', 'Supplier model: 2034-N
Catalogue page: 187', NULL, '0', 'assets/supplier/p187-15712.webp'),
('QF-2030-22G', 'qf-2030-22g', 'Metal badge · 2030-22G', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2030-22G', 'Metal badge · 2030-22G', 'Supplier model: 2030-22G
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15767.webp'),
('QF-2030-22N', 'qf-2030-22n', 'Metal badge · 2030-22N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2030-22N', 'Metal badge · 2030-22N', 'Supplier model: 2030-22N
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15764.webp'),
('QF-2030-18G', 'qf-2030-18g', 'Metal badge · 2030-18G', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2030-18G', 'Metal badge · 2030-18G', 'Supplier model: 2030-18G
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15751.webp'),
('QF-2030-18N', 'qf-2030-18n', 'Metal badge · 2030-18N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2030-18N', 'Metal badge · 2030-18N', 'Supplier model: 2030-18N
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15751.webp'),
('QF-LP-101N30', 'qf-lp-101n30', 'Metal badge · LP-101N30', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · LP-101N30', 'Metal badge · LP-101N30', 'Supplier model: LP-101N30
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15806.webp'),
('QF-2115', 'qf-2115', 'Round Shaped Gold Metal Badges · 2115', 'pins-and-badges', 'alqoud-catalogue', 'Round Shaped Gold Metal Badges. Optional Backside attachment. Product Size : 20 mm (dia). Printing Options : Digital Printing with Epoxy', 'Round Shaped Gold Metal Badges. Optional Backside attachment. Product Size : 20 mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 2115
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15830.webp'),
('QF-2106', 'qf-2106', 'Heart Metal Badges · 2106', 'pins-and-badges', 'alqoud-catalogue', 'Heart Metal Badges. Optional Backside attachment. Product Size : 30 x 32 mm. Printing Options : Digital Printing with Epoxy', 'Heart Metal Badges. Optional Backside attachment. Product Size : 30 x 32 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2106
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15861.webp'),
('QF-2082', 'qf-2082', 'I Love Design Metal Badges · 2082', 'pins-and-badges', 'alqoud-catalogue', 'I Love Design Metal Badges. Backside with Butterfly Clutch. Product Size : 20 x 30 mm. Printing Options : Digital Printing with Epoxy', 'I Love Design Metal Badges. Backside with Butterfly Clutch. Product Size : 20 x 30 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2082
Catalogue page: 188', NULL, '0', 'assets/supplier/p188-15741.webp'),
('QF-2094-G-UAE', 'qf-2094-g-uae', 'UAE Flag with Round Metal Badges · 2094-G-UAE', 'pins-and-badges', 'alqoud-catalogue', 'UAE Flag with Round Metal Badges. Optional Backside butterfly clutch or magnet attachment. Product Size : 25 x 35 mm. Printing Options : Digital Printing with Epoxy', 'UAE Flag with Round Metal Badges. Optional Backside butterfly clutch or magnet attachment. Product Size : 25 x 35 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2094-G-UAE
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15924.webp'),
('QF-2094', 'qf-2094', 'Flag with Round Metal Badges · 2094', 'pins-and-badges', 'alqoud-catalogue', 'Flag with Round Metal Badges. Optional Backside butterfly clutch or magnet attachment. Product Size : 25 x 35 mm. Printing Options : Digital Printing with Epoxy', 'Flag with Round Metal Badges. Optional Backside butterfly clutch or magnet attachment. Product Size : 25 x 35 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2094
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15912.webp'),
('QF-2049', 'qf-2049', 'Arched Shaped Metal Badges · 2049', 'pins-and-badges', 'alqoud-catalogue', 'Arched Shaped Metal Badges. Backside with Butterfly Clutch. Product Size : 30 x 30 mm. Printing Options : Digital Printing with Epoxy', 'Arched Shaped Metal Badges. Backside with Butterfly Clutch. Product Size : 30 x 30 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2049
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15930.webp'),
('QF-2053-N', 'qf-2053-n', 'Pins And Badges · 2053-N', 'pins-and-badges', 'alqoud-catalogue', 'Pins And Badges · 2053-N', 'Pins And Badges · 2053-N', 'Supplier model: 2053-N
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15901.webp'),
('QF-2092', 'qf-2092', 'Flag Metal Badges · 2092', 'pins-and-badges', 'alqoud-catalogue', 'Flag Metal Badges. Backside with Butterfly Clutch. Product Size : 20 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Flag Metal Badges. Backside with Butterfly Clutch. Product Size : 20 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2092
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15951.webp'),
('QF-2091', 'qf-2091', 'Flag Metal Badges · 2091', 'pins-and-badges', 'alqoud-catalogue', 'Flag Metal Badges. Backside with Butterfly Clutch. Product Size : 20 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Flag Metal Badges. Backside with Butterfly Clutch. Product Size : 20 x 15 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2091
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15976.webp'),
('QF-2031', 'qf-2031', 'Rectangular Shaped Metal Badges · 2031', 'pins-and-badges', 'alqoud-catalogue', 'Rectangular Shaped Metal Badges. Backside with Butterfly Clutch. Product Size : 30 x 17 mm. Printing Options : Digital Printing with Epoxy', 'Rectangular Shaped Metal Badges. Backside with Butterfly Clutch. Product Size : 30 x 17 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2031
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15939.webp'),
('QF-2081', 'qf-2081', 'Two-Flag Metal Badges · 2081', 'pins-and-badges', 'alqoud-catalogue', 'Two-Flag Metal Badges. Backside with Butterfly Clutch. Product Size : 35 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Two-Flag Metal Badges. Backside with Butterfly Clutch. Product Size : 35 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2081
Catalogue page: 189', NULL, '0', 'assets/supplier/p189-15985.webp'),
('QF-NDB-21', 'qf-ndb-21', 'UAE Flag Metal Badge · NDB-21', 'pins-and-badges', 'alqoud-catalogue', 'UAE Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 35 x 20 mm', 'UAE Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 35 x 20 mm', 'Supplier model: NDB-21
Catalogue page: 190', NULL, '0', 'assets/supplier/p190-16038.webp'),
('QF-NDB-19-W', 'qf-ndb-19-w', 'UAE National Brand Metal Badge · NDB-19-W', 'pins-and-badges', 'alqoud-catalogue', 'UAE National Brand Metal Badge. Debossed design with colour filling.Backside magnet attachment. Product Size : 39 x 29 mm', 'UAE National Brand Metal Badge. Debossed design with colour filling.Backside magnet attachment. Product Size : 39 x 29 mm', 'Supplier model: NDB-19-W
Catalogue page: 190', NULL, '0', 'assets/supplier/p190-16027.webp'),
('QF-2101', 'qf-2101', 'Dubai Metal Badge · 2101', 'pins-and-badges', 'alqoud-catalogue', 'Dubai Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 50 x 21 mm', 'Dubai Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 50 x 21 mm', 'Supplier model: 2101
Catalogue page: 190', NULL, '0', 'assets/supplier/p190-160470.webp'),
('QF-2115-GR', 'qf-2115-gr', 'Gold Metal Badge with enamel green round design · 2115-GR', 'pins-and-badges', 'alqoud-catalogue', 'Gold Metal Badge with enamel green round design. Backside gold magnet attachment. Product Size : 19 mm (dia)', 'Gold Metal Badge with enamel green round design. Backside gold magnet attachment. Product Size : 19 mm (dia)', 'Supplier model: 2115-GR
Catalogue page: 190', NULL, '0', 'assets/supplier/p190-16099.webp'),
('QF-LP-FLN40-KSA', 'qf-lp-fln40-ksa', 'KSA Flag Metal Badge · LP-FLN40-KSA', 'pins-and-badges', 'alqoud-catalogue', 'KSA Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 40 x 20 mm', 'KSA Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 40 x 20 mm', 'Supplier model: LP-FLN40-KSA
Catalogue page: 190', NULL, '0', 'assets/supplier/p190-16076.webp'),
('QF-LP-FWM10-KSA', 'qf-lp-fwm10-ksa', 'KSA Flag Metal Badge · LP-FWM10-KSA', 'pins-and-badges', 'alqoud-catalogue', 'KSA Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 20 x 17 mm', 'KSA Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 20 x 17 mm', 'Supplier model: LP-FWM10-KSA
Catalogue page: 190', NULL, '0', 'assets/supplier/p190-160870.webp'),
('QF-NDB-16', 'qf-ndb-16', 'UAE Flag Metal Badge · NDB-16', 'pins-and-badges', 'alqoud-catalogue', 'UAE Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 30 x 30 mm', 'UAE Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 30 x 30 mm', 'Supplier model: NDB-16
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-162280.webp'),
('QF-NDB-17', 'qf-ndb-17', 'UAE Flag Metal Badge · NDB-17', 'pins-and-badges', 'alqoud-catalogue', 'UAE Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 40 x 30 mm', 'UAE Flag Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 40 x 30 mm', 'Supplier model: NDB-17
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-162390.webp'),
('QF-NDB-18', 'qf-ndb-18', 'UAE Flag Ribbon Metal Badges · NDB-18', 'pins-and-badges', 'alqoud-catalogue', 'UAE Flag Ribbon Metal Badges. Debossed design with colour filling. Backside magnet attachment. Product Size : 28 x 45 mm', 'UAE Flag Ribbon Metal Badges. Debossed design with colour filling. Backside magnet attachment. Product Size : 28 x 45 mm', 'Supplier model: NDB-18
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-162570.webp'),
('QF-2102', 'qf-2102', 'UAE Peace Sign Metal Badge · 2102', 'pins-and-badges', 'alqoud-catalogue', 'UAE Peace Sign Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 28 x 35 mm', 'UAE Peace Sign Metal Badge. Debossed design with colour filling. Backside magnet attachment. Product Size : 28 x 35 mm', 'Supplier model: 2102
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16251.webp'),
('QF-2014-N', 'qf-2014-n', 'Metal badge · 2014-N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2014-N', 'Metal badge · 2014-N', 'Supplier model: 2014-N
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16190.webp'),
('QF-2010-N', 'qf-2010-n', 'Metal badge · 2010-N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2010-N', 'Metal badge · 2010-N', 'Supplier model: 2010-N
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16208.webp'),
('QF-2013-N', 'qf-2013-n', 'Metal badge · 2013-N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2013-N', 'Metal badge · 2013-N', 'Supplier model: 2013-N
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16178.webp'),
('QF-2011-N', 'qf-2011-n', 'Metal badge · 2011-N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2011-N', 'Metal badge · 2011-N', 'Supplier model: 2011-N
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16184.webp'),
('QF-2010-G', 'qf-2010-g', 'Metal badge · 2010-G', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2010-G', 'Metal badge · 2010-G', 'Supplier model: 2010-G
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16263.webp'),
('QF-2012-N', 'qf-2012-n', 'Metal badge · 2012-N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2012-N', 'Metal badge · 2012-N', 'Supplier model: 2012-N
Catalogue page: 191', NULL, '0', 'assets/supplier/p191-16169.webp'),
('QF-2065', 'qf-2065', 'Promotional Medal · 2065', 'pins-and-badges', 'alqoud-catalogue', 'Promotional Medal. Available in Gold/Silver/Bronze. Optional Ribbon. Product Size : 65 mm, Printing Options : Digital Printing with Epoxy', 'Promotional Medal. Available in Gold/Silver/Bronze. Optional Ribbon. Product Size : 65 mm, Printing Options : Digital Printing with Epoxy', 'Supplier model: 2065
Catalogue page: 192', NULL, '0', 'assets/supplier/p192-16282.webp');
INSERT INTO incoming_products VALUES
('QF-2065-G', 'qf-2065-g', 'Metal badge · 2065-G', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065-G', 'Metal badge · 2065-G', 'Supplier model: 2065-G
Catalogue page: 192', NULL, '0', 'assets/supplier/p192-16306.webp'),
('QF-2065-N', 'qf-2065-n', 'Metal badge · 2065-N', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065-N', 'Metal badge · 2065-N', 'Supplier model: 2065-N
Catalogue page: 192', NULL, '0', 'assets/supplier/p192-16318.webp'),
('QF-2065-B', 'qf-2065-b', 'Metal badge · 2065-B', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065-B', 'Metal badge · 2065-B', 'Supplier model: 2065-B
Catalogue page: 192', NULL, '0', 'assets/supplier/p192-16312.webp'),
('QF-2064', 'qf-2064', 'Promotional Medal · 2064', 'pins-and-badges', 'alqoud-catalogue', 'Promotional Medal. Available in Gold/Silver/Bronze. Optional Ribbon. Product Size : 50 mm, Printing Options : Digital Printing with Epoxy', 'Promotional Medal. Available in Gold/Silver/Bronze. Optional Ribbon. Product Size : 50 mm, Printing Options : Digital Printing with Epoxy', 'Supplier model: 2064
Catalogue page: 192', NULL, '0', 'assets/supplier/p192-16330.webp'),
('QF-2065R-UAE', 'qf-2065r-uae', 'Metal badge · 2065R-UAE', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065R-UAE', 'Metal badge · 2065R-UAE', 'Supplier model: 2065R-UAE
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16388.webp'),
('QF-2065R-KSA', 'qf-2065r-ksa', 'Metal badge · 2065R-KSA', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065R-KSA', 'Metal badge · 2065R-KSA', 'Supplier model: 2065R-KSA
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16405.webp'),
('QF-2065R-OM', 'qf-2065r-om', 'Metal badge · 2065R-OM', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065R-OM', 'Metal badge · 2065R-OM', 'Supplier model: 2065R-OM
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16399.webp'),
('QF-2065R-QT', 'qf-2065r-qt', 'Metal badge · 2065R-QT', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065R-QT', 'Metal badge · 2065R-QT', 'Supplier model: 2065R-QT
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16394.webp'),
('QF-2065R-BH', 'qf-2065r-bh', 'Metal badge · 2065R-BH', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2065R-BH', 'Metal badge · 2065R-BH', 'Supplier model: 2065R-BH
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16394.webp'),
('QF-2067', 'qf-2067', 'Metal badge · 2067', 'pins-and-badges', 'alqoud-catalogue', 'Metal badge · 2067', 'Metal badge · 2067', 'Supplier model: 2067
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-1643701.webp'),
('QF-2080', 'qf-2080', 'Gold plated Flag and Medal Metal Badge · 2080', 'pins-and-badges', 'alqoud-catalogue', 'Gold plated Flag and Medal Metal Badge. Backside with Pin attachment. Product Size : Top Area : 45 x 25 mm. Round Area : 42 mm (dia). Printing Options : Digital Printing with Epoxy', 'Gold plated Flag and Medal Metal Badge. Backside with Pin attachment. Product Size : Top Area : 45 x 25 mm. Round Area : 42 mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 2080
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16451.webp'),
('QF-2084-N', 'qf-2084-n', 'Silver Plated Pin Medal · 2084-N', 'pins-and-badges', 'alqoud-catalogue', 'Silver Plated Pin Medal. Backside with Pin attachment. Product Size : Top Area : 50 x 15 mm. Round Area : 55 mm (dia). Printing Options : Digital Printing with Epoxy', 'Silver Plated Pin Medal. Backside with Pin attachment. Product Size : Top Area : 50 x 15 mm. Round Area : 55 mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 2084-N
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16478.webp'),
('QF-2055', 'qf-2055', 'Medal Pin Badges · 2055', 'pins-and-badges', 'alqoud-catalogue', 'Medal Pin Badges. Backside with Pin attachment. Product Size : 45 mm (dia). Printing Options : Digital Printing with Epoxy', 'Medal Pin Badges. Backside with Pin attachment. Product Size : 45 mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 2055
Catalogue page: 193', NULL, '0', 'assets/supplier/p193-16457.webp'),
('QF-P194-CUSTOM-MADE-MEDALS', 'qf-p194-custom-made-medals', 'Custom Made Medals', 'pins-and-badges', 'alqoud-catalogue', 'Custom Made Medals', 'Custom Made Medals', 'Catalogue page: 194', NULL, '0', 'assets/supplier/p194-1648301.webp'),
('QF-INB-12', 'qf-inb-12', 'Rectangular Plastic Base Name Badges with Aluminum Plate · INB-12', 'id-solutions', 'alqoud-catalogue', 'Rectangular Plastic Base Name Badges with Aluminum Plate. Optional Backside pin or magnet attachment. Product Size : 80 x 30 mm. Printing Options : Sublimation', 'Rectangular Plastic Base Name Badges with Aluminum Plate. Optional Backside pin or magnet attachment. Product Size : 80 x 30 mm. Printing Options : Sublimation', 'Supplier model: INB-12
Catalogue page: 196', NULL, '0', 'assets/supplier/p196-16701.webp'),
('QF-INB-7000', 'qf-inb-7000', 'Window Insert Plastic Reusable Name Badges · INB-7000', 'id-solutions', 'alqoud-catalogue', 'Window Insert Plastic Reusable Name Badges. Plastic Base with Backside Magnet attachment. Product Size : 78 x 32 mm. Printing Options : Digital Printing', 'Window Insert Plastic Reusable Name Badges. Plastic Base with Backside Magnet attachment. Product Size : 78 x 32 mm. Printing Options : Digital Printing', 'Supplier model: INB-7000
Catalogue page: 197', NULL, '0', 'assets/supplier/p197-16746.webp'),
('QF-INB-7001', 'qf-inb-7001', 'Window Insert Plastic Reusable Name Badges · INB-7001', 'id-solutions', 'alqoud-catalogue', 'Window Insert Plastic Reusable Name Badges. Plastic Base with Backside Magnet attachment. Product Size : 78 x 32 mm. Printing Options : Digital Printing', 'Window Insert Plastic Reusable Name Badges. Plastic Base with Backside Magnet attachment. Product Size : 78 x 32 mm. Printing Options : Digital Printing', 'Supplier model: INB-7001
Catalogue page: 197', NULL, '0', 'assets/supplier/p197-16752.webp'),
('QF-INB-05', 'qf-inb-05', 'Aluminum Reusable Insert Name Badge · INB-05', 'id-solutions', 'alqoud-catalogue', 'Aluminum Reusable Insert Name Badge. Optional Backside pin or magnet attachment. Product Size : 73 x 38 mm. Window Size : 63 x 12 mm. Printing Options : Sublimation', 'Aluminum Reusable Insert Name Badge. Optional Backside pin or magnet attachment. Product Size : 73 x 38 mm. Window Size : 63 x 12 mm. Printing Options : Sublimation', 'Supplier model: INB-05
Catalogue page: 197', NULL, '0', 'assets/supplier/p197-16758.webp'),
('QF-2032', 'qf-2032', 'Window Insert Reusable Insert Name Badge · 2032', 'id-solutions', 'alqoud-catalogue', 'Window Insert Reusable Insert Name Badge. Optional Backside pin or magnet attachment. Product Size : 68 x 33 mm. Window Size : 63 x 13 mm. Printing Options : UV Printing, Screen Printing', 'Window Insert Reusable Insert Name Badge. Optional Backside pin or magnet attachment. Product Size : 68 x 33 mm. Window Size : 63 x 13 mm. Printing Options : UV Printing, Screen Printing', 'Supplier model: 2032
Catalogue page: 197', NULL, '0', 'assets/supplier/p197-16791.webp'),
('QF-2063-N', 'qf-2063-n', 'Metal Injected Name Badges · 2063-N', 'id-solutions', 'alqoud-catalogue', 'Metal Injected Name Badges. Optional Backside pin or magnet attachment. Product Size : 78 x 27 mm. Printing Options : Sublimation on metal plate, Digital Printing with Epoxy', 'Metal Injected Name Badges. Optional Backside pin or magnet attachment. Product Size : 78 x 27 mm. Printing Options : Sublimation on metal plate, Digital Printing with Epoxy', 'Supplier model: 2063-N
Catalogue page: 197', NULL, '0', 'assets/supplier/p197-16791.webp'),
('QF-INB-08', 'qf-inb-08', 'Lens Cover Rectangular Name Badges · INB-08', 'id-solutions', 'alqoud-catalogue', 'Lens Cover Rectangular Name Badges. Optional Backside pin or magnet attachment. Product Size : 80 x40 mm. Printing Options : Sublimation', 'Lens Cover Rectangular Name Badges. Optional Backside pin or magnet attachment. Product Size : 80 x40 mm. Printing Options : Sublimation', 'Supplier model: INB-08
Catalogue page: 198', NULL, '0', 'assets/supplier/p198-16862.webp'),
('QF-INB-09', 'qf-inb-09', 'Lens Cover Oval Name Badges · INB-09', 'id-solutions', 'alqoud-catalogue', 'Lens Cover Oval Name Badges. Optional Backside pin or magnet attachment. Product Size : 68 x 45 mm. Printing Options : Sublimation', 'Lens Cover Oval Name Badges. Optional Backside pin or magnet attachment. Product Size : 68 x 45 mm. Printing Options : Sublimation', 'Supplier model: INB-09
Catalogue page: 198', NULL, '0', 'assets/supplier/p198-16839.webp'),
('QF-INB-03', 'qf-inb-03', 'Lens Cover Rectangular Name Badges · INB-03', 'id-solutions', 'alqoud-catalogue', 'Lens Cover Rectangular Name Badges. Optional Backside pin or magnet attachment. Product Size : 80 x 30 mm. Printing Options : Sublimation', 'Lens Cover Rectangular Name Badges. Optional Backside pin or magnet attachment. Product Size : 80 x 30 mm. Printing Options : Sublimation', 'Supplier model: INB-03
Catalogue page: 198', NULL, '0', 'assets/supplier/p198-16851.webp'),
('QF-2087', 'qf-2087', 'Metal Injected Name Badge · 2087', 'id-solutions', 'alqoud-catalogue', 'Metal Injected Name Badge. Optional Backside pin or magnet attachment. Product Size : 72 x 17 mm. Printing Options : Sublimation on metal plate, Digital Printing with Epoxy', 'Metal Injected Name Badge. Optional Backside pin or magnet attachment. Product Size : 72 x 17 mm. Printing Options : Sublimation on metal plate, Digital Printing with Epoxy', 'Supplier model: 2087
Catalogue page: 198', NULL, '0', 'assets/supplier/p198-16926.webp'),
('QF-2062', 'qf-2062', 'PVC Injected Oval Name Badges · 2062', 'id-solutions', 'alqoud-catalogue', 'PVC Injected Oval Name Badges. Optional Backside pin or magnet attachment. Product Size : 80 x 25 mm. Printing Options : Digital Printing with Epoxy', 'PVC Injected Oval Name Badges. Optional Backside pin or magnet attachment. Product Size : 80 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2062
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-16952.webp'),
('QF-2059-G', 'qf-2059-g', '70 x 35 mm · 2059-G', 'id-solutions', 'alqoud-catalogue', '70 x 35 mm', '70 x 35 mm', 'Supplier model: 2059-G
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-16973.webp'),
('QF-2060-G', 'qf-2060-g', '60 x 30 mm · 2060-G', 'id-solutions', 'alqoud-catalogue', '60 x 30 mm', '60 x 30 mm', 'Supplier model: 2060-G
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-16979.webp'),
('QF-2061-G', 'qf-2061-g', '40 x 20 mm · 2061-G', 'id-solutions', 'alqoud-catalogue', '40 x 20 mm', '40 x 20 mm', 'Supplier model: 2061-G
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-16985.webp'),
('QF-2059-N', 'qf-2059-n', '70 x 35 mm · 2059-N', 'id-solutions', 'alqoud-catalogue', '70 x 35 mm', '70 x 35 mm', 'Supplier model: 2059-N
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-16991.webp'),
('QF-2060-N', 'qf-2060-n', '60 x 30 mm · 2060-N', 'id-solutions', 'alqoud-catalogue', '60 x 30 mm', '60 x 30 mm', 'Supplier model: 2060-N
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-16997.webp'),
('QF-2061-N', 'qf-2061-n', '40 x 20 mm · 2061-N', 'id-solutions', 'alqoud-catalogue', '40 x 20 mm', '40 x 20 mm', 'Supplier model: 2061-N
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-17004.webp'),
('QF-2056-G', 'qf-2056-g', '50 mm · 2056-G', 'id-solutions', 'alqoud-catalogue', '50 mm · 2056-G', '50 mm · 2056-G', 'Supplier model: 2056-G
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-17031.webp'),
('QF-2058-G', 'qf-2058-g', '30 mm · 2058-G', 'id-solutions', 'alqoud-catalogue', '30 mm · 2058-G', '30 mm · 2058-G', 'Supplier model: 2058-G
Catalogue page: 199', NULL, '0', 'assets/supplier/p199-17037.webp'),
('QF-2023', 'qf-2023', 'Shiny Metal Name Badges · 2023', 'id-solutions', 'alqoud-catalogue', 'Shiny Metal Name Badges. Optional Backside pin or magnet attachment. Product Size : 75 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Shiny Metal Name Badges. Optional Backside pin or magnet attachment. Product Size : 75 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2023
Catalogue page: 200', NULL, '0', 'assets/supplier/p200-17069.webp'),
('QF-2076', 'qf-2076', 'Metal Oval Name Badges · 2076', 'id-solutions', 'alqoud-catalogue', 'Metal Oval Name Badges. Optional Backside pin or magnet attachment. Product Size : 70 x 40 mm. Printing Options : Digital Printing with Epoxy', 'Metal Oval Name Badges. Optional Backside pin or magnet attachment. Product Size : 70 x 40 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2076
Catalogue page: 200', NULL, '0', 'assets/supplier/p200-17051.webp'),
('QF-2019', 'qf-2019', 'Matte Aluminum Name Badges · 2019', 'id-solutions', 'alqoud-catalogue', 'Matte Aluminum Name Badges. Optional Backside pin or magnet attachment. Product Size : 75 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Matte Aluminum Name Badges. Optional Backside pin or magnet attachment. Product Size : 75 x 25 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 2019
Catalogue page: 200', NULL, '0', 'assets/supplier/p200-17081.webp'),
('QF-LP-EA001', 'qf-lp-ea001', 'Gold Brass Metal Name Badges with Safety Pin · LP-EA001', 'id-solutions', 'alqoud-catalogue', 'Gold Brass Metal Name Badges with Safety Pin. Product Size : 60 x 20 mm. Printing Options : Laser Engraving', 'Gold Brass Metal Name Badges with Safety Pin. Product Size : 60 x 20 mm. Printing Options : Laser Engraving', 'Supplier model: LP-EA001
Catalogue page: 200', NULL, '0', 'assets/supplier/p200-17122.webp'),
('QF-INB-04', 'qf-inb-04', 'Reusable Acrylic Name Badges · INB-04', 'id-solutions', 'alqoud-catalogue', 'Reusable Acrylic Name Badges. Backside with pin or magnet attachment. Product Size : 75 x 40 mm. Printing Options : Digital Printing', 'Reusable Acrylic Name Badges. Backside with pin or magnet attachment. Product Size : 75 x 40 mm. Printing Options : Digital Printing', 'Supplier model: INB-04
Catalogue page: 201', NULL, '0', 'assets/supplier/p201-17154.webp'),
('QF-INB-07', 'qf-inb-07', 'Reusable Acrylic Name Badges · INB-07', 'id-solutions', 'alqoud-catalogue', 'Reusable Acrylic Name Badges. Backside with clip and pin attachment. Product Size : 50 x 40 mm. Printing Options : Digital Printing', 'Reusable Acrylic Name Badges. Backside with clip and pin attachment. Product Size : 50 x 40 mm. Printing Options : Digital Printing', 'Supplier model: INB-07
Catalogue page: 201', NULL, '0', 'assets/supplier/p201-17143.webp'),
('QF-INB-02', 'qf-inb-02', 'Reusable Acrylic Name Badges · INB-02', 'id-solutions', 'alqoud-catalogue', 'Reusable Acrylic Name Badges. Backside with pin or magnet attachment. Product Size : 70 x 25 mm. Printing Options : Digital Printing', 'Reusable Acrylic Name Badges. Backside with pin or magnet attachment. Product Size : 70 x 25 mm. Printing Options : Digital Printing', 'Supplier model: INB-02
Catalogue page: 201', NULL, '0', 'assets/supplier/p201-17166.webp'),
('QF-INB-06', 'qf-inb-06', 'Reusable Acrylic Name Badges · INB-06', 'id-solutions', 'alqoud-catalogue', 'Reusable Acrylic Name Badges. Backside with pin or magnet attachment. Product Size : 70 x 25 mm. Printing Options : Digital Printing', 'Reusable Acrylic Name Badges. Backside with pin or magnet attachment. Product Size : 70 x 25 mm. Printing Options : Digital Printing', 'Supplier model: INB-06
Catalogue page: 201', NULL, '0', 'assets/supplier/p201-17178.webp'),
('QF-2021BMG-BK', 'qf-2021bmg-bk', 'Name badge · 2021BMG-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BMG-BK', 'Name badge · 2021BMG-BK', 'Supplier model: 2021BMG-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50691.webp'),
('QF-2021SMG-BK', 'qf-2021smg-bk', 'Name badge · 2021SMG-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SMG-BK', 'Name badge · 2021SMG-BK', 'Supplier model: 2021SMG-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50692.webp'),
('QF-2021BSG-BK', 'qf-2021bsg-bk', 'Name badge · 2021BSG-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BSG-BK', 'Name badge · 2021BSG-BK', 'Supplier model: 2021BSG-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50693.webp'),
('QF-2021SSG-BK', 'qf-2021ssg-bk', 'Name badge · 2021SSG-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SSG-BK', 'Name badge · 2021SSG-BK', 'Supplier model: 2021SSG-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50694.webp'),
('QF-2021BMS-BK', 'qf-2021bms-bk', 'Name badge · 2021BMS-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BMS-BK', 'Name badge · 2021BMS-BK', 'Supplier model: 2021BMS-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50695.webp'),
('QF-2021SMS-BK', 'qf-2021sms-bk', 'Name badge · 2021SMS-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SMS-BK', 'Name badge · 2021SMS-BK', 'Supplier model: 2021SMS-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50696.webp'),
('QF-2021BSS-BK', 'qf-2021bss-bk', 'Name badge · 2021BSS-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BSS-BK', 'Name badge · 2021BSS-BK', 'Supplier model: 2021BSS-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50697.webp'),
('QF-2021SSS-BK', 'qf-2021sss-bk', 'Name badge · 2021SSS-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SSS-BK', 'Name badge · 2021SSS-BK', 'Supplier model: 2021SSS-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50698.webp'),
('QF-2021BBL-W', 'qf-2021bbl-w', 'Name badge · 2021BBL-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BBL-W', 'Name badge · 2021BBL-W', 'Supplier model: 2021BBL-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50699.webp'),
('QF-2021SBL-W', 'qf-2021sbl-w', 'Name badge · 2021SBL-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SBL-W', 'Name badge · 2021SBL-W', 'Supplier model: 2021SBL-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50700.webp'),
('QF-2021BR-W', 'qf-2021br-w', 'Name badge · 2021BR-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BR-W', 'Name badge · 2021BR-W', 'Supplier model: 2021BR-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50701.webp'),
('QF-2021SR-W', 'qf-2021sr-w', 'Name badge · 2021SR-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SR-W', 'Name badge · 2021SR-W', 'Supplier model: 2021SR-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50702.webp'),
('QF-2021BGR-W', 'qf-2021bgr-w', 'Name badge · 2021BGR-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BGR-W', 'Name badge · 2021BGR-W', 'Supplier model: 2021BGR-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50703.webp'),
('QF-2021SGR-W', 'qf-2021sgr-w', 'Name badge · 2021SGR-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SGR-W', 'Name badge · 2021SGR-W', 'Supplier model: 2021SGR-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50704.webp'),
('QF-2021BBK-W', 'qf-2021bbk-w', 'Name badge · 2021BBK-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BBK-W', 'Name badge · 2021BBK-W', 'Supplier model: 2021BBK-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50705.webp'),
('QF-2021SBK-W', 'qf-2021sbk-w', 'Name badge · 2021SBK-W', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SBK-W', 'Name badge · 2021SBK-W', 'Supplier model: 2021SBK-W
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50706.webp'),
('QF-2021BW-R', 'qf-2021bw-r', 'Name badge · 2021BW-R', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BW-R', 'Name badge · 2021BW-R', 'Supplier model: 2021BW-R
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50707.webp'),
('QF-2021SW-R', 'qf-2021sw-r', 'Name badge · 2021SW-R', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SW-R', 'Name badge · 2021SW-R', 'Supplier model: 2021SW-R
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50708.webp'),
('QF-2021BW-GR', 'qf-2021bw-gr', 'Name badge · 2021BW-GR', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BW-GR', 'Name badge · 2021BW-GR', 'Supplier model: 2021BW-GR
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50709.webp'),
('QF-2021SW-GR', 'qf-2021sw-gr', 'Name badge · 2021SW-GR', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SW-GR', 'Name badge · 2021SW-GR', 'Supplier model: 2021SW-GR
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50710.webp'),
('QF-2021BW-BK', 'qf-2021bw-bk', 'Name badge · 2021BW-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BW-BK', 'Name badge · 2021BW-BK', 'Supplier model: 2021BW-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50711.webp'),
('QF-2021SW-BK', 'qf-2021sw-bk', 'Name badge · 2021SW-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SW-BK', 'Name badge · 2021SW-BK', 'Supplier model: 2021SW-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50712.webp'),
('QF-2021BY-BK', 'qf-2021by-bk', 'Name badge · 2021BY-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021BY-BK', 'Name badge · 2021BY-BK', 'Supplier model: 2021BY-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50713.webp'),
('QF-2021SY-BK', 'qf-2021sy-bk', 'Name badge · 2021SY-BK', 'id-solutions', 'alqoud-catalogue', 'Name badge · 2021SY-BK', 'Name badge · 2021SY-BK', 'Supplier model: 2021SY-BK
Catalogue page: 202', NULL, '0', 'assets/supplier/p202-50714.webp'),
('QF-P203-CUSTOM-MADE-BAMBOO-NAME-BADGES', 'qf-p203-custom-made-bamboo-name-badges', 'Custom-made Bamboo Name Badges', 'id-solutions', 'alqoud-catalogue', 'Custom-made Bamboo Name Badges', 'Custom-made Bamboo Name Badges', 'Catalogue page: 203', NULL, '0', 'assets/supplier/p203-17345.webp'),
('QF-2016-A', 'qf-2016-a', 'Name badge attachment · 2016-A', 'id-solutions', 'alqoud-catalogue', 'Size : 45 x 13 mm Magnet accessories', 'Size : 45 x 13 mm Magnet accessories', 'Supplier model: 2016-A
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17518.webp'),
('QF-2016-J', 'qf-2016-j', 'Name badge attachment · 2016-J', 'id-solutions', 'alqoud-catalogue', 'Size : 45 x 13 mm Magnet accessories', 'Size : 45 x 13 mm Magnet accessories', 'Supplier model: 2016-J
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17504.webp'),
('QF-2016-C', 'qf-2016-c', 'Name badge attachment · 2016-C', 'id-solutions', 'alqoud-catalogue', 'Size : 33 x 13 mm Magnet accessories', 'Size : 33 x 13 mm Magnet accessories', 'Supplier model: 2016-C
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17470.webp'),
('QF-2016-D', 'qf-2016-d', 'Name badge attachment · 2016-D', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2016-D', 'Name badge attachment · 2016-D', 'Supplier model: 2016-D
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17498.webp'),
('QF-2016-M', 'qf-2016-m', 'Name badge attachment · 2016-M', 'id-solutions', 'alqoud-catalogue', 'Size : 20 x 10 mm Magnet accessories', 'Size : 20 x 10 mm Magnet accessories', 'Supplier model: 2016-M
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17544.webp'),
('QF-2016-O', 'qf-2016-o', 'Name badge attachment · 2016-O', 'id-solutions', 'alqoud-catalogue', 'Size : 15 mm Magnet accessories', 'Size : 15 mm Magnet accessories', 'Supplier model: 2016-O
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17547.webp'),
('QF-2016-N', 'qf-2016-n', 'Name badge attachment · 2016-N', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2016-N', 'Name badge attachment · 2016-N', 'Supplier model: 2016-N
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17553.webp'),
('QF-2016-B', 'qf-2016-b', 'Name badge attachment · 2016-B', 'id-solutions', 'alqoud-catalogue', 'Size : 17 mm Magnet accessories', 'Size : 17 mm Magnet accessories', 'Supplier model: 2016-B
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17637.webp'),
('QF-2016-B-G', 'qf-2016-b-g', 'Name badge attachment · 2016-B-G', 'id-solutions', 'alqoud-catalogue', 'Size : 30 mm Magnet accessories', 'Size : 30 mm Magnet accessories', 'Supplier model: 2016-B-G
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17643.webp'),
('QF-2016-K', 'qf-2016-k', 'Name badge attachment · 2016-K', 'id-solutions', 'alqoud-catalogue', 'Size : 20 x 7 14 mm', 'Size : 20 x 7 14 mm', 'Supplier model: 2016-K
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17616.webp'),
('QF-2015-A', 'qf-2015-a', 'Name badge attachment · 2015-A', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2015-A', 'Name badge attachment · 2015-A', 'Supplier model: 2015-A
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17649.webp'),
('QF-2015-D', 'qf-2015-d', 'Name badge attachment · 2015-D', 'id-solutions', 'alqoud-catalogue', 'Size : 10 mm Gold Butterfly Clutch', 'Size : 10 mm Gold Butterfly Clutch', 'Supplier model: 2015-D
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17604.webp'),
('QF-2015-G', 'qf-2015-g', 'Name badge attachment · 2015-G', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2015-G', 'Name badge attachment · 2015-G', 'Supplier model: 2015-G
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17592.webp'),
('QF-2015-B', 'qf-2015-b', 'Name badge attachment · 2015-B', 'id-solutions', 'alqoud-catalogue', 'Size : 55 mm Pin accessories', 'Size : 55 mm Pin accessories', 'Supplier model: 2015-B
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17652.webp');
INSERT INTO incoming_products VALUES
('QF-2015-P', 'qf-2015-p', 'Name badge attachment · 2015-P', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2015-P', 'Name badge attachment · 2015-P', 'Supplier model: 2015-P
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17559.webp'),
('QF-2015-S', 'qf-2015-s', 'Name badge attachment · 2015-S', 'id-solutions', 'alqoud-catalogue', 'Size : 50 x 10 mm Gold Butterfly Clutch', 'Size : 50 x 10 mm Gold Butterfly Clutch', 'Supplier model: 2015-S
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17598.webp'),
('QF-2015-M', 'qf-2015-m', 'Name badge attachment · 2015-M', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2015-M', 'Name badge attachment · 2015-M', 'Supplier model: 2015-M
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17572.webp'),
('QF-2015-32', 'qf-2015-32', 'Name badge attachment · 2015-32', 'id-solutions', 'alqoud-catalogue', 'Size : 38 mm Pins with or without 3m Tape', 'Size : 38 mm Pins with or without 3m Tape', 'Supplier model: 2015-32
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17671.webp'),
('QF-2015-38', 'qf-2015-38', 'Name badge attachment · 2015-38', 'id-solutions', 'alqoud-catalogue', 'Size : 50 mm Pins with or without 3m Tape', 'Size : 50 mm Pins with or without 3m Tape', 'Supplier model: 2015-38
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17664.webp'),
('QF-2015-50', 'qf-2015-50', 'Name badge attachment · 2015-50', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2015-50', 'Name badge attachment · 2015-50', 'Supplier model: 2015-50
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17658.webp'),
('QF-2015-K', 'qf-2015-k', 'Name badge attachment · 2015-K', 'id-solutions', 'alqoud-catalogue', 'Size : 40 mm Pin accessories', 'Size : 40 mm Pin accessories', 'Supplier model: 2015-K
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17578.webp'),
('QF-2015-Q', 'qf-2015-q', 'Name badge attachment · 2015-Q', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2015-Q', 'Name badge attachment · 2015-Q', 'Supplier model: 2015-Q
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17565.webp'),
('QF-2016-H', 'qf-2016-h', 'Name badge attachment · 2016-H', 'id-solutions', 'alqoud-catalogue', 'Name badge attachment · 2016-H', 'Name badge attachment · 2016-H', 'Supplier model: 2016-H
Catalogue page: 204', NULL, '0', 'assets/supplier/p204-17550.webp'),
('QF-P206-CUSTOM-RPET-LANYARDS', 'qf-p206-custom-rpet-lanyards', 'Custom RPET Lanyards', 'id-solutions', 'alqoud-catalogue', 'Custom RPET Lanyards', 'Custom RPET Lanyards', 'Catalogue page: 206', NULL, '0', 'assets/supplier/p206-177960.webp'),
('QF-P207-CUSTOM-MADE-LANYARDS', 'qf-p207-custom-made-lanyards', 'Custom-made Lanyards', 'id-solutions', 'alqoud-catalogue', 'Custom-made Lanyards', 'Custom-made Lanyards', 'Catalogue page: 207', NULL, '0', 'assets/supplier/p207-17886.webp'),
('QF-P208-DOUBLE-HOOK-LANYARDS', 'qf-p208-double-hook-lanyards', 'Double-hook Lanyards', 'id-solutions', 'alqoud-catalogue', 'Double-hook Lanyards', 'Double-hook Lanyards', 'Catalogue page: 208', NULL, '0', 'assets/supplier/p208-17920.webp'),
('QF-LN-002-CW', 'qf-ln-002-cw', 'Printed lanyard · LN-002-CW', 'id-solutions', 'alqoud-catalogue', 'Printed lanyard · LN-002-CW', 'Printed lanyard · LN-002-CW', 'Supplier model: LN-002-CW
Catalogue page: 209', NULL, '0', 'assets/supplier/p209-17952.webp'),
('QF-LN-002-HW', 'qf-ln-002-hw', 'Printed lanyard · LN-002-HW', 'id-solutions', 'alqoud-catalogue', 'Printed lanyard · LN-002-HW', 'Printed lanyard · LN-002-HW', 'Supplier model: LN-002-HW
Catalogue page: 209', NULL, '0', 'assets/supplier/p209-17952.webp'),
('QF-LN-005-CW', 'qf-ln-005-cw', 'Printed lanyard · LN-005-CW', 'id-solutions', 'alqoud-catalogue', 'Printed lanyard · LN-005-CW', 'Printed lanyard · LN-005-CW', 'Supplier model: LN-005-CW
Catalogue page: 209', NULL, '0', 'assets/supplier/p209-17970.webp'),
('QF-LN-004-CW', 'qf-ln-004-cw', 'Printed lanyard · LN-004-CW', 'id-solutions', 'alqoud-catalogue', 'Printed lanyard · LN-004-CW', 'Printed lanyard · LN-004-CW', 'Supplier model: LN-004-CW
Catalogue page: 209', NULL, '0', 'assets/supplier/p209-17958.webp'),
('QF-LN-004-HW', 'qf-ln-004-hw', 'Printed lanyard · LN-004-HW', 'id-solutions', 'alqoud-catalogue', 'Printed lanyard · LN-004-HW', 'Printed lanyard · LN-004-HW', 'Supplier model: LN-004-HW
Catalogue page: 209', NULL, '0', 'assets/supplier/p209-17964.webp'),
('QF-LN-009', 'qf-ln-009', 'RPET Lanyard · LN-009', 'id-solutions', 'alqoud-catalogue', 'RPET Lanyard. Made from recycled materials. Oval hook with Safety lock. Product Size : 20 x 900 mm. Printing Options : Heat Transfer, Screen Printing', 'RPET Lanyard. Made from recycled materials. Oval hook with Safety lock. Product Size : 20 x 900 mm. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: LN-009
Catalogue page: 210', NULL, '0', 'assets/supplier/p210-18043.webp'),
('QF-LN-010', 'qf-ln-010', 'Organic Cotton Lanyard · LN-010', 'id-solutions', 'alqoud-catalogue', 'Organic Cotton Lanyard. Made from recycled materials. Oval hook with Safety lock. Product Size : 20 x 900 mm. Printing Options : Heat Transfer, Screen Printing', 'Organic Cotton Lanyard. Made from recycled materials. Oval hook with Safety lock. Product Size : 20 x 900 mm. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: LN-010
Catalogue page: 210', NULL, '0', 'assets/supplier/p210-180180.webp'),
('QF-LN-008', 'qf-ln-008', '20mm Lanyard · LN-008', 'id-solutions', 'alqoud-catalogue', '20mm Lanyard. Polyester material Lanyard with Reel Badge and Safety lock. Reel Badge has a 20mm Round Area for full colour printing with epoxy. Product Size : 20 x 900 mm. Printing Options : Heat Transfer, Screen Printing', '20mm Lanyard. Polyester material Lanyard with Reel Badge and Safety lock. Reel Badge has a 20mm Round Area for full colour printing with epoxy. Product Size : 20 x 900 mm. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: LN-008
Catalogue page: 210', NULL, '0', 'assets/supplier/p210-18013.webp'),
('QF-LN-011', 'qf-ln-011', '15mm Lanyard · LN-011', 'id-solutions', 'alqoud-catalogue', '15mm Lanyard. Polyester material with Crocodile Hook, Safety Lock & Mobile Holder, Available in 12 different colours. Printing Options : Heat Transfer, Screen Printing', '15mm Lanyard. Polyester material with Crocodile Hook, Safety Lock & Mobile Holder, Available in 12 different colours. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: LN-011
Catalogue page: 211', NULL, '0', 'assets/supplier/p211-18077.webp'),
('QF-LN-013', 'qf-ln-013', '15mm Lanyard · LN-013', 'id-solutions', 'alqoud-catalogue', '15mm Lanyard. Polyester material with Crocodile Hook & Mobile Holder, with a 17mm Round plastic area for your logo. Available in 12 different colours. Printing Options : Heat Transfer, Screen Printing', '15mm Lanyard. Polyester material with Crocodile Hook & Mobile Holder, with a 17mm Round plastic area for your logo. Available in 12 different colours. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: LN-013
Catalogue page: 211', NULL, '0', 'assets/supplier/p211-180650.webp'),
('QF-LN-003', 'qf-ln-003', '20mm Lanyard · LN-003', 'id-solutions', 'alqoud-catalogue', '20mm Lanyard. Polyester material with Trigger Hook, Safety Lock & Buckle. Available in 12 different colours. Printing Options : Heat Transfer, Screen Printing', '20mm Lanyard. Polyester material with Trigger Hook, Safety Lock & Buckle. Available in 12 different colours. Printing Options : Heat Transfer, Screen Printing', 'Supplier model: LN-003
Catalogue page: 211', NULL, '0', 'assets/supplier/p211-180710.webp'),
('QF-123', 'qf-123', 'Rotating Reel Badgewith clear strap for ID · 123', 'id-solutions', 'alqoud-catalogue', 'Rotating Reel Badgewith clear strap for ID. Backside metal clip rotates at 360° Product Size : 32 mm (dia). Printing Options : Digital Printing with Epoxy', 'Rotating Reel Badgewith clear strap for ID. Backside metal clip rotates at 360° Product Size : 32 mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 123
Catalogue page: 212', NULL, '0', 'assets/supplier/p212-18131.webp'),
('QF-127', 'qf-127', 'Carabiner Reel Badge · 127', 'id-solutions', 'alqoud-catalogue', 'Carabiner Reel Badge. Round carabiner push-type clip and clear belt strap for ID. Product Size : 32mm (dia). Printing Options : Digital Printing with Epoxy', 'Carabiner Reel Badge. Round carabiner push-type clip and clear belt strap for ID. Product Size : 32mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 127
Catalogue page: 212', NULL, '0', 'assets/supplier/p212-18091.webp'),
('QF-124', 'qf-124', 'Metal Reel Badge · 124', 'id-solutions', 'alqoud-catalogue', 'Metal Reel Badge. Metal reel badge with slide-type clip and clear strap. Product Size : 32 mm (dia). Printing Options : Digital Printing with Epoxy', 'Metal Reel Badge. Metal reel badge with slide-type clip and clear strap. Product Size : 32 mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 124
Catalogue page: 212', NULL, '0', 'assets/supplier/p212-18152.webp'),
('QF-128', 'qf-128', 'Round Big Logo Reel badge · 128', 'id-solutions', 'alqoud-catalogue', 'Round Big Logo Reel badge. Round plastic center logo reel badge with clear belt strap for ID. Product Size : 32mm (dia). Printing Options : Digital Printing with Epoxy', 'Round Big Logo Reel badge. Round plastic center logo reel badge with clear belt strap for ID. Product Size : 32mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 128
Catalogue page: 213', NULL, '0', 'assets/supplier/p213-18182.webp'),
('QF-126', 'qf-126', 'Square Reel Badge · 126', 'id-solutions', 'alqoud-catalogue', 'Square Reel Badge. Square Plastic with center logo area reel badge, includes clear belt strap for ID. Product Size : 32 x 32 mm. Printing Options : Digital Printing with Epoxy', 'Square Reel Badge. Square Plastic with center logo area reel badge, includes clear belt strap for ID. Product Size : 32 x 32 mm. Printing Options : Digital Printing with Epoxy', 'Supplier model: 126
Catalogue page: 213', NULL, '0', 'assets/supplier/p213-182570.webp'),
('QF-125', 'qf-125', 'Round Reel Badge · 125', 'id-solutions', 'alqoud-catalogue', 'Round Reel Badge. Round plastic center logo reel badge with clear belt strap for ID. Product Size : 32mm (dia). Printing Options : Digital Printing with Epoxy', 'Round Reel Badge. Round plastic center logo reel badge with clear belt strap for ID. Product Size : 32mm (dia). Printing Options : Digital Printing with Epoxy', 'Supplier model: 125
Catalogue page: 213', NULL, '0', 'assets/supplier/p213-182990.webp'),
('QF-272', 'qf-272', 'Clear Plastic ID Card Holder · 272', 'id-solutions', 'alqoud-catalogue', 'Clear Plastic ID Card Holder. For Vertical ID cards. Product Size : 112 x 174 mm', 'Clear Plastic ID Card Holder. For Vertical ID cards. Product Size : 112 x 174 mm', 'Supplier model: 272
Catalogue page: 214', NULL, '0', 'assets/supplier/p214-18382.webp'),
('QF-271-H', 'qf-271-h', 'Clear Plastic ID Card Holder · 271-H', 'id-solutions', 'alqoud-catalogue', 'Clear Plastic ID Card Holder. For Horizontal ID cards. Product Size : 112 x 174 mm', 'Clear Plastic ID Card Holder. For Horizontal ID cards. Product Size : 112 x 174 mm', 'Supplier model: 271-H
Catalogue page: 214', NULL, '0', 'assets/supplier/p214-18403.webp'),
('QF-268-V', 'qf-268-v', 'Rigid semi-matte PVC Card Holder · 268-V', 'id-solutions', 'alqoud-catalogue', 'Rigid semi-matte PVC Card Holder. For Vertical ID cards. Product Size : 58 x 90 mm', 'Rigid semi-matte PVC Card Holder. For Vertical ID cards. Product Size : 58 x 90 mm', 'Supplier model: 268-V
Catalogue page: 214', NULL, '0', 'assets/supplier/p214-18419.webp'),
('QF-268-H', 'qf-268-h', 'Rigid semi-matte PVC Card Holder · 268-H', 'id-solutions', 'alqoud-catalogue', 'Rigid semi-matte PVC Card Holder. For Horizontal ID cards. Product Size : 85 x 62 mm', 'Rigid semi-matte PVC Card Holder. For Horizontal ID cards. Product Size : 85 x 62 mm', 'Supplier model: 268-H
Catalogue page: 214', NULL, '0', 'assets/supplier/p214-18419.webp'),
('QF-CH-004H', 'qf-ch-004h', 'Aluminum ID Card Holder · CH-004H', 'id-solutions', 'alqoud-catalogue', 'Aluminum ID Card Holder. For Horizontal ID cards. Product Size : 92 x 64 mm', 'Aluminum ID Card Holder. For Horizontal ID cards. Product Size : 92 x 64 mm', 'Supplier model: CH-004H
Catalogue page: 214', NULL, '0', 'assets/supplier/p214-18351.webp'),
('QF-CH-004V', 'qf-ch-004v', 'Aluminum ID Card Holder · CH-004V', 'id-solutions', 'alqoud-catalogue', 'Aluminum ID Card Holder. For Vertical ID cards. Product Size : 60 x 98 mm', 'Aluminum ID Card Holder. For Vertical ID cards. Product Size : 60 x 98 mm', 'Supplier model: CH-004V
Catalogue page: 214', NULL, '0', 'assets/supplier/p214-18431.webp'),
('QF-CH-002', 'qf-ch-002', 'Open-Face 2 Sided PVC Card Holder · CH-002', 'id-solutions', 'alqoud-catalogue', 'Open-Face 2 Sided PVC Card Holder. For Both Vertical & Horizontal ID cards. Product Size : 95 x 65 mm', 'Open-Face 2 Sided PVC Card Holder. For Both Vertical & Horizontal ID cards. Product Size : 95 x 65 mm', 'Supplier model: CH-002
Catalogue page: 215', NULL, '0', 'assets/supplier/p215-18458.webp'),
('QF-CH-003', 'qf-ch-003', 'Clear Rigid PVC Card Holder · CH-003', 'id-solutions', 'alqoud-catalogue', 'Clear Rigid PVC Card Holder. For Both Vertical & Horizontal ID cards. Product Size : 95 x 65 mm', 'Clear Rigid PVC Card Holder. For Both Vertical & Horizontal ID cards. Product Size : 95 x 65 mm', 'Supplier model: CH-003
Catalogue page: 215', NULL, '0', 'assets/supplier/p215-18470.webp'),
('QF-CH-006-BK', 'qf-ch-006-bk', 'PU Leather Foldable ID Card Holder · CH-006-BK', 'id-solutions', 'alqoud-catalogue', 'PU Leather Foldable ID Card Holder. with Black Leather Lace. Product Size : 75 x 110 mm', 'PU Leather Foldable ID Card Holder. with Black Leather Lace. Product Size : 75 x 110 mm', 'Supplier model: CH-006-BK
Catalogue page: 215', NULL, '0', 'assets/supplier/p215-18498.webp'),
('QF-CR-15', 'qf-cr-15', 'Crystal Award with Blue Design on the Side · CR-15', 'awards', 'alqoud-catalogue', 'Crystal Award with Blue Design on the Side. Packed in Luxury Wooden Box. Product Size : ( Large ) 210 x 350 mm. Product Size : ( Medium ) 180 x 280 mm. Product Size : ( Small ) 150 x 260 mm. Printing Options : Laser Engraving, Sandblasting', 'Crystal Award with Blue Design on the Side. Packed in Luxury Wooden Box. Product Size : ( Large ) 210 x 350 mm. Product Size : ( Medium ) 180 x 280 mm. Product Size : ( Small ) 150 x 260 mm. Printing Options : Laser Engraving, Sandblasting', 'Supplier model: CR-15
Catalogue page: 217', NULL, '0', 'assets/supplier/p217-18589.webp'),
('QF-CR-07', 'qf-cr-07', 'Round Crystal Award · CR-07', 'awards', 'alqoud-catalogue', 'Round Crystal Award. Packed in Cardboard Box. Product Size : ( Large ) 180 x 200 mm. Product Size : ( Medium ) 150 x 170 mm. Product Size : ( Small ) 100 x 120 mm. Printing Options : Laser Engraving, Sandblasting', 'Round Crystal Award. Packed in Cardboard Box. Product Size : ( Large ) 180 x 200 mm. Product Size : ( Medium ) 150 x 170 mm. Product Size : ( Small ) 100 x 120 mm. Printing Options : Laser Engraving, Sandblasting', 'Supplier model: CR-07
Catalogue page: 217', NULL, '0', 'assets/supplier/p217-18595.webp'),
('QF-CR-27', 'qf-cr-27', 'Crystal Award with Blue Base · CR-27', 'awards', 'alqoud-catalogue', 'Crystal Award with Blue Base. Packed in Cardboard Box. Product Size : ( Large ) 150 x 225 x 57 mm. Product Size : ( Medium ) 150 x 205 x 57 mm. Product Size : ( Small ) 150 x 185 x 57 mm. Printing Options : Laser Engraving, Sandblasting', 'Crystal Award with Blue Base. Packed in Cardboard Box. Product Size : ( Large ) 150 x 225 x 57 mm. Product Size : ( Medium ) 150 x 205 x 57 mm. Product Size : ( Small ) 150 x 185 x 57 mm. Printing Options : Laser Engraving, Sandblasting', 'Supplier model: CR-27
Catalogue page: 217', NULL, '0', 'assets/supplier/p217-18601.webp'),
('QF-CR-60', 'qf-cr-60', 'Crystal Trophy with black cylinder base · CR-60', 'awards', 'alqoud-catalogue', 'Crystal Trophy with black cylinder base. Packed in Luxury Wooden Box. Product Size : 80 x 200 mm. Printing Options : Laser Engraving, DTF Printing', 'Crystal Trophy with black cylinder base. Packed in Luxury Wooden Box. Product Size : 80 x 200 mm. Printing Options : Laser Engraving, DTF Printing', 'Supplier model: CR-60
Catalogue page: 218', NULL, '0', 'assets/supplier/p218-18641.webp'),
('QF-CR-12', 'qf-cr-12', 'Crystal Globe Trophy · CR-12', 'awards', 'alqoud-catalogue', 'Crystal Globe Trophy. Packed in Luxury Wooden Box. Product Size : 80 x 300 x 80 mm Printing Options : Sublimation ( alu sheet )', 'Crystal Globe Trophy. Packed in Luxury Wooden Box. Product Size : 80 x 300 x 80 mm Printing Options : Sublimation ( alu sheet )', 'Supplier model: CR-12
Catalogue page: 218', NULL, '0', 'assets/supplier/p218-18630.webp'),
('QF-CR-01', 'qf-cr-01', 'Crystal Trophy · CR-01', 'awards', 'alqoud-catalogue', 'Crystal Trophy. Packed in Luxury Hardboard Box. Product Size : 148 x 150 x 30 mm Printing Options : Laser Engraving, Sandblast sticker, UV Printing', 'Crystal Trophy. Packed in Luxury Hardboard Box. Product Size : 148 x 150 x 30 mm Printing Options : Laser Engraving, Sandblast sticker, UV Printing', 'Supplier model: CR-01
Catalogue page: 218', NULL, '0', 'assets/supplier/p218-18681.webp'),
('QF-CR-13', 'qf-cr-13', 'Crystal Star Award · CR-13', 'awards', 'alqoud-catalogue', 'Crystal Star Award Product Size : 80 x 270 x 80 mm Printing Options : Sublimation ( alu sheet )', 'Crystal Star Award Product Size : 80 x 270 x 80 mm Printing Options : Sublimation ( alu sheet )', 'Supplier model: CR-13
Catalogue page: 218', NULL, '0', 'assets/supplier/p218-18636.webp'),
('QF-CR-40', 'qf-cr-40', 'Crystal Award · CR-40', 'awards', 'alqoud-catalogue', 'Crystal Award. Product Size : 85 x 230 x 50 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award. Product Size : 85 x 230 x 50 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-40
Catalogue page: 219', NULL, '0', 'assets/supplier/p219-18698.webp'),
('QF-CR-42', 'qf-cr-42', 'Crystal Award · CR-42', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 85 x 245 x 50 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 85 x 245 x 50 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-42
Catalogue page: 219', NULL, '0', 'assets/supplier/p219-18704.webp'),
('QF-CR-41', 'qf-cr-41', 'Crystal Award · CR-41', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 120 x 205 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 120 x 205 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-41
Catalogue page: 219', NULL, '0', 'assets/supplier/p219-18701.webp'),
('QF-CR-43', 'qf-cr-43', 'Crystal Award · CR-43', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 150 x 200 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 150 x 200 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-43
Catalogue page: 219', NULL, '0', 'assets/supplier/p219-18707.webp'),
('QF-CR-44', 'qf-cr-44', 'Crystal Award · CR-44', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 140 x 220 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 140 x 220 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-44
Catalogue page: 220', NULL, '0', 'assets/supplier/p220-18736.webp'),
('QF-CR-46', 'qf-cr-46', 'Crystal Award · CR-46', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 120 x 180 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 120 x 180 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-46
Catalogue page: 220', NULL, '0', 'assets/supplier/p220-18742.webp'),
('QF-CR-45', 'qf-cr-45', 'Crystal Award · CR-45', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 140 x 200 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 140 x 200 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-45
Catalogue page: 220', NULL, '0', 'assets/supplier/p220-18739.webp'),
('QF-CR-47', 'qf-cr-47', 'Crystal Award · CR-47', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 120 x 180 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 120 x 180 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-47
Catalogue page: 220', NULL, '0', 'assets/supplier/p220-18745.webp'),
('QF-CR-48', 'qf-cr-48', 'Crystal Award · CR-48', 'awards', 'alqoud-catalogue', 'Crystal Award Product Size : 120 x 260 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Crystal Award Product Size : 120 x 260 x 45 mm Printing Options : Laser Engraving, Sublimation, Sandblast Sticker', 'Supplier model: CR-48
Catalogue page: 221', NULL, '0', 'assets/supplier/p221-18777.webp'),
('QF-CR-05', 'qf-cr-05', 'Crystal Award with Black Base · CR-05', 'awards', 'alqoud-catalogue', 'Crystal Award with Black Base Product Size : 140 x 205 mm Printing Options : Sandblast Sticker', 'Crystal Award with Black Base Product Size : 140 x 205 mm Printing Options : Sandblast Sticker', 'Supplier model: CR-05
Catalogue page: 221', NULL, '0', 'assets/supplier/p221-18792.webp'),
('QF-CR-04', 'qf-cr-04', 'Crystal Award with Black Base · CR-04', 'awards', 'alqoud-catalogue', 'Crystal Award with Black Base Product Size : 180 x 240 mm Printing Options : Sandblast Sticker', 'Crystal Award with Black Base Product Size : 180 x 240 mm Printing Options : Sandblast Sticker', 'Supplier model: CR-04
Catalogue page: 221', NULL, '0', 'assets/supplier/p221-18827.webp'),
('QF-CR-09', 'qf-cr-09', 'Crystal Award with Black Base · CR-09', 'awards', 'alqoud-catalogue', 'Crystal Award with Black Base Product Size : 160 x 230 mm Printing Options : Sandblast Sticker', 'Crystal Award with Black Base Product Size : 160 x 230 mm Printing Options : Sandblast Sticker', 'Supplier model: CR-09
Catalogue page: 221', NULL, '0', 'assets/supplier/p221-18809.webp'),
('QF-CR-200', 'qf-cr-200', 'Crystal Diamond Paper weight · CR-200', 'awards', 'alqoud-catalogue', 'Crystal Diamond Paper weight. Product Size : 80 (dia.) x 50 (h) mm. Printing Options : Laser Engraving, DTF Printing, Digital Sticker Sandblast effect', 'Crystal Diamond Paper weight. Product Size : 80 (dia.) x 50 (h) mm. Printing Options : Laser Engraving, DTF Printing, Digital Sticker Sandblast effect', 'Supplier model: CR-200
Catalogue page: 222', NULL, '0', 'assets/supplier/p222-18872.webp'),
('QF-CR-62', 'qf-cr-62', 'Crystal Award with Wood Base · CR-62', 'awards', 'alqoud-catalogue', 'Crystal Award with Wood Base. Packed in Cardboard Box. Product Size : 140 x 240 x 40 mm Printing Options : Sandblast Sticker, Laser Engraving, DTF Printing', 'Crystal Award with Wood Base. Packed in Cardboard Box. Product Size : 140 x 240 x 40 mm Printing Options : Sandblast Sticker, Laser Engraving, DTF Printing', 'Supplier model: CR-62
Catalogue page: 222', NULL, '0', 'assets/supplier/p222-18857.webp'),
('QF-CR-63', 'qf-cr-63', 'Wooden Trophy with Diamond crystal on top · CR-63', 'awards', 'alqoud-catalogue', 'Wooden Trophy with Diamond crystal on top. Packed in Cardboard Box. Product Size : 75 x 280 x 75 mm Printing Options : Laser Engraving, DTF Printing', 'Wooden Trophy with Diamond crystal on top. Packed in Cardboard Box. Product Size : 75 x 280 x 75 mm Printing Options : Laser Engraving, DTF Printing', 'Supplier model: CR-63
Catalogue page: 222', NULL, '0', 'assets/supplier/p222-18869.webp'),
('QF-CR-61', 'qf-cr-61', 'Rectangle Wooden Crystal Awards · CR-61', 'awards', 'alqoud-catalogue', 'Rectangle Wooden Crystal Awards. Packed in Cardboard Box. Product Size : 125 x 220 x 35 mm Printing Options : Sandblast Sticker, Laser Engraving, DTF Printing', 'Rectangle Wooden Crystal Awards. Packed in Cardboard Box. Product Size : 125 x 220 x 35 mm Printing Options : Sandblast Sticker, Laser Engraving, DTF Printing', 'Supplier model: CR-61
Catalogue page: 222', NULL, '0', 'assets/supplier/p222-18843.webp'),
('QF-CR-59', 'qf-cr-59', 'Crystal & Wood Award · CR-59', 'awards', 'alqoud-catalogue', 'Crystal & Wood Award Product Size : 60 x 225 x 50 mm Printing Options : Laser Engraving, Sublimation Printing ( alu sheet )', 'Crystal & Wood Award Product Size : 60 x 225 x 50 mm Printing Options : Laser Engraving, Sublimation Printing ( alu sheet )', 'Supplier model: CR-59
Catalogue page: 223', NULL, '0', 'assets/supplier/p223-18889.webp'),
('QF-CR-57', 'qf-cr-57', 'Crystal & Wood Award · CR-57', 'awards', 'alqoud-catalogue', 'Crystal & Wood Award Product Size : 175 x 170 x 45 mm Printing Options : Sandblast Sticker, Sublimation Printing ( alu sheet )', 'Crystal & Wood Award Product Size : 175 x 170 x 45 mm Printing Options : Sandblast Sticker, Sublimation Printing ( alu sheet )', 'Supplier model: CR-57
Catalogue page: 223', NULL, '0', 'assets/supplier/p223-18892.webp'),
('QF-CR-58', 'qf-cr-58', 'Crystal & Wood Award · CR-58', 'awards', 'alqoud-catalogue', 'Crystal & Wood Award Product Size : 98 x 270 x 40 mm Printing Options : Laser Engraving, Sublimation Printing ( alu sheet )', 'Crystal & Wood Award Product Size : 98 x 270 x 40 mm Printing Options : Laser Engraving, Sublimation Printing ( alu sheet )', 'Supplier model: CR-58
Catalogue page: 223', NULL, '0', 'assets/supplier/p223-18886.webp'),
('QF-CR-56', 'qf-cr-56', 'Crystal & Wood Award · CR-56', 'awards', 'alqoud-catalogue', 'Crystal & Wood Award Product Size : 150 x 180 x 35 mm Printing Options : Sandblast Sticker, Sublimation Printing ( alu sheet )', 'Crystal & Wood Award Product Size : 150 x 180 x 35 mm Printing Options : Sandblast Sticker, Sublimation Printing ( alu sheet )', 'Supplier model: CR-56
Catalogue page: 223', NULL, '0', 'assets/supplier/p223-18895.webp'),
('QF-CR-55', 'qf-cr-55', 'Crystal & Wood Award · CR-55', 'awards', 'alqoud-catalogue', 'Crystal & Wood Award Product Size : 200 x 225 x 40 mm Printing Options : Sandblast Sticker, Sublimation Printing ( alu sheet )', 'Crystal & Wood Award Product Size : 200 x 225 x 40 mm Printing Options : Sandblast Sticker, Sublimation Printing ( alu sheet )', 'Supplier model: CR-55
Catalogue page: 224', NULL, '0', 'assets/supplier/p224-18936.webp'),
('QF-CR-53', 'qf-cr-53', 'Star Design Wooden Trophy · CR-53', 'awards', 'alqoud-catalogue', 'Star Design Wooden Trophy Product Size : 142 x 243 x 20 mm Printing Options : Laser Engraving, Screen Printing, Sublimation Printing ( alu sheet )', 'Star Design Wooden Trophy Product Size : 142 x 243 x 20 mm Printing Options : Laser Engraving, Screen Printing, Sublimation Printing ( alu sheet )', 'Supplier model: CR-53
Catalogue page: 224', NULL, '0', 'assets/supplier/p224-18927.webp'),
('QF-CR-54', 'qf-cr-54', 'Crystal & Wood Award · CR-54', 'awards', 'alqoud-catalogue', 'Crystal & Wood Award Product Size : 140 x 200 x 35 mm Printing Options : Laser Engraving, Screen Printing', 'Crystal & Wood Award Product Size : 140 x 200 x 35 mm Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CR-54
Catalogue page: 224', NULL, '0', 'assets/supplier/p224-18933.webp'),
('QF-CR-52', 'qf-cr-52', 'Crystal & Marble Award · CR-52', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 93 x 220 x 23 mm. Printing Options : Laser Engraving, Screen Printing', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 93 x 220 x 23 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CR-52
Catalogue page: 224', NULL, '0', 'assets/supplier/p224-18945.webp'),
('QF-CR-51', 'qf-cr-51', 'Crystal & Marble Award · CR-51', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 85 x 240 x 25 mm. Printing Options : Laser Engraving, Screen Printing', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 85 x 240 x 25 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CR-51
Catalogue page: 225', NULL, '0', 'assets/supplier/p225-18996.webp'),
('QF-CR-49', 'qf-cr-49', 'Crystal & Marble Award · CR-49', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 120 x 230 x 30 mm. Printing Options : Laser Engraving, Screen Printing', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 120 x 230 x 30 mm. Printing Options : Laser Engraving, Screen Printing', 'Supplier model: CR-49
Catalogue page: 225', NULL, '0', 'assets/supplier/p225-18979.webp'),
('QF-CR-50', 'qf-cr-50', 'Crystal & Marble Award · CR-50', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 120 x 230 x 30 mm. Printing Options : Laser Engraving, Sublimation Printing ( alu sheet )', 'Crystal & Marble Award. Presented on a Luxury Wooden Box. Product Size : 120 x 230 x 30 mm. Printing Options : Laser Engraving, Sublimation Printing ( alu sheet )', 'Supplier model: CR-50
Catalogue page: 225', NULL, '0', 'assets/supplier/p225-18990.webp'),
('QF-CR-38', 'qf-cr-38', 'Crystal & Marble Award · CR-38', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 170 x 250 x 22 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 170 x 250 x 22 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Supplier model: CR-38
Catalogue page: 225', NULL, '0', 'assets/supplier/p225-18985.webp'),
('QF-CR-35', 'qf-cr-35', 'Crystal & Marble Award · CR-35', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 143 x 210 x 29 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 143 x 210 x 29 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Supplier model: CR-35
Catalogue page: 226', NULL, '0', 'assets/supplier/p226-19074.webp'),
('QF-CR-37', 'qf-cr-37', 'Crystal & Marble Award · CR-37', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 188 x 187 x 38 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 188 x 187 x 38 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Supplier model: CR-37
Catalogue page: 226', NULL, '0', 'assets/supplier/p226-19044.webp'),
('QF-CR-36', 'qf-cr-36', 'Crystal & Marble Award · CR-36', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 90 x 270 x 40 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 90 x 270 x 40 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Supplier model: CR-36
Catalogue page: 226', NULL, '0', 'assets/supplier/p226-19080.webp'),
('QF-CR-34', 'qf-cr-34', 'Crystal & Marble Award · CR-34', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 135 x 225 x 40 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 135 x 225 x 40 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Supplier model: CR-34
Catalogue page: 226', NULL, '0', 'assets/supplier/p226-19037.webp'),
('QF-CR-39', 'qf-cr-39', 'Crystal & Marble Award · CR-39', 'awards', 'alqoud-catalogue', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 180 x 205 x 45 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Crystal & Marble Award. Presented on a Luxury Hardboard Box. Product Size : 180 x 205 x 45 mm. Printing Options : Laser Engraving, Sandblast sticker', 'Supplier model: CR-39
Catalogue page: 227', NULL, '0', 'assets/supplier/p227-19099.webp'),
('QF-CR-10', 'qf-cr-10', 'Crystal engraved with UAE falcon design · CR-10', 'awards', 'alqoud-catalogue', 'Crystal engraved with UAE falcon design. Packed in a Luxury Wooden Box. Product Size : 243 x 163 mm Printing Options : Sublimation ( alu sheet )', 'Crystal engraved with UAE falcon design. Packed in a Luxury Wooden Box. Product Size : 243 x 163 mm Printing Options : Sublimation ( alu sheet )', 'Supplier model: CR-10
Catalogue page: 227', NULL, '0', 'assets/supplier/p227-19117.webp'),
('QF-TR-01', 'qf-tr-01', 'UAE Golden Dhow Award · TR-01', 'awards', 'alqoud-catalogue', 'UAE Golden Dhow Award. Packed in a Luxury Wooden Box. Product Size : 278 x 150 x 115 mm Printing Options : Sublimation ( alu sheet )', 'UAE Golden Dhow Award. Packed in a Luxury Wooden Box. Product Size : 278 x 150 x 115 mm Printing Options : Sublimation ( alu sheet )', 'Supplier model: TR-01
Catalogue page: 227', NULL, '0', 'assets/supplier/p227-19105.webp');
INSERT INTO incoming_products VALUES
('QF-CR-23', 'qf-cr-23', 'Awards · CR-23', 'awards', 'alqoud-catalogue', 'Awards · CR-23', 'Awards · CR-23', 'Supplier model: CR-23
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19174.webp'),
('QF-CR-24', 'qf-cr-24', 'Awards · CR-24', 'awards', 'alqoud-catalogue', 'Awards · CR-24', 'Awards · CR-24', 'Supplier model: CR-24
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19168.webp'),
('QF-CR-25', 'qf-cr-25', 'Awards · CR-25', 'awards', 'alqoud-catalogue', 'Awards · CR-25', 'Awards · CR-25', 'Supplier model: CR-25
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19168.webp'),
('QF-CR-26', 'qf-cr-26', 'Awards · CR-26', 'awards', 'alqoud-catalogue', 'Awards · CR-26', 'Awards · CR-26', 'Supplier model: CR-26
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19165.webp'),
('QF-207', 'qf-207', 'Semi-Circle Crystal · 207', 'awards', 'alqoud-catalogue', 'Semi-Circle Crystal. Product Size : 167 x 76 mm Printing Options : Laser Engraving', 'Semi-Circle Crystal. Product Size : 167 x 76 mm Printing Options : Laser Engraving', 'Supplier model: 207
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19186.webp'),
('QF-211', 'qf-211', 'Inclined Rectangular Crystal · 211', 'awards', 'alqoud-catalogue', 'Inclined Rectangular Crystal. Product Size : 60 x 80 mm Printing Options : Laser Engraving', 'Inclined Rectangular Crystal. Product Size : 60 x 80 mm Printing Options : Laser Engraving', 'Supplier model: 211
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19192.webp'),
('QF-212', 'qf-212', 'Inclined Round Crystal · 212', 'awards', 'alqoud-catalogue', 'Inclined Round Crystal. Product Size : 150 x 100 mm Printing Options : Laser Engraving', 'Inclined Round Crystal. Product Size : 150 x 100 mm Printing Options : Laser Engraving', 'Supplier model: 212
Catalogue page: 229', NULL, '0', 'assets/supplier/p229-19198.webp'),
('QF-206-F', 'qf-206-f', 'Crystal with 2 Round corner · 206-F', 'awards', 'alqoud-catalogue', 'Crystal with 2 Round corner. Product Size : 150 x 100 mm Printing Options : Sublimation', 'Crystal with 2 Round corner. Product Size : 150 x 100 mm Printing Options : Sublimation', 'Supplier model: 206-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19210.webp'),
('QF-209-F', 'qf-209-f', 'Rectangular Crystal · 209-F', 'awards', 'alqoud-catalogue', 'Rectangular Crystal. Product Size : 60 x 100 mm Printing Options : Sublimation', 'Rectangular Crystal. Product Size : 60 x 100 mm Printing Options : Sublimation', 'Supplier model: 209-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-192640.webp'),
('QF-210-F', 'qf-210-f', 'Round Crystal · 210-F', 'awards', 'alqoud-catalogue', 'Round Crystal. Product Size : 150 x 165 mm Printing Options : Sublimation', 'Round Crystal. Product Size : 150 x 165 mm Printing Options : Sublimation', 'Supplier model: 210-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19222.webp'),
('QF-217-F', 'qf-217-f', 'Rectangular Photo Crystal · 217-F', 'awards', 'alqoud-catalogue', 'Rectangular Photo Crystal. Product Size : 100 x 190 mm Printing Options : Sublimation', 'Rectangular Photo Crystal. Product Size : 100 x 190 mm Printing Options : Sublimation', 'Supplier model: 217-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19226.webp'),
('QF-226-F', 'qf-226-f', 'Heart Shaped Photo Crystal · 226-F', 'awards', 'alqoud-catalogue', 'Heart Shaped Photo Crystal. Product Size : 80 x 100 mm Printing Options : Sublimation', 'Heart Shaped Photo Crystal. Product Size : 80 x 100 mm Printing Options : Sublimation', 'Supplier model: 226-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19229.webp'),
('QF-222-F', 'qf-222-f', 'Rectangular Shaped Photo Crystal · 222-F', 'awards', 'alqoud-catalogue', 'Rectangular Shaped Photo Crystal. Product Size : (222-F) 180 x 230 mm Product Size : (221-F) 130 x 180 mm Printing Options : Sublimation', 'Rectangular Shaped Photo Crystal. Product Size : (222-F) 180 x 230 mm Product Size : (221-F) 130 x 180 mm Printing Options : Sublimation', 'Supplier model: 222-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19235.webp'),
('QF-221-F', 'qf-221-f', 'Rectangular Shaped Photo Crystal · 221-F', 'awards', 'alqoud-catalogue', 'Rectangular Shaped Photo Crystal. Product Size : (222-F) 180 x 230 mm Product Size : (221-F) 130 x 180 mm Printing Options : Sublimation', 'Rectangular Shaped Photo Crystal. Product Size : (222-F) 180 x 230 mm Product Size : (221-F) 130 x 180 mm Printing Options : Sublimation', 'Supplier model: 221-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19235.webp'),
('QF-214-F', 'qf-214-f', 'Diamond Photo Crystal · 214-F', 'awards', 'alqoud-catalogue', 'Diamond Photo Crystal. Product Size : 130 x 210 mm Printing Options : Sublimation', 'Diamond Photo Crystal. Product Size : 130 x 210 mm Printing Options : Sublimation', 'Supplier model: 214-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19242.webp'),
('QF-215-F', 'qf-215-f', 'Rectangular Photo Crystal · 215-F', 'awards', 'alqoud-catalogue', 'Rectangular Photo Crystal. Product Size : 90 x 150 mm Printing Options : Sublimation', 'Rectangular Photo Crystal. Product Size : 90 x 150 mm Printing Options : Sublimation', 'Supplier model: 215-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19239.webp'),
('QF-216-F', 'qf-216-f', 'Heptagon Photo Crystal · 216-F', 'awards', 'alqoud-catalogue', 'Heptagon Photo Crystal. Product Size : 130 x 200 mm Printing Options : Sublimation', 'Heptagon Photo Crystal. Product Size : 130 x 200 mm Printing Options : Sublimation', 'Supplier model: 216-F
Catalogue page: 230', NULL, '0', 'assets/supplier/p230-19246.webp'),
('QF-203', 'qf-203', 'Sublimation Photo Rock with display stand · 203', 'awards', 'alqoud-catalogue', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 120 x 200 mm. Printing Options : Sublimation Printing', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 120 x 200 mm. Printing Options : Sublimation Printing', 'Supplier model: 203
Catalogue page: 231', NULL, '0', 'assets/supplier/p231-19302.webp'),
('QF-204', 'qf-204', 'Sublimation Photo Rock with wood base and stand · 204', 'awards', 'alqoud-catalogue', 'Sublimation Photo Rock with wood base and stand. Packed in a Cardboard Box. Product Size : 180 x 260 mm Printing Options : Sublimation Printing', 'Sublimation Photo Rock with wood base and stand. Packed in a Cardboard Box. Product Size : 180 x 260 mm Printing Options : Sublimation Printing', 'Supplier model: 204
Catalogue page: 231', NULL, '0', 'assets/supplier/p231-19354.webp'),
('QF-201', 'qf-201', 'Sublimation Photo Rock with display stand · 201', 'awards', 'alqoud-catalogue', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 200 x 200 mm Printing Options : Sublimation Printing', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 200 x 200 mm Printing Options : Sublimation Printing', 'Supplier model: 201
Catalogue page: 231', NULL, '0', 'assets/supplier/p231-19336.webp'),
('QF-202', 'qf-202', 'Sublimation Photo Rock with display stand · 202', 'awards', 'alqoud-catalogue', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 200 x 200 mm Printing Options : Sublimation Printing', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 200 x 200 mm Printing Options : Sublimation Printing', 'Supplier model: 202
Catalogue page: 231', NULL, '0', 'assets/supplier/p231-19319.webp'),
('QF-205', 'qf-205', 'Sublimation Photo Rock with display stand · 205', 'awards', 'alqoud-catalogue', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 200 x 200 mm Printing Options : Sublimation Printing', 'Sublimation Photo Rock with display stand. Packed in a Cardboard Box. Product Size : 200 x 200 mm Printing Options : Sublimation Printing', 'Supplier model: 205
Catalogue page: 231', NULL, '0', 'assets/supplier/p231-19319.webp'),
('QF-WPL-06-V', 'qf-wpl-06-v', 'Portrait Wooden Plaques with Box for Sublimation Printing · WPL-06-V', 'awards', 'alqoud-catalogue', 'Portrait Wooden Plaques with Box for Sublimation Printing', 'Portrait Wooden Plaques with Box for Sublimation Printing. Vertical Plaque in matte finish and Alumium Plate for your full color printing. Packed in a matte luxury wooden box with velvet. Plaque Size : 190 x 237 mm, Box Size : 240 x 280 mm Printing Options : Sublimation', 'Supplier model: WPL-06-V
Catalogue page: 232', NULL, '0', 'assets/supplier/p232-19364.webp'),
('QF-WPL-06-H', 'qf-wpl-06-h', 'Landscape Wooden Plaques with Box for Sublimation Printing · WPL-06-H', 'awards', 'alqoud-catalogue', 'Landscape Wooden Plaques with Box for Sublimation Printing', 'Landscape Wooden Plaques with Box for Sublimation Printing. Horizontal Plaque in matte finish and Alumium Plate for your full color printing. Packed in a matte luxury wooden box with velvet. Plaque Size : 237 x 190 mm, Box Size : 285 x 240 mm Printing Options : Sublimation', 'Supplier model: WPL-06-H
Catalogue page: 232', NULL, '0', 'assets/supplier/p232-19370.webp'),
('QF-WPL-01', 'qf-wpl-01', 'Wooden plaque · WPL-01', 'awards', 'alqoud-catalogue', 'Plaque Size : 170 x 210 mm, Box Size : 195 x 235 mm', 'Plaque Size : 170 x 210 mm, Box Size : 195 x 235 mm', 'Supplier model: WPL-01
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19419.webp'),
('QF-WPL-02', 'qf-wpl-02', 'Wooden plaque · WPL-02', 'awards', 'alqoud-catalogue', 'Plaque Size : 217 x 287 mm, Box Size : 245 x 315 mm Printing Options : (Sub)Sublimation', 'Plaque Size : 217 x 287 mm, Box Size : 245 x 315 mm Printing Options : (Sub)Sublimation', 'Supplier model: WPL-02
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19425.webp'),
('QF-WPL-03-H', 'qf-wpl-03-h', 'Wooden plaque · WPL-03-H', 'awards', 'alqoud-catalogue', 'Plaque Size : 150 x 200 mm, Box Size : 225 x 175 mm', 'Plaque Size : 150 x 200 mm, Box Size : 225 x 175 mm', 'Supplier model: WPL-03-H
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19438.webp'),
('QF-WPL-04-H', 'qf-wpl-04-h', 'Wooden plaque · WPL-04-H', 'awards', 'alqoud-catalogue', 'Plaque Size : 200 x 255 mm, Box Size : 280 x 225 mm', 'Plaque Size : 200 x 255 mm, Box Size : 280 x 225 mm', 'Supplier model: WPL-04-H
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19445.webp'),
('QF-WPL-05-H', 'qf-wpl-05-h', 'Wooden plaque · WPL-05-H', 'awards', 'alqoud-catalogue', 'Plaque Size : 300 x 230 mm, Box Size : 325 x 250 mm Printing Options : (Sub)Sublimation', 'Plaque Size : 300 x 230 mm, Box Size : 325 x 250 mm Printing Options : (Sub)Sublimation', 'Supplier model: WPL-05-H
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19431.webp'),
('QF-WPL-03-V', 'qf-wpl-03-v', 'Wooden plaque · WPL-03-V', 'awards', 'alqoud-catalogue', 'Plaque Size : 200 x 150 mm, Box Size : 225 x 175 mm', 'Plaque Size : 200 x 150 mm, Box Size : 225 x 175 mm', 'Supplier model: WPL-03-V
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19458.webp'),
('QF-WPL-04-V', 'qf-wpl-04-v', 'Wooden plaque · WPL-04-V', 'awards', 'alqoud-catalogue', 'Plaque Size : 255 x 200 mm, Box Size : 280 x 225 mm', 'Plaque Size : 255 x 200 mm, Box Size : 280 x 225 mm', 'Supplier model: WPL-04-V
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19465.webp'),
('QF-WPL-05-V', 'qf-wpl-05-v', 'Wooden plaque · WPL-05-V', 'awards', 'alqoud-catalogue', 'Plaque Size : 230 x 300 mm, Box Size : 325 x 250 mm Printing Options : (Sub)Sublimation', 'Plaque Size : 230 x 300 mm, Box Size : 325 x 250 mm Printing Options : (Sub)Sublimation', 'Supplier model: WPL-05-V
Catalogue page: 233', NULL, '0', 'assets/supplier/p233-19451.webp'),
('QF-GS-AB-01', 'qf-gs-ab-01', 'Corporate gift set · GS-AB-01', 'combination-gift-sets', 'alqoud-catalogue', 'Contains total of 3 products as listed. Packed in a craft box for product protection and better presentation. Product includes : Antibacterial White Travel Cup, Antibacterial Pen, Antibacterial Notepad', 'Contains total of 3 products as listed. Packed in a craft box for product protection and better presentation. Product includes : Antibacterial White Travel Cup, Antibacterial Pen, Antibacterial Notepad', 'Supplier model: GS-AB-01
Catalogue page: 235', NULL, '0', 'assets/supplier/p235-19598.webp'),
('QF-GS-AB-02', 'qf-gs-ab-02', 'Corporate gift set · GS-AB-02', 'combination-gift-sets', 'alqoud-catalogue', 'Contains total of 2 products as listed. Packed in a craft box for product protection and better presentation. Product includes : Antibacterial Notepad, Optional Antibacterial Pen', 'Contains total of 2 products as listed. Packed in a craft box for product protection and better presentation. Product includes : Antibacterial Notepad, Optional Antibacterial Pen', 'Supplier model: GS-AB-02
Catalogue page: 235', NULL, '0', 'assets/supplier/p235-19637.webp'),
('QF-GS-COF-01', 'qf-gs-cof-01', 'Corporate gift set · GS-COF-01', 'combination-gift-sets', 'alqoud-catalogue', 'Contains total of 3 products as listed. Packed in a craft box for product protection and better presentation. Product includes : Coffee material Travel Cup, Coffee material Pen, Coffee material Notepad', 'Contains total of 3 products as listed. Packed in a craft box for product protection and better presentation. Product includes : Coffee material Travel Cup, Coffee material Pen, Coffee material Notepad', 'Supplier model: GS-COF-01
Catalogue page: 235', NULL, '0', 'assets/supplier/p235-19497.webp'),
('QF-GS-COF-02', 'qf-gs-cof-02', 'Corporate gift set · GS-COF-02', 'combination-gift-sets', 'alqoud-catalogue', 'Coffee Material Notebook and Pen Gift Set. Natural Cardboard gift box with transparent window and cushion inside for product protection and better presentation. Product includes : A5 Size Bamboo Cover notebook and Bamboo Pen', 'Coffee Material Notebook and Pen Gift Set. Natural Cardboard gift box with transparent window and cushion inside for product protection and better presentation. Product includes : A5 Size Bamboo Cover notebook and Bamboo Pen', 'Supplier model: GS-COF-02
Catalogue page: 235', NULL, '0', 'assets/supplier/p235-19609.webp'),
('QF-GS-1', 'qf-gs-1', 'Corporate gift set · GS-1', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Promotional leather wallet, Metal keychain with black leather strap, Black & Silver promotional metal pen', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Promotional leather wallet, Metal keychain with black leather strap, Black & Silver promotional metal pen', 'Supplier model: GS-1
Catalogue page: 236', NULL, '0', 'assets/supplier/p236-19674.webp'),
('QF-GS-2', 'qf-gs-2', 'Corporate gift set · GS-2', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Business Card Holder, Metal keychain with black leather strap', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Business Card Holder, Metal keychain with black leather strap', 'Supplier model: GS-2
Catalogue page: 236', NULL, '0', 'assets/supplier/p236-19679.webp'),
('QF-GS-3', 'qf-gs-3', 'Corporate gift set · GS-3', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Business card holder, Metal keychain with leather strap', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Business card holder, Metal keychain with leather strap', 'Supplier model: GS-3
Catalogue page: 236', NULL, '0', 'assets/supplier/p236-1968501.webp'),
('QF-GS-4', 'qf-gs-4', 'Corporate gift set · GS-4', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Metal Card Holder with RFID Protection, Promotional Metal Phone Ring', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Metal Card Holder with RFID Protection, Promotional Metal Phone Ring', 'Supplier model: GS-4
Catalogue page: 236', NULL, '0', 'assets/supplier/p236-19691.webp'),
('QF-GS-05', 'qf-gs-05', 'Corporate gift set · GS-05', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A6 Size PU Notebook, Wireless Mouse, 5000 mAh Powerbank, Rubberized Metal Pen with Stylus, Slide USB Flash Drive - 8 GB', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A6 Size PU Notebook, Wireless Mouse, 5000 mAh Powerbank, Rubberized Metal Pen with Stylus, Slide USB Flash Drive - 8 GB', 'Supplier model: GS-05
Catalogue page: 237', NULL, '0', 'assets/supplier/p237-19715.webp'),
('QF-GS-06', 'qf-gs-06', 'Corporate gift set · GS-06', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 500ml Stainless Steel Travel Bottle, A5 Size PU Notebook, Metal Pen with Stylus', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 500ml Stainless Steel Travel Bottle, A5 Size PU Notebook, Metal Pen with Stylus', 'Supplier model: GS-06
Catalogue page: 237', NULL, '0', 'assets/supplier/p237-1970401.webp'),
('QF-GS-07', 'qf-gs-07', 'Corporate gift set · GS-07', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A6 Size Notebook, Metal Pen with Stylus, Business Card Holder, Mobile Phone Stand, Metal Phone Ring', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A6 Size Notebook, Metal Pen with Stylus, Business Card Holder, Mobile Phone Stand, Metal Phone Ring', 'Supplier model: GS-07
Catalogue page: 237', NULL, '0', 'assets/supplier/p237-19736.webp'),
('QF-GS-08', 'qf-gs-08', 'Corporate gift set · GS-08', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A6 Size Notebook, Metal Pen with Stylus and LED light, 5,000 mAh Mini Size Promotional Powerbank, Mobile Phone Stand, Slide USB Flash Drive - 8 GB', 'Supplier model: GS-08
Catalogue page: 237', NULL, '0', 'assets/supplier/p237-19741.webp'),
('QF-GS-09', 'qf-gs-09', 'Corporate gift set · GS-09', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000 mAh Cork & Wheat Straw Wireless Powerbank, Cork Pen holder with Wireless Charger, Wheat Straw USB Flash Drive - 8 GB', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000 mAh Cork & Wheat Straw Wireless Powerbank, Cork Pen holder with Wireless Charger, Wheat Straw USB Flash Drive - 8 GB', 'Supplier model: GS-09
Catalogue page: 238', NULL, '0', 'assets/supplier/p238-19774.webp'),
('QF-GS-11', 'qf-gs-11', 'Corporate gift set · GS-11', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Cork Notebook, Wheat Straw and Cork Pen, 8,000mAh Wheat Straw and Cork Powerbank, Wheat Straw Swivel USB Flash Drive - 8 GB', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Cork Notebook, Wheat Straw and Cork Pen, 8,000mAh Wheat Straw and Cork Powerbank, Wheat Straw Swivel USB Flash Drive - 8 GB', 'Supplier model: GS-11
Catalogue page: 238', NULL, '0', 'assets/supplier/p238-19786.webp'),
('QF-GS-10', 'qf-gs-10', 'Corporate gift set · GS-10', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Black Stainless Steel Travel Tumbler with Cork base, Black Ceramic Mug with Cork base, Cork Tea Coaster', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Black Stainless Steel Travel Tumbler with Cork base, Black Ceramic Mug with Cork base, Cork Tea Coaster', 'Supplier model: GS-10
Catalogue page: 238', NULL, '0', 'assets/supplier/p238-19791.webp'),
('QF-GS-12', 'qf-gs-12', 'Corporate gift set · GS-12', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000mAh Bamboo Wireless Powerbank, Bamboo Pen, Bamboo USB Flash Drive, Bamboo Keychain - 8 GB', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000mAh Bamboo Wireless Powerbank, Bamboo Pen, Bamboo USB Flash Drive, Bamboo Keychain - 8 GB', 'Supplier model: GS-12
Catalogue page: 238', NULL, '0', 'assets/supplier/p238-19803.webp'),
('QF-GS-17', 'qf-gs-17', 'Corporate gift set · GS-17', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Pen holder with Wireless Charger, Wireless Charger Speaker ( Cement & Bamboo material )', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Pen holder with Wireless Charger, Wireless Charger Speaker ( Cement & Bamboo material )', 'Supplier model: GS-17
Catalogue page: 239', NULL, '0', 'assets/supplier/p239-19826.webp'),
('QF-GS-13', 'qf-gs-13', 'Corporate gift set · GS-13', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Black Mobile Phone Stand, Black Metal Pen with Stylus, Black Slide USB Flash Drive - 8 GB, Black Flash Light', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Black Mobile Phone Stand, Black Metal Pen with Stylus, Black Slide USB Flash Drive - 8 GB, Black Flash Light', 'Supplier model: GS-13
Catalogue page: 239', NULL, '0', 'assets/supplier/p239-19837.webp'),
('QF-GS-14', 'qf-gs-14', 'Corporate gift set · GS-14', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 10,000 mAh Wireless Powerbank with Suction Cup, Silver Metal Light-Up USB Flash Drive - 16 GB', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 10,000 mAh Wireless Powerbank with Suction Cup, Silver Metal Light-Up USB Flash Drive - 16 GB', 'Supplier model: GS-14
Catalogue page: 239', NULL, '0', 'assets/supplier/p239-19849.webp'),
('QF-GS-15', 'qf-gs-15', 'Corporate gift set · GS-15', 'combination-gift-sets', 'alqoud-catalogue', 'White Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 5,000 mAh Mini Size Promotional Powerbank, White Metal Pen with Stylus and LED light, White Slide USB Flash Drive - 8 GB', 'White Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 5,000 mAh Mini Size Promotional Powerbank, White Metal Pen with Stylus and LED light, White Slide USB Flash Drive - 8 GB', 'Supplier model: GS-15
Catalogue page: 239', NULL, '0', 'assets/supplier/p239-19861.webp'),
('QF-GS-21', 'qf-gs-21', 'Corporate gift set · GS-21', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Light-up Multi-charging cable, Multi-functional Desktop Penholder with Wireless Charging, 10,000mAh Light-up Wireless Powerbank', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Light-up Multi-charging cable, Multi-functional Desktop Penholder with Wireless Charging, 10,000mAh Light-up Wireless Powerbank', 'Supplier model: GS-21
Catalogue page: 240', NULL, '0', 'assets/supplier/p240-19869.webp'),
('QF-GS-22', 'qf-gs-22', 'Corporate gift set · GS-22', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8000 mAh Cork & Wheat Straw Wireless Powerbank, Cork and Metal Pen', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8000 mAh Cork & Wheat Straw Wireless Powerbank, Cork and Metal Pen', 'Supplier model: GS-22
Catalogue page: 240', NULL, '0', 'assets/supplier/p240-19888.webp'),
('QF-GS-18', 'qf-gs-18', 'Corporate gift set · GS-18', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Glass and Bamboo Flask, Glass and Bamboo Lunchbox', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Glass and Bamboo Flask, Glass and Bamboo Lunchbox', 'Supplier model: GS-18
Catalogue page: 240', NULL, '0', 'assets/supplier/p240-19894.webp'),
('QF-GS-19', 'qf-gs-19', 'Corporate gift set · GS-19', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Stainless Steel Bottle with Bamboo Lid, Lamp with Wireless Charger & Speaker', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Stainless Steel Bottle with Bamboo Lid, Lamp with Wireless Charger & Speaker', 'Supplier model: GS-19
Catalogue page: 240', NULL, '0', 'assets/supplier/p240-19906.webp'),
('QF-GS-25', 'qf-gs-25', 'Corporate gift set · GS-25', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Wireless Charger, Bamboo USB Flash Drive - 8 GB, Bamboo Pen with Silver parts', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Wireless Charger, Bamboo USB Flash Drive - 8 GB, Bamboo Pen with Silver parts', 'Supplier model: GS-25
Catalogue page: 241', NULL, '0', 'assets/supplier/p241-19919.webp'),
('QF-GS-26', 'qf-gs-26', 'Corporate gift set · GS-26', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Notebook, Black Rubberized Metal Pen with Stylus, Wireless Charging Mousepad', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Notebook, Black Rubberized Metal Pen with Stylus, Wireless Charging Mousepad', 'Supplier model: GS-26
Catalogue page: 241', NULL, '0', 'assets/supplier/p241-19930.webp'),
('QF-GS-23', 'qf-gs-23', 'Corporate gift set · GS-23', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Cork Pen with Stylus, Metal keychain with cork strap, RFID Protected Cork Card Holder', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Cork Pen with Stylus, Metal keychain with cork strap, RFID Protected Cork Card Holder', 'Supplier model: GS-23
Catalogue page: 241', NULL, '0', 'assets/supplier/p241-19941.webp'),
('QF-GS-24', 'qf-gs-24', 'Corporate gift set · GS-24', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Flask, Bamboo Wireless Charger Stand, Bamboo Bluetooth Speaker', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Flask, Bamboo Wireless Charger Stand, Bamboo Bluetooth Speaker', 'Supplier model: GS-24
Catalogue page: 241', NULL, '0', 'assets/supplier/p241-19953.webp'),
('QF-GS-29', 'qf-gs-29', 'Corporate gift set · GS-29', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Black Stainless Steel Bottle, Black A6 Size PU Notebook, Black Aluminum Pens with Stylus, Black Leather RFID Protected Card Holder, Black Metal Keychain', 'Supplier model: GS-29
Catalogue page: 242', NULL, '0', 'assets/supplier/p242-19965.webp'),
('QF-GS-30', 'qf-gs-30', 'Corporate gift set · GS-30', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Glass with Bamboo Lid Flask, Travel Cup with Bamboo Lid, Cork Tea Coaster', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Glass with Bamboo Lid Flask, Travel Cup with Bamboo Lid, Cork Tea Coaster', 'Supplier model: GS-30
Catalogue page: 242', NULL, '0', 'assets/supplier/p242-19973.webp'),
('QF-GS-28', 'qf-gs-28', 'Corporate gift set · GS-28', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Stainless Steel Bottle, 8,000 mAh Powerbank with Built-in Cables, Metal USB Flash Drive with Keyring - 8 GB, Rubberized Metal Pen with Stylus', 'Supplier model: GS-28
Catalogue page: 242', NULL, '0', 'assets/supplier/p242-19984.webp'),
('QF-GS-27', 'qf-gs-27', 'Corporate gift set · GS-27', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Cork Cover A5 Size Notebook, Cork Foldable Mouse pad with Wireless Charger', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Cork Cover A5 Size Notebook, Cork Foldable Mouse pad with Wireless Charger', 'Supplier model: GS-27
Catalogue page: 242', NULL, '0', 'assets/supplier/p242-19996.webp'),
('QF-GS-32', 'qf-gs-32', 'Corporate gift set · GS-32', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bluetooth Speaker with Wireless Charging, Light-up USB Flash Drive - 16 GB, Light-up Multi-charging Cable, 8,000 mAh Light-up Wireless Powerbank', 'Supplier model: GS-32
Catalogue page: 243', NULL, '0', 'assets/supplier/p243-20003.webp'),
('QF-GS-34', 'qf-gs-34', 'Corporate gift set · GS-34', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Pen with Case, 8,000 mAh Bamboo Wireless Powerbank', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Pen with Case, 8,000 mAh Bamboo Wireless Powerbank', 'Supplier model: GS-34
Catalogue page: 243', NULL, '0', 'assets/supplier/p243-20020.webp'),
('QF-GS-35', 'qf-gs-35', 'Corporate gift set · GS-35', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Wireless Charger, Travel Cup with Bamboo Lid & Spoon, Triangular Wooden Desk Clock', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Wireless Charger, Travel Cup with Bamboo Lid & Spoon, Triangular Wooden Desk Clock', 'Supplier model: GS-35
Catalogue page: 243', NULL, '0', 'assets/supplier/p243-20026.webp'),
('QF-GS-37', 'qf-gs-37', 'Corporate gift set · GS-37', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000 mAh Bamboo Wireless Powerbank, Bamboo Desk/Wall Clock, Bamboo Pen with Case, Metal Keychain with Bamboo', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000 mAh Bamboo Wireless Powerbank, Bamboo Desk/Wall Clock, Bamboo Pen with Case, Metal Keychain with Bamboo', 'Supplier model: GS-37
Catalogue page: 243', NULL, '0', 'assets/supplier/p243-20040.webp'),
('QF-GS-41', 'qf-gs-41', 'Corporate gift set · GS-41', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 5,000 mAh Mini Size Powerbank, A6 Size PU Notebook, Zink Pen, 20mm Lanyard with Reel Badge, 2 sided PVC ID Card Holder, Ceramic Mug', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 5,000 mAh Mini Size Powerbank, A6 Size PU Notebook, Zink Pen, 20mm Lanyard with Reel Badge, 2 sided PVC ID Card Holder, Ceramic Mug', 'Supplier model: GS-41
Catalogue page: 244', NULL, '0', 'assets/supplier/p244-20078.webp'),
('QF-GS-39', 'qf-gs-39', 'Corporate gift set · GS-39', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000 mAh Powerbank with built-in cables, Round Mobile Grip and Stand, Black Metal USB Flash Drive with Ring - 8GB', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : 8,000 mAh Powerbank with built-in cables, Round Mobile Grip and Stand, Black Metal USB Flash Drive with Ring - 8GB', 'Supplier model: GS-39
Catalogue page: 244', NULL, '0', 'assets/supplier/p244-20084.webp'),
('QF-GS-40', 'qf-gs-40', 'Corporate gift set · GS-40', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : RFID Protected Slim Wallet, 5,000 mAh Mini Size Powerbank', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : RFID Protected Slim Wallet, 5,000 mAh Mini Size Powerbank', 'Supplier model: GS-40
Catalogue page: 244', NULL, '0', 'assets/supplier/p244-20101.webp'),
('QF-GS-38', 'qf-gs-38', 'Corporate gift set · GS-38', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Dorniel Notebook, Bamboo Pen, Metal Keychain with Bamboo, Bamboo USB Flash Drive - 8GB', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Dorniel Notebook, Bamboo Pen, Metal Keychain with Bamboo, Bamboo USB Flash Drive - 8GB', 'Supplier model: GS-38
Catalogue page: 244', NULL, '0', 'assets/supplier/p244-20117.webp'),
('QF-GS-044', 'qf-gs-044', 'Corporate gift set · GS-044', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size RPET Fabric Notebook. Metal pen with RPET Fabric Grip', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size RPET Fabric Notebook. Metal pen with RPET Fabric Grip', 'Supplier model: GS-044
Catalogue page: 245', NULL, '0', 'assets/supplier/p245-20125.webp'),
('QF-GS-42', 'qf-gs-42', 'Corporate gift set · GS-42', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Promotional Glass Bottle, Travel Cup with Bamboo Lid & Spoon, Rectangular Crystal for Engraving, Round Crystal USB Flash Drive - 16 GB', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Promotional Glass Bottle, Travel Cup with Bamboo Lid & Spoon, Rectangular Crystal for Engraving, Round Crystal USB Flash Drive - 16 GB', 'Supplier model: GS-42
Catalogue page: 245', NULL, '0', 'assets/supplier/p245-20136.webp'),
('QF-GS-43', 'qf-gs-43', 'Corporate gift set · GS-43', 'combination-gift-sets', 'alqoud-catalogue', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Travel Tumbler with Bamboo & Clear Lid, Black Ceramic Mug with Bamboo Handle & Lid', 'Natural Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Travel Tumbler with Bamboo & Clear Lid, Black Ceramic Mug with Bamboo Handle & Lid', 'Supplier model: GS-43
Catalogue page: 245', NULL, '0', 'assets/supplier/p245-20145.webp'),
('QF-GS-045', 'qf-gs-045', 'Corporate gift set · GS-045', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : RPET Fabric Business Card Holder, Metal Keychain with RPET Fabric Strap and Metal pen with RPET Fabric Grip', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : RPET Fabric Business Card Holder, Metal Keychain with RPET Fabric Strap and Metal pen with RPET Fabric Grip', 'Supplier model: GS-045
Catalogue page: 245', NULL, '0', 'assets/supplier/p245-20162.webp'),
('QF-GS-047', 'qf-gs-047', 'Corporate gift set · GS-047', 'combination-gift-sets', 'alqoud-catalogue', 'Bamboo Notebook and Pen Gift Set. Natural Cardboard gift box with transparent window and cushion inside for product protection and better presentation. Product includes : A5 Size Bamboo Cover notebook and Bamboo Pen', 'Bamboo Notebook and Pen Gift Set. Natural Cardboard gift box with transparent window and cushion inside for product protection and better presentation. Product includes : A5 Size Bamboo Cover notebook and Bamboo Pen', 'Supplier model: GS-047
Catalogue page: 246', NULL, '0', 'assets/supplier/p246-20176.webp'),
('QF-GS-046', 'qf-gs-046', 'Corporate gift set · GS-046', 'combination-gift-sets', 'alqoud-catalogue', '2pcs Wine Glass giftset box with cushion inside for product protection and better presentation. Perfect for Gifting, Home Decor & Dinner Party Item', '2pcs Wine Glass giftset box with cushion inside for product protection and better presentation. Perfect for Gifting, Home Decor & Dinner Party Item', 'Supplier model: GS-046
Catalogue page: 246', NULL, '0', 'assets/supplier/p246-20194.webp'),
('QF-GS-049', 'qf-gs-049', 'Corporate gift set · GS-049', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bottle with Sadu design sleeves. A5 Size Notebook. 10,000 mAh Wireless Powerbank', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bottle with Sadu design sleeves. A5 Size Notebook. 10,000 mAh Wireless Powerbank', 'Supplier model: GS-049
Catalogue page: 247', NULL, '0', 'assets/supplier/p247-20235.webp'),
('QF-GS-048', 'qf-gs-048', 'Corporate gift set · GS-048', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Sadu Notebook. 10,000 mAh Wireless Powerbank', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Size Sadu Notebook. 10,000 mAh Wireless Powerbank', 'Supplier model: GS-048
Catalogue page: 247', NULL, '0', 'assets/supplier/p247-20273.webp');
INSERT INTO incoming_products VALUES
('QF-GS-050', 'qf-gs-050', 'Corporate gift set · GS-050', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Cork Notebook, Cork Pen, Cork Tumbler & Cup, Cork Tea Coaster, Cork mousepad, ID Card Holder & Reel Badge', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Cork Notebook, Cork Pen, Cork Tumbler & Cup, Cork Tea Coaster, Cork mousepad, ID Card Holder & Reel Badge', 'Supplier model: GS-050
Catalogue page: 248', NULL, '0', 'assets/supplier/p248-20368.webp'),
('QF-GS-051', 'qf-gs-051', 'Corporate gift set · GS-051', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : RPET Notebook, RPET Pen, RPET Wireless Charger & Mousepad, Stainless Steel Bottle, Desk Sign Holder, ID Card Holder & Reel Badge', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : RPET Notebook, RPET Pen, RPET Wireless Charger & Mousepad, Stainless Steel Bottle, Desk Sign Holder, ID Card Holder & Reel Badge', 'Supplier model: GS-051
Catalogue page: 248', NULL, '0', 'assets/supplier/p248-20395.webp'),
('QF-GS-053', 'qf-gs-053', 'Corporate gift set · GS-053', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Notebook, Bamboo Pen, Ceramic Mug with Bamboo Lid & Handle, Bamboo WIreless charger with Mug Warmer, Multi-charging cable', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Notebook, Bamboo Pen, Ceramic Mug with Bamboo Lid & Handle, Bamboo WIreless charger with Mug Warmer, Multi-charging cable', 'Supplier model: GS-053
Catalogue page: 249', NULL, '0', 'assets/supplier/p249-20428.webp'),
('QF-GS-052', 'qf-gs-052', 'Corporate gift set · GS-052', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Notebook, Bamboo Pen, Bamboo Bottle, Bamboo USB Flash Drive, Bamboo Wireless charing mousepad, Bamboo Speaker', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Notebook, Bamboo Pen, Bamboo Bottle, Bamboo USB Flash Drive, Bamboo Wireless charing mousepad, Bamboo Speaker', 'Supplier model: GS-052
Catalogue page: 249', NULL, '0', 'assets/supplier/p249-20500.webp'),
('QF-GS-055', 'qf-gs-055', 'Corporate gift set · GS-055', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Black PU Notebook. PU ID card holder with leather lace. Black PU USB Flash Drive', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Black PU Notebook. PU ID card holder with leather lace. Black PU USB Flash Drive', 'Supplier model: GS-055
Catalogue page: 250', NULL, '0', 'assets/supplier/p250-20544.webp'),
('QF-GS-054', 'qf-gs-054', 'Corporate gift set · GS-054', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Black Leather Notebook. Pen with Stylus, 8,000 mAh Powerbank with built-in cables, Black Metal USB Flash Drive - 8GB. Black Reel Badge', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : A5 Black Leather Notebook. Pen with Stylus, 8,000 mAh Powerbank with built-in cables, Black Metal USB Flash Drive - 8GB. Black Reel Badge', 'Supplier model: GS-054
Catalogue page: 250', NULL, '0', 'assets/supplier/p250-20550.webp'),
('QF-GS-056', 'qf-gs-056', 'Corporate gift set · GS-056', 'combination-gift-sets', 'alqoud-catalogue', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Notebook, Bamboo Pen, Bamboo Earphones, Bamboo Mobile Stand, Bamboo USB Flash Drive', 'Black Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Bamboo Notebook, Bamboo Pen, Bamboo Earphones, Bamboo Mobile Stand, Bamboo USB Flash Drive', 'Supplier model: GS-056
Catalogue page: 251', NULL, '0', 'assets/supplier/p251-20624.webp'),
('QF-GS-057', 'qf-gs-057', 'Corporate gift set · GS-057', 'combination-gift-sets', 'alqoud-catalogue', 'Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Recycled Plastic & Bamboo Speaker, Recycled Plastic & Bamboo Wireless charger, Bamboo Car Charger, Mobile Phone Holder', 'Cardboard gift box with cushion inside for product protection and better presentation. Product includes : Recycled Plastic & Bamboo Speaker, Recycled Plastic & Bamboo Wireless charger, Bamboo Car Charger, Mobile Phone Holder', 'Supplier model: GS-057
Catalogue page: 251', NULL, '0', 'assets/supplier/p251-20671.webp'),
('QF-GB-164', 'qf-gb-164', 'Rectangular shaped container with a flat base and sides, made from white cardboard material · GB-164', 'product-packaging', 'alqoud-catalogue', 'Rectangular shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Rectangular shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Supplier model: GB-164
Catalogue page: 253', NULL, '0', 'assets/supplier/p253-20743.webp'),
('QF-GB-166', 'qf-gb-166', 'Rectangular shaped container with a flat base and sides, made from white cardboard material · GB-166', 'product-packaging', 'alqoud-catalogue', 'Rectangular shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Rectangular shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Supplier model: GB-166
Catalogue page: 253', NULL, '0', 'assets/supplier/p253-20743.webp'),
('QF-GB-161', 'qf-gb-161', 'Square shaped container with a flat base and sides, made from white cardboard material · GB-161', 'product-packaging', 'alqoud-catalogue', 'Square shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Square shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Supplier model: GB-161
Catalogue page: 253', NULL, '0', 'assets/supplier/p253-20725.webp'),
('QF-GB-162', 'qf-gb-162', 'Square shaped container with a flat base and sides, made from white cardboard material · GB-162', 'product-packaging', 'alqoud-catalogue', 'Square shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Square shaped container with a flat base and sides, made from white cardboard material. Product Size : Available in 2 sizes', 'Supplier model: GB-162
Catalogue page: 253', NULL, '0', 'assets/supplier/p253-20725.webp'),
('QF-GB-R', 'qf-gb-r', 'Recycled Packing Box · GB-R', 'product-packaging', 'alqoud-catalogue', 'Recycled Packing Box. Rectangular shaped container with a flat base and sides, made from Recycled paper material. Product Size : 210 x 165 x 46 mm', 'Recycled Packing Box. Rectangular shaped container with a flat base and sides, made from Recycled paper material. Product Size : 210 x 165 x 46 mm', 'Supplier model: GB-R
Catalogue page: 253', NULL, '0', 'assets/supplier/p253-20749.webp'),
('QF-GB-W', 'qf-gb-w', 'White Packing Box · GB-W', 'product-packaging', 'alqoud-catalogue', 'White Packing Box. Cardboard box with front flap opening. Product Size : 160 x 200 mm', 'White Packing Box. Cardboard box with front flap opening. Product Size : 160 x 200 mm', 'Supplier model: GB-W
Catalogue page: 253', NULL, '0', 'assets/supplier/p253-20764.webp'),
('QF-GB-BK-XXL', 'qf-gb-bk-xxl', 'Packing container with a flat base and sides, made from black cardboard material · GB-BK-XXL', 'product-packaging', 'alqoud-catalogue', 'Packing container with a flat base and sides, made from black cardboard material. Product Size : 355 x 355 x 105 mm', 'Packing container with a flat base and sides, made from black cardboard material. Product Size : 355 x 355 x 105 mm', 'Supplier model: GB-BK-XXL
Catalogue page: 254', NULL, '0', 'assets/supplier/p254-20794.webp'),
('QF-GB-BK-XL-P', 'qf-gb-bk-xl-p', 'Luxury packing box, made from plastic with wood finish · GB-BK-XL-P', 'product-packaging', 'alqoud-catalogue', 'Luxury packing box, made from plastic with wood finish. Product Size : 280 x 280 x 105 mm', 'Luxury packing box, made from plastic with wood finish. Product Size : 280 x 280 x 105 mm', 'Supplier model: GB-BK-XL-P
Catalogue page: 254', NULL, '0', 'assets/supplier/p254-20804.webp'),
('QF-GB-R-L', 'qf-gb-r-l', 'Recycled Packing Box · GB-R-L', 'product-packaging', 'alqoud-catalogue', 'Recycled Packing Box. Rectangular shaped container with a flat base and sides, made from Recycled paper material. Product Size : 260 x 290 x 105 mm', 'Recycled Packing Box. Rectangular shaped container with a flat base and sides, made from Recycled paper material. Product Size : 260 x 290 x 105 mm', 'Supplier model: GB-R-L
Catalogue page: 254', NULL, '0', 'assets/supplier/p254-20772.webp'),
('QF-GB-BK-XL', 'qf-gb-bk-xl', 'Black Packing Box · GB-BK-XL', 'product-packaging', 'alqoud-catalogue', 'Black Packing Box. Rectangular shaped container with a flat base and sides, made from cardboard material. Product Size : 260 x 290 x 105 mm', 'Black Packing Box. Rectangular shaped container with a flat base and sides, made from cardboard material. Product Size : 260 x 290 x 105 mm', 'Supplier model: GB-BK-XL
Catalogue page: 254', NULL, '0', 'assets/supplier/p254-20782.webp'),
('QF-GB-GE01KR', 'qf-gb-ge01kr', 'Multi-function box made from Kraft Paper, Can fit most of your promotional products · GB-GE01KR', 'product-packaging', 'alqoud-catalogue', 'Multi-function box made from Kraft Paper, Can fit most of your promotional products. Product Size : 225 x 350 x 110 mm', 'Multi-function box made from Kraft Paper, Can fit most of your promotional products. Product Size : 225 x 350 x 110 mm', 'Supplier model: GB-GE01KR
Catalogue page: 255', NULL, '0', 'assets/supplier/p255-20811.webp'),
('QF-GB-BK-L', 'qf-gb-bk-l', 'Packing container with a flat base and sides, made from black cardboard material · GB-BK-L', 'product-packaging', 'alqoud-catalogue', 'Packing container with a flat base and sides, made from black cardboard material. Product Size : 275 x 255 x 45 mm', 'Packing container with a flat base and sides, made from black cardboard material. Product Size : 275 x 255 x 45 mm', 'Supplier model: GB-BK-L
Catalogue page: 255', NULL, '0', 'assets/supplier/p255-20832.webp'),
('QF-GB-BK-S', 'qf-gb-bk-s', 'Packing box with magnetic flap · GB-BK-S', 'product-packaging', 'alqoud-catalogue', 'Packing box with magnetic flap. Made from black cardboard material. Product Size : 190 x 165 mm', 'Packing box with magnetic flap. Made from black cardboard material. Product Size : 190 x 165 mm', 'Supplier model: GB-BK-S
Catalogue page: 255', NULL, '0', 'assets/supplier/p255-20826.webp'),
('QF-GB-R-TM1', 'qf-gb-r-tm1', 'Bottle Packing Gift Box · GB-R-TM1', 'product-packaging', 'alqoud-catalogue', 'Bottle Packing Gift Box. Rectangular Box made from Recycled paper material. Product Size : Available in 2 Sizes', 'Bottle Packing Gift Box. Rectangular Box made from Recycled paper material. Product Size : Available in 2 Sizes', 'Supplier model: GB-R-TM1
Catalogue page: 255', NULL, '0', 'assets/supplier/p255-20838.webp'),
('QF-GB-R-TM2', 'qf-gb-r-tm2', 'Bottle Packing Gift Box · GB-R-TM2', 'product-packaging', 'alqoud-catalogue', 'Bottle Packing Gift Box. Rectangular Box made from Recycled paper material. Product Size : Available in 2 Sizes', 'Bottle Packing Gift Box. Rectangular Box made from Recycled paper material. Product Size : Available in 2 Sizes', 'Supplier model: GB-R-TM2
Catalogue page: 255', NULL, '0', 'assets/supplier/p255-20838.webp'),
('QF-MB-GS', 'qf-mb-gs', 'Notebook & Pen Gift Box · MB-GS', 'product-packaging', 'alqoud-catalogue', 'Notebook & Pen Gift Box. Cardboard box with clear window opening on front. Fits a normal A5 size notebook and a pen. Product Size : 205 x 255 x 25 mm', 'Notebook & Pen Gift Box. Cardboard box with clear window opening on front. Fits a normal A5 size notebook and a pen. Product Size : 205 x 255 x 25 mm', 'Supplier model: MB-GS
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20851.webp'),
('QF-HYG-25', 'qf-hyg-25', 'Plastic Case, Transparent Plastic · HYG-25', 'product-packaging', 'alqoud-catalogue', 'Plastic Case, Transparent Plastic. Made of high grade durable plastic. Product Size : 195 x 105 x 25 mm', 'Plastic Case, Transparent Plastic. Made of high grade durable plastic. Product Size : 195 x 105 x 25 mm', 'Supplier model: HYG-25
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20857.webp'),
('QF-267-PS', 'qf-267-ps', 'Plastic Medal Box · 267-PS', 'product-packaging', 'alqoud-catalogue', 'Plastic Medal Box. A stylish and economical presentation case to display a medal. Transparent Front cover with solid black base. Fits a 50mm medal. Product Size : 75 x 105 x 15 mm', 'Plastic Medal Box. A stylish and economical presentation case to display a medal. Transparent Front cover with solid black base. Fits a 50mm medal. Product Size : 75 x 105 x 15 mm', 'Supplier model: 267-PS
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-208670.webp'),
('QF-267-PPB', 'qf-267-ppb', 'Pin & Badge Packing Box · 267-PPB', 'product-packaging', 'alqoud-catalogue', 'Pin & Badge Packing Box. Transparent Cover, Solid Black Plastic Base with Foam material to hold the product. Product Size : Available in 3 different sizes', 'Pin & Badge Packing Box. Transparent Cover, Solid Black Plastic Base with Foam material to hold the product. Product Size : Available in 3 different sizes', 'Supplier model: 267-PPB
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20879.webp'),
('QF-267-PPB-XL', 'qf-267-ppb-xl', 'Pin & Badge Packing Box · 267-PPB-XL', 'product-packaging', 'alqoud-catalogue', 'Pin & Badge Packing Box. Transparent Cover, Solid Black Plastic Base with Foam material to hold the product. Product Size : 105 x 85 mm', 'Pin & Badge Packing Box. Transparent Cover, Solid Black Plastic Base with Foam material to hold the product. Product Size : 105 x 85 mm', 'Supplier model: 267-PPB-XL
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20891.webp'),
('QF-267-PPB-B', 'qf-267-ppb-b', 'Product Packaging · 267-PPB-B', 'product-packaging', 'alqoud-catalogue', 'Product Packaging · 267-PPB-B', 'Product Packaging · 267-PPB-B', 'Supplier model: 267-PPB-B
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20885.webp'),
('QF-267-PPB-S', 'qf-267-ppb-s', 'Product Packaging · 267-PPB-S', 'product-packaging', 'alqoud-catalogue', 'Product Packaging · 267-PPB-S', 'Product Packaging · 267-PPB-S', 'Supplier model: 267-PPB-S
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20897.webp'),
('QF-267-MB', 'qf-267-mb', 'Product Packaging · 267-MB', 'product-packaging', 'alqoud-catalogue', 'Product Packaging · 267-MB', 'Product Packaging · 267-MB', 'Supplier model: 267-MB
Catalogue page: 256', NULL, '0', 'assets/supplier/p256-20891.webp'),
('QF-USB-PB', 'qf-usb-pb', 'PU Leather Zippered Pouch · USB-PB', 'product-packaging', 'alqoud-catalogue', 'PU Leather Zippered Pouch. Product Size : 80 mm (dia)', 'PU Leather Zippered Pouch. Product Size : 80 mm (dia)', 'Supplier model: USB-PB
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20908.webp'),
('QF-565-8', 'qf-565-8', 'Plastic Packing for USB Flash Card · 565-8', 'product-packaging', 'alqoud-catalogue', 'Plastic Packing for USB Flash Card. Product Size : 72 x 105 mm', 'Plastic Packing for USB Flash Card. Product Size : 72 x 105 mm', 'Supplier model: 565-8
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20954.webp'),
('QF-706', 'qf-706', 'Aluminum Window USB Packing Box · 706', 'product-packaging', 'alqoud-catalogue', 'Aluminum Window USB Packing Box. Silver & Black - with transparent window. Product Size : 100 x 80 x 25 mm', 'Aluminum Window USB Packing Box. Silver & Black - with transparent window. Product Size : 100 x 80 x 25 mm', 'Supplier model: 706
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20954.webp'),
('QF-USB-B-CL', 'qf-usb-b-cl', 'Aluminum Window USB Packing Box · USB-B-CL', 'product-packaging', 'alqoud-catalogue', 'Aluminum Window USB Packing Box. Silver with transparent window. Product Size : 115 x 85 x 22 mm', 'Aluminum Window USB Packing Box. Silver with transparent window. Product Size : 115 x 85 x 22 mm', 'Supplier model: USB-B-CL
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20959.webp'),
('QF-264', 'qf-264', 'Aluminum Rectangular Box for Pen and USB Flash Drive · 264', 'product-packaging', 'alqoud-catalogue', 'Aluminum Rectangular Box for Pen and USB Flash Drive. This gift set has a logo space on top of the lid which allows a corporate logo to be printed by a full colour printing with epoxy. Product Size : 140 × 70 mm', 'Aluminum Rectangular Box for Pen and USB Flash Drive. This gift set has a logo space on top of the lid which allows a corporate logo to be printed by a full colour printing with epoxy. Product Size : 140 × 70 mm', 'Supplier model: 264
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-209700.webp'),
('QF-GB-PNUSB', 'qf-gb-pnusb', 'Pen and USB Flash Gift Packing Box · GB-PNUSB', 'product-packaging', 'alqoud-catalogue', 'Pen and USB Flash Gift Packing Box. Cardboard box with foam. Product Size : 170 x 65 x 28 mm', 'Pen and USB Flash Gift Packing Box. Cardboard box with foam. Product Size : 170 x 65 x 28 mm', 'Supplier model: GB-PNUSB
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20965.webp'),
('QF-565-9-S', 'qf-565-9-s', 'Leather Pouch for USB Flash Drive · 565-9-S', 'product-packaging', 'alqoud-catalogue', 'Leather Pouch for USB Flash Drive. Product Size : 70 x 40 mm', 'Leather Pouch for USB Flash Drive. Product Size : 70 x 40 mm', 'Supplier model: 565-9-S
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20924.webp'),
('QF-565-9', 'qf-565-9', 'Leather Pouch for USB Flash Drive · 565-9', 'product-packaging', 'alqoud-catalogue', 'Leather Pouch for USB Flash Drive. Product Size : 100 x 65 mm', 'Leather Pouch for USB Flash Drive. Product Size : 100 x 65 mm', 'Supplier model: 565-9
Catalogue page: 257', NULL, '0', 'assets/supplier/p257-20936.webp'),
('QF-LPB-04', 'qf-lpb-04', 'Cork Pen Box with velvet interior · LPB-04', 'product-packaging', 'alqoud-catalogue', 'Cork Pen Box with velvet interior. Product Size : 180 x 55 x 35 mm', 'Cork Pen Box with velvet interior. Product Size : 180 x 55 x 35 mm', 'Supplier model: LPB-04
Catalogue page: 258', NULL, '0', 'assets/supplier/p258-20989.webp'),
('QF-GB-PNWD02', 'qf-gb-pnwd02', 'Wooden Pen Box with velvet interior · GB-PNWD02', 'product-packaging', 'alqoud-catalogue', 'Wooden Pen Box with velvet interior. Product Size : 197 x 80 x 45 mm', 'Wooden Pen Box with velvet interior. Product Size : 197 x 80 x 45 mm', 'Supplier model: GB-PNWD02
Catalogue page: 258', NULL, '0', 'assets/supplier/p258-20995.webp'),
('QF-LPB-05', 'qf-lpb-05', 'Bamboo Tube Pen Case · LPB-05', 'product-packaging', 'alqoud-catalogue', 'Bamboo Tube Pen Case. Product Size : 160 x 25 (dia) mm', 'Bamboo Tube Pen Case. Product Size : 160 x 25 (dia) mm', 'Supplier model: LPB-05
Catalogue page: 258', NULL, '0', 'assets/supplier/p258-20983.webp'),
('QF-PPB-10', 'qf-ppb-10', 'Bamboo Pen Box with velvet interior · PPB-10', 'product-packaging', 'alqoud-catalogue', 'Bamboo Pen Box with velvet interior. Product Size : 175 x 68 x 28 mm', 'Bamboo Pen Box with velvet interior. Product Size : 175 x 68 x 28 mm', 'Supplier model: PPB-10
Catalogue page: 258', NULL, '0', 'assets/supplier/p258-20977.webp'),
('QF-LPB-01', 'qf-lpb-01', 'Product Packaging · LPB-01', 'product-packaging', 'alqoud-catalogue', 'High Quality & Luxurious Design Leather Black Cover with white stitches and soft white velvet interior. Product Size : 175 x 68 x 38 mm', 'High Quality & Luxurious Design Leather Black Cover with white stitches and soft white velvet interior. Product Size : 175 x 68 x 38 mm', 'Supplier model: LPB-01
Catalogue page: 258', NULL, '0', 'assets/supplier/p258-21007.webp'),
('QF-LPB-02', 'qf-lpb-02', 'Product Packaging · LPB-02', 'product-packaging', 'alqoud-catalogue', 'High Quality & Luxurious Design Leather Black Cover with white stitches and soft white velvet interior. Product Size : 195 x 95 x 45 mm', 'High Quality & Luxurious Design Leather Black Cover with white stitches and soft white velvet interior. Product Size : 195 x 95 x 45 mm', 'Supplier model: LPB-02
Catalogue page: 258', NULL, '0', 'assets/supplier/p258-21018.webp'),
('QF-GB-PNWD01', 'qf-gb-pnwd01', 'Glossy Black Design High Quality Hard Wood Material with soft velvet interior · GB-PNWD01', 'product-packaging', 'alqoud-catalogue', 'Glossy Black Design High Quality Hard Wood Material with soft velvet interior. Product Size : 200 x 80 x 45 mm', 'Glossy Black Design High Quality Hard Wood Material with soft velvet interior. Product Size : 200 x 80 x 45 mm', 'Supplier model: GB-PNWD01
Catalogue page: 259', NULL, '0', 'assets/supplier/p259-21032.webp'),
('QF-PPB-02', 'qf-ppb-02', 'Black Cardboard material box with velvet inside · PPB-02', 'product-packaging', 'alqoud-catalogue', 'Black Cardboard material box with velvet inside. Product Size : 185 x 60 x 25 mm', 'Black Cardboard material box with velvet inside. Product Size : 185 x 60 x 25 mm', 'Supplier model: PPB-02
Catalogue page: 259', NULL, '0', 'assets/supplier/p259-21038.webp'),
('QF-PPB-03', 'qf-ppb-03', 'Great Packing Design, Cardboard with Felt Material · PPB-03', 'product-packaging', 'alqoud-catalogue', 'Great Packing Design, Cardboard with Felt Material. Product Size : 180 x 65 x 25 mm', 'Great Packing Design, Cardboard with Felt Material. Product Size : 180 x 65 x 25 mm', 'Supplier model: PPB-03
Catalogue page: 259', NULL, '0', 'assets/supplier/p259-21043.webp'),
('QF-PPB-05', 'qf-ppb-05', 'Matte Black Pen Packing Box Cardboard Material · PPB-05', 'product-packaging', 'alqoud-catalogue', 'Matte Black Pen Packing Box Cardboard Material Product Size : 175 x 45 x 25 mm', 'Matte Black Pen Packing Box Cardboard Material Product Size : 175 x 45 x 25 mm', 'Supplier model: PPB-05
Catalogue page: 259', NULL, '0', 'assets/supplier/p259-21048.webp'),
('QF-095', 'qf-095', 'Black Velvet Pen Pouch · 095', 'product-packaging', 'alqoud-catalogue', 'Black Velvet Pen Pouch. Sleek velvet pouch with slide opening that holds a pen. Product Size : 159 x 35 mm', 'Black Velvet Pen Pouch. Sleek velvet pouch with slide opening that holds a pen. Product Size : 159 x 35 mm', 'Supplier model: 095
Catalogue page: 259', NULL, '0', 'assets/supplier/p259-21054.webp'),
('QF-279', 'qf-279', 'Plastic Pen Packing Box.Transparent Plastic Box to fully show your Pen · 279', 'product-packaging', 'alqoud-catalogue', 'Plastic Pen Packing Box.Transparent Plastic Box to fully show your Pen. Product Size : 195 x 95 x 45 mm', 'Plastic Pen Packing Box.Transparent Plastic Box to fully show your Pen. Product Size : 195 x 95 x 45 mm', 'Supplier model: 279
Catalogue page: 259', NULL, '0', 'assets/supplier/p259-21060.webp'),
('QF-PNC', 'qf-pnc', 'Felt Material Pen Packing Pouch · PNC', 'product-packaging', 'alqoud-catalogue', 'Felt Material Pen Packing Pouch. Made of felt in Vivid colours. Product Size : 45 x 165 mm', 'Felt Material Pen Packing Pouch. Made of felt in Vivid colours. Product Size : 45 x 165 mm', 'Supplier model: PNC
Catalogue page: 260', NULL, '0', 'assets/supplier/p260-21071.webp'),
('QF-PNC-100-GRY', 'qf-pnc-100-gry', 'RPET material Pen Pouch · PNC-100-GRY', 'product-packaging', 'alqoud-catalogue', 'RPET material Pen Pouch. Simple and Portable size with textured fabric Product Size : 35 x 158 mm', 'RPET material Pen Pouch. Simple and Portable size with textured fabric Product Size : 35 x 158 mm', 'Supplier model: PNC-100-GRY
Catalogue page: 260', NULL, '0', 'assets/supplier/p260-21078.webp'),
('QF-P262-CUSTOMIZED-SILICONE-USB-FLASH-DRIVE', 'qf-p262-customized-silicone-usb-flash-drive', 'Customized Silicone USB Flash Drive', 'customized-gifts', 'alqoud-catalogue', 'Customized Silicone USB Flash Drive', 'Customized Silicone USB Flash Drive', 'Catalogue page: 262', NULL, '0', 'assets/supplier/p262-212270.webp'),
('QF-P262-CUSTOMIZED-SILICONE-WRISTBANDS', 'qf-p262-customized-silicone-wristbands', 'Customized Silicone Wristbands', 'customized-gifts', 'alqoud-catalogue', 'Customized Silicone Wristbands', 'Customized Silicone Wristbands', 'Catalogue page: 262', NULL, '0', 'assets/supplier/p262-212760.webp'),
('QF-P262-CUSTOMIZED-SILICONE-KEYCHAINS', 'qf-p262-customized-silicone-keychains', 'Customized Silicone Keychains', 'customized-gifts', 'alqoud-catalogue', 'Customized Silicone Keychains', 'Customized Silicone Keychains', 'Catalogue page: 262', NULL, '0', 'assets/supplier/p262-2129001.webp'),
('QF-P263-CUSTOMIZED-BAMBOO-KEYCHAINS', 'qf-p263-customized-bamboo-keychains', 'Customized Bamboo Keychains', 'customized-gifts', 'alqoud-catalogue', 'Customized Bamboo Keychains', 'Customized Bamboo Keychains', 'Catalogue page: 263', NULL, '0', 'assets/supplier/p263-21298.webp'),
('QF-P263-CUSTOMIZED-PVC-KEY-RINGS-MAGNET', 'qf-p263-customized-pvc-key-rings-magnet', 'Customized PVC Key Rings & Magnet', 'customized-gifts', 'alqoud-catalogue', 'Customized PVC Key Rings & Magnet', 'Customized PVC Key Rings & Magnet', 'Catalogue page: 263', NULL, '0', 'assets/supplier/p263-213490.webp'),
('QF-P263-CUSTOMIZED-PVC-PLASTIC-CARDS', 'qf-p263-customized-pvc-plastic-cards', 'Customized PVC Plastic Cards', 'customized-gifts', 'alqoud-catalogue', 'Customized PVC Plastic Cards', 'Customized PVC Plastic Cards', 'Catalogue page: 263', NULL, '0', 'assets/supplier/p263-213380.webp'),
('QF-P264-CUSTOMIZED-PINS-BADGES', 'qf-p264-customized-pins-badges', 'Customized Pins & Badges', 'customized-gifts', 'alqoud-catalogue', 'Customized Pins & Badges', 'Customized Pins & Badges', 'Catalogue page: 264', NULL, '0', 'assets/supplier/p264-214380.webp'),
('QF-P264-CUSTOMIZED-COINS', 'qf-p264-customized-coins', 'Customized Coins', 'customized-gifts', 'alqoud-catalogue', 'Customized Coins', 'Customized Coins', 'Catalogue page: 264', NULL, '0', 'assets/supplier/p264-2150801.webp'),
('QF-P264-CUSTOM-MADE-METAL-TAGS', 'qf-p264-custom-made-metal-tags', 'Custom-made Metal Tags', 'customized-gifts', 'alqoud-catalogue', 'Custom-made Metal Tags', 'Custom-made Metal Tags', 'Catalogue page: 264', NULL, '0', 'assets/supplier/p264-2152101.webp'),
('QF-P265-CUSTOMIZED-RIBBON-WRISTBANDS', 'qf-p265-customized-ribbon-wristbands', 'Customized Ribbon Wristbands', 'customized-gifts', 'alqoud-catalogue', 'Customized Ribbon Wristbands', 'Customized Ribbon Wristbands', 'Catalogue page: 265', NULL, '0', 'assets/supplier/p265-215350.webp'),
('QF-P265-CUSTOMIZED-EMBROIDERY-PATCH', 'qf-p265-customized-embroidery-patch', 'Customized Embroidery Patch', 'customized-gifts', 'alqoud-catalogue', 'Customized Embroidery Patch', 'Customized Embroidery Patch', 'Catalogue page: 265', NULL, '0', 'assets/supplier/p265-2157001.webp'),
('QF-P265-CUSTOM-MADE-COATED-ALUMINUM-NAME-BADGE-FOR', 'qf-p265-custom-made-coated-aluminum-name-badge-for', 'Custom-made Coated Aluminum Name Badge For Full Color Sublimation', 'customized-gifts', 'alqoud-catalogue', 'Custom-made Coated Aluminum Name Badge For Full Color Sublimation', 'Custom-made Coated Aluminum Name Badge For Full Color Sublimation', 'Catalogue page: 265', NULL, '0', 'assets/supplier/p265-2157001.webp'),
('QF-P266-CUSTOMIZED-MAGNETS', 'qf-p266-customized-magnets', 'Customized Magnets', 'customized-gifts', 'alqoud-catalogue', 'Customized Magnets', 'Customized Magnets', 'Catalogue page: 266', NULL, '0', 'assets/supplier/p266-2160401.webp'),
('QF-P266-CUSTOMIZED-SCARF', 'qf-p266-customized-scarf', 'Customized Scarf', 'customized-gifts', 'alqoud-catalogue', 'Customized Scarf', 'Customized Scarf', 'Catalogue page: 266', NULL, '0', 'assets/supplier/p266-216350.webp'),
('QF-P266-CUSTOMIZED-PAPER-SHOPPING-BAG', 'qf-p266-customized-paper-shopping-bag', 'Customized Paper Shopping Bag', 'customized-gifts', 'alqoud-catalogue', 'Customized Paper Shopping Bag', 'Customized Paper Shopping Bag', 'Catalogue page: 266', NULL, '0', 'assets/supplier/p266-21580.webp'),
('QF-P267-CUSTOMIZED-ACRYLIC-AWARDS', 'qf-p267-customized-acrylic-awards', 'Customized Acrylic Awards', 'customized-gifts', 'alqoud-catalogue', 'Customized Acrylic Awards', 'Customized Acrylic Awards', 'Catalogue page: 267', NULL, '0', 'assets/supplier/p267-216580.webp'),
('QF-P267-CUSTOMIZED-ACRYLIC-PUZZLE-WITH-UV-PRINTING', 'qf-p267-customized-acrylic-puzzle-with-uv-printing', 'Customized Acrylic Puzzle with UV Printing', 'customized-gifts', 'alqoud-catalogue', 'Customized Acrylic Puzzle with UV Printing', 'Customized Acrylic Puzzle with UV Printing', 'Catalogue page: 267', NULL, '0', 'assets/supplier/p267-2170701.webp'),
('QF-P267-CUSTOM-MADE-CUTTED-ACRYLICS', 'qf-p267-custom-made-cutted-acrylics', 'Custom Made Cutted Acrylics', 'customized-gifts', 'alqoud-catalogue', 'Custom Made Cutted Acrylics', 'Custom Made Cutted Acrylics', 'Catalogue page: 267', NULL, '0', 'assets/supplier/p267-21686.webp'),
('QF-P268-CUSTOMIZED-TABLE-CALENDARS', 'qf-p268-customized-table-calendars', 'Customized Table Calendars', 'customized-gifts', 'alqoud-catalogue', 'Customized Table Calendars', 'Customized Table Calendars', 'Catalogue page: 268', NULL, '0', 'assets/supplier/p268-217380.webp'),
('QF-P268-CUSTOMIZED-QR-CODE-MENU', 'qf-p268-customized-qr-code-menu', 'Customized QR Code Menu', 'customized-gifts', 'alqoud-catalogue', 'Customized QR Code Menu', 'Customized QR Code Menu', 'Catalogue page: 268', NULL, '0', 'assets/supplier/p268-217730.webp'),
('QF-P268-CUSTOMIZED-TISSUE-BOX', 'qf-p268-customized-tissue-box', 'Customized Tissue Box', 'customized-gifts', 'alqoud-catalogue', 'Customized Tissue Box', 'Customized Tissue Box', 'Catalogue page: 268', NULL, '0', 'assets/supplier/p268-218190.webp'),
('QF-P269-CUSTOM-MADE-INSTAGRAM-FRAME', 'qf-p269-custom-made-instagram-frame', 'Custom-made Instagram Frame', 'customized-gifts', 'alqoud-catalogue', 'Custom-made Instagram Frame', 'Custom-made Instagram Frame', 'Catalogue page: 269', NULL, '0', 'assets/supplier/p269-2184101.webp'),
('QF-P269-CUSTOMIZED-CANVAS-PRINTING', 'qf-p269-customized-canvas-printing', 'Customized Canvas Printing', 'customized-gifts', 'alqoud-catalogue', 'Customized Canvas Printing', 'Customized Canvas Printing', 'Catalogue page: 269', NULL, '0', 'assets/supplier/p269-21868.webp'),
('QF-P269-CUSTOMIZED-CANVAS-PRINTING-WITH-FRAME', 'qf-p269-customized-canvas-printing-with-frame', 'Customized Canvas Printing with Frame', 'customized-gifts', 'alqoud-catalogue', 'Customized Canvas Printing with Frame', 'Customized Canvas Printing with Frame', 'Catalogue page: 269', NULL, '0', 'assets/supplier/p269-2186501.webp'),
('QF-P270-CUSTOM-MADE-BOXES', 'qf-p270-custom-made-boxes', 'Custom-made Boxes', 'customized-gifts', 'alqoud-catalogue', 'Custom-made Boxes', 'Custom-made Boxes', 'Catalogue page: 270', NULL, '0', 'assets/supplier/p270-219020.webp'),
('QF-P270-CUSTOMIZED-ROLL-UPS', 'qf-p270-customized-roll-ups', 'Customized Roll ups', 'customized-gifts', 'alqoud-catalogue', 'Customized Roll ups', 'Customized Roll ups', 'Catalogue page: 270', NULL, '0', 'assets/supplier/p270-218820.webp'),
('QF-P271-CERTIFICATE-HOLDER', 'qf-p271-certificate-holder', 'Certificate Holder', 'customized-gifts', 'alqoud-catalogue', 'Certificate Holder', 'Certificate Holder', 'Catalogue page: 271', NULL, '0', 'assets/supplier/p271-2195901.webp');
INSERT INTO incoming_products VALUES
('QF-P271-OFFICE-DESK-ORGANIZER', 'qf-p271-office-desk-organizer', 'Office Desk Organizer', 'customized-gifts', 'alqoud-catalogue', 'Office Desk Organizer', 'Office Desk Organizer', 'Catalogue page: 271', NULL, '0', 'assets/supplier/p271-21965.webp'),
('QF-P271-PEN-PENCIL-HOLDER', 'qf-p271-pen-pencil-holder', 'Pen / Pencil Holder', 'customized-gifts', 'alqoud-catalogue', 'Pen / Pencil Holder', 'Pen / Pencil Holder', 'Catalogue page: 271', NULL, '0', 'assets/supplier/p271-21971.webp'),
('QF-P271-MENU-COVER-WITH-SCREW', 'qf-p271-menu-cover-with-screw', 'Menu Cover with Screw', 'customized-gifts', 'alqoud-catalogue', 'Menu Cover with Screw', 'Menu Cover with Screw', 'Catalogue page: 271', NULL, '0', 'assets/supplier/p271-2196201.webp'),
('QF-P271-RESTAURANT-BILL-FOLDER', 'qf-p271-restaurant-bill-folder', 'Restaurant Bill Folder', 'customized-gifts', 'alqoud-catalogue', 'Restaurant Bill Folder', 'Restaurant Bill Folder', 'Catalogue page: 271', NULL, '0', 'assets/supplier/p271-2197401.webp'),
('QF-P271-LEATHER-TEA-COASTER', 'qf-p271-leather-tea-coaster', 'Leather Tea Coaster', 'customized-gifts', 'alqoud-catalogue', 'Leather Tea Coaster', 'Leather Tea Coaster', 'Catalogue page: 271', NULL, '0', 'assets/supplier/p271-2196801.webp'),
('QF-P272-CUSTOMIZED-STICKY-NOTES', 'qf-p272-customized-sticky-notes', 'Customized Sticky Notes', 'customized-gifts', 'alqoud-catalogue', 'Customized Sticky Notes', 'Customized Sticky Notes', 'Catalogue page: 272', NULL, '0', 'assets/supplier/p272-220540.webp'),
('QF-P272-CUSTOMIZED-NOTEBOOKS', 'qf-p272-customized-notebooks', 'Customized Notebooks', 'customized-gifts', 'alqoud-catalogue', 'Customized Notebooks', 'Customized Notebooks', 'Catalogue page: 272', NULL, '0', 'assets/supplier/p272-220930.webp'),
('QF-P273-B4-BROCHURE', 'qf-p273-b4-brochure', 'B4 - Brochure', 'printed-stationery', 'alqoud-catalogue', 'B4 - Brochure', 'B4 - Brochure', 'Catalogue page: 273', NULL, '0', 'assets/supplier/p273-50987.webp'),
('QF-P273-A4-BROCHURE', 'qf-p273-a4-brochure', 'A4 - Brochure', 'printed-stationery', 'alqoud-catalogue', 'A4 - Brochure', 'A4 - Brochure', 'Catalogue page: 273', NULL, '0', 'assets/supplier/p273-50988.webp'),
('QF-P273-DL-2UPS-BROCHURE', 'qf-p273-dl-2ups-brochure', 'DL ( 2UPs ) - Brochure', 'printed-stationery', 'alqoud-catalogue', 'DL ( 2UPs ) - Brochure', 'DL ( 2UPs ) - Brochure', 'Catalogue page: 273', NULL, '0', 'assets/supplier/p273-50989.webp'),
('QF-P273-DL-4UPS-BROCHURE', 'qf-p273-dl-4ups-brochure', 'DL ( 4UPs ) - Brochure', 'printed-stationery', 'alqoud-catalogue', 'DL ( 4UPs ) - Brochure', 'DL ( 4UPs ) - Brochure', 'Catalogue page: 273', NULL, '0', 'assets/supplier/p273-50990.webp'),
('QF-P274-TABLE-MAT', 'qf-p274-table-mat', 'Table Mat', 'printed-stationery', 'alqoud-catalogue', 'Table Mat', 'Table Mat', 'Catalogue page: 274', NULL, '0', 'assets/supplier/p274-50991.webp'),
('QF-P274-A4-SIZE-FLYER-BROCHURE', 'qf-p274-a4-size-flyer-brochure', 'A4 Size - Flyer & Brochure', 'printed-stationery', 'alqoud-catalogue', 'A4 Size - Flyer & Brochure', 'A4 Size - Flyer & Brochure', 'Catalogue page: 274', NULL, '0', 'assets/supplier/p274-50992.webp'),
('QF-P274-A5-SIZE-FLYER', 'qf-p274-a5-size-flyer', 'A5 Size - Flyer', 'printed-stationery', 'alqoud-catalogue', 'A5 Size - Flyer', 'A5 Size - Flyer', 'Catalogue page: 274', NULL, '0', 'assets/supplier/p274-50993.webp'),
('QF-P274-A3-SIZE-FLYER-BROCHURE', 'qf-p274-a3-size-flyer-brochure', 'A3 Size - Flyer & Brochure', 'printed-stationery', 'alqoud-catalogue', 'A3 Size - Flyer & Brochure', 'A3 Size - Flyer & Brochure', 'Catalogue page: 274', NULL, '0', 'assets/supplier/p274-50994.webp'),
('QF-P275-B2-POSTERS', 'qf-p275-b2-posters', 'B2 - Posters', 'printed-stationery', 'alqoud-catalogue', 'B2 - Posters', 'B2 - Posters', 'Catalogue page: 275', NULL, '0', 'assets/supplier/p275-50995.webp'),
('QF-P275-B3-POSTER', 'qf-p275-b3-poster', 'B3 - Poster', 'printed-stationery', 'alqoud-catalogue', 'B3 - Poster', 'B3 - Poster', 'Catalogue page: 275', NULL, '0', 'assets/supplier/p275-50996.webp'),
('QF-P275-A2-POSTERS', 'qf-p275-a2-posters', 'A2 - Posters', 'printed-stationery', 'alqoud-catalogue', 'A2 - Posters', 'A2 - Posters', 'Catalogue page: 275', NULL, '0', 'assets/supplier/p275-50997.webp'),
('QF-P275-A3-POSTER', 'qf-p275-a3-poster', 'A3 - Poster', 'printed-stationery', 'alqoud-catalogue', 'A3 - Poster', 'A3 - Poster', 'Catalogue page: 275', NULL, '0', 'assets/supplier/p275-50998.webp'),
('QF-SB-104/1', 'qf-sb-104-1', 'Business card · Spot UV Matte Laminated 350 gsm · SB-104/1', 'printed-stationery', 'alqoud-catalogue', 'Business card · Spot UV Matte Laminated 350 gsm · SB-104/1', 'Business card · Spot UV Matte Laminated 350 gsm · SB-104/1', 'Supplier model: SB-104/1
Catalogue page: 276', NULL, '0', 'assets/supplier/p276-50999.webp'),
('QF-SB-203/1', 'qf-sb-203-1', 'Business card · Rounded Corner Spot UV Matte Laminated 350 gsm · SB-203/1', 'printed-stationery', 'alqoud-catalogue', 'Business card · Rounded Corner Spot UV Matte Laminated 350 gsm · SB-203/1', 'Business card · Rounded Corner Spot UV Matte Laminated 350 gsm · SB-203/1', 'Supplier model: SB-203/1
Catalogue page: 276', NULL, '0', 'assets/supplier/p276-51000.webp'),
('QF-PB-202-P276', 'qf-pb-202-p276', 'Business card · Linen Paper 350 gsm · PB-202', 'printed-stationery', 'alqoud-catalogue', 'Business card · Linen Paper 350 gsm · PB-202', 'Business card · Linen Paper 350 gsm · PB-202', 'Supplier model: PB-202
Catalogue page: 276', NULL, '0', 'assets/supplier/p276-51001.webp'),
('QF-PB-201', 'qf-pb-201', 'Business card · Gold Foil Linen Paper 350 gsm · PB-201', 'printed-stationery', 'alqoud-catalogue', 'Business card · Gold Foil Linen Paper 350 gsm · PB-201', 'Business card · Gold Foil Linen Paper 350 gsm · PB-201', 'Supplier model: PB-201
Catalogue page: 276', NULL, '0', 'assets/supplier/p276-51002.webp'),
('QF-PB-205', 'qf-pb-205', 'Business card · Rounded Corner PET Matte Laminated 760 mic · PB-205', 'printed-stationery', 'alqoud-catalogue', 'Business card · Rounded Corner PET Matte Laminated 760 mic · PB-205', 'Business card · Rounded Corner PET Matte Laminated 760 mic · PB-205', 'Supplier model: PB-205
Catalogue page: 276', NULL, '0', 'assets/supplier/p276-51003.webp'),
('QF-PB-204', 'qf-pb-204', 'Business card · Rounded Corner PET Glossy Laminated 760 mic · PB-204', 'printed-stationery', 'alqoud-catalogue', 'Business card · Rounded Corner PET Glossy Laminated 760 mic · PB-204', 'Business card · Rounded Corner PET Glossy Laminated 760 mic · PB-204', 'Supplier model: PB-204
Catalogue page: 277', NULL, '0', 'assets/supplier/p277-51004.webp'),
('QF-PB-206', 'qf-pb-206', 'Business card · Glossy Laminated 760 mic · PB-206', 'printed-stationery', 'alqoud-catalogue', 'Business card · Glossy Laminated 760 mic · PB-206', 'Business card · Glossy Laminated 760 mic · PB-206', 'Supplier model: PB-206
Catalogue page: 277', NULL, '0', 'assets/supplier/p277-51005.webp'),
('QF-SB-102', 'qf-sb-102', 'Business card · Velvet Laminated 350 gsm · SB-102', 'printed-stationery', 'alqoud-catalogue', 'Business card · Velvet Laminated 350 gsm · SB-102', 'Business card · Velvet Laminated 350 gsm · SB-102', 'Supplier model: SB-102
Catalogue page: 277', NULL, '0', 'assets/supplier/p277-51006.webp'),
('QF-PB-207', 'qf-pb-207', 'Business card · Rounded Corner Spot UV Velvet Laminated 760 mic · PB-207', 'printed-stationery', 'alqoud-catalogue', 'Business card · Rounded Corner Spot UV Velvet Laminated 760 mic · PB-207', 'Business card · Rounded Corner Spot UV Velvet Laminated 760 mic · PB-207', 'Supplier model: PB-207
Catalogue page: 277', NULL, '0', 'assets/supplier/p277-51007.webp'),
('QF-PB-208', 'qf-pb-208', 'Business card · Velvet Laminated 760 mic · PB-208', 'printed-stationery', 'alqoud-catalogue', 'Business card · Velvet Laminated 760 mic · PB-208', 'Business card · Velvet Laminated 760 mic · PB-208', 'Supplier model: PB-208
Catalogue page: 277', NULL, '0', 'assets/supplier/p277-51008.webp'),
('QF-SB-101', 'qf-sb-101', 'Business card · Glossy 350 gsm ( No Cover ) · SB-101', 'printed-stationery', 'alqoud-catalogue', 'Business card · Glossy 350 gsm ( No Cover ) · SB-101', 'Business card · Glossy 350 gsm ( No Cover ) · SB-101', 'Supplier model: SB-101
Catalogue page: 278', NULL, '0', 'assets/supplier/p278-51009.webp'),
('QF-SB-103', 'qf-sb-103', 'Business card · Glossy Laminated 350 gsm · SB-103', 'printed-stationery', 'alqoud-catalogue', 'Business card · Glossy Laminated 350 gsm · SB-103', 'Business card · Glossy Laminated 350 gsm · SB-103', 'Supplier model: SB-103
Catalogue page: 278', NULL, '0', 'assets/supplier/p278-51010.webp'),
('QF-PB-202-P278', 'qf-pb-202-p278', 'Business card · Rounded Corner Glossy Laminated 350 gsm · PB-202', 'printed-stationery', 'alqoud-catalogue', 'Business card · Rounded Corner Glossy Laminated 350 gsm · PB-202', 'Business card · Rounded Corner Glossy Laminated 350 gsm · PB-202', 'Supplier model: PB-202
Catalogue page: 278', NULL, '0', 'assets/supplier/p278-51011.webp'),
('QF-SB-104', 'qf-sb-104', 'Business card · Matte Laminated 350 gsm · SB-104', 'printed-stationery', 'alqoud-catalogue', 'Business card · Matte Laminated 350 gsm · SB-104', 'Business card · Matte Laminated 350 gsm · SB-104', 'Supplier model: SB-104
Catalogue page: 278', NULL, '0', 'assets/supplier/p278-51012.webp'),
('QF-PB-203', 'qf-pb-203', 'Business card · Rounded Corner Matte Laminated 350 gsm · PB-203', 'printed-stationery', 'alqoud-catalogue', 'Business card · Rounded Corner Matte Laminated 350 gsm · PB-203', 'Business card · Rounded Corner Matte Laminated 350 gsm · PB-203', 'Supplier model: PB-203
Catalogue page: 278', NULL, '0', 'assets/supplier/p278-51013.webp'),
('ALG-041', 'bamboo-cutlery-travel-set', 'Bamboo Cutlery Travel Set', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A bamboo knife, fork, spoon and straw in a washable pouch.', 'The Bamboo Cutlery Travel Set is a plastic-free lunch gift for staff and visitors. The pouch clips to a bag and takes a one-colour print.', 'Material: Bamboo, cotton pouch
Pieces: 4
Length: 19 cm
Print area: 5 x 5 cm on pouch', '4.000', '0', 'assets/illustrations/gift-d2b48c.svg'),
('ALG-042', 'recycled-pet-backpack', 'Recycled PET Backpack', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A 20 litre backpack made from recycled bottles with a padded laptop sleeve.', 'The Recycled PET Backpack suits graduate welcome kits and conference delegates. The front panel carries a large logo.', 'Material: Recycled PET fabric
Capacity: 20 litres
Laptop sleeve: up to 15 inch
Print area: 20 x 15 cm', '11.500', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-043', 'wheat-straw-lunch-box', 'Wheat Straw Lunch Box', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A leak-resistant lunch box moulded from wheat straw fibre.', 'The Wheat Straw Lunch Box replaces single-use containers in staff canteens and wellness campaigns. The lid has a flat area for a logo.', 'Material: Wheat straw, PP
Capacity: 900 ml
Size: 18 x 13 x 7 cm
Dishwasher safe: top rack', '3.500', '0', 'assets/illustrations/gift-d8c3a0.svg'),
('ALG-044', 'seed-paper-notebook', 'Seed Paper Notebook', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A pocket notebook with a cover that grows wildflowers when planted.', 'The Seed Paper Notebook works well for sustainability days and green campaigns. The cover is printed with plant-safe ink.', 'Cover: Seed paper
Size: A6
Pages: 60 recycled lined
Binding: Stitched', '1.800', '0', 'assets/illustrations/book-c07ab5.svg'),
('ALG-045', 'recycled-paper-pen-set', 'Recycled Paper Pen Set', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'Three pens with barrels rolled from recycled paper.', 'The Recycled Paper Pen Set is a low-cost giveaway for events with an environmental message. The barrel takes a one-colour print.', 'Material: Recycled paper barrel
Pieces: 3
Ink: Blue
Refillable: Yes', '1.200', '0', 'assets/illustrations/pen-d2b48c.svg'),
('ALG-046', 'solar-power-bank', 'Solar Power Bank', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A 5,000 mAh power bank with a small solar panel for emergency top-ups.', 'The Solar Power Bank is a practical sustainability gift for field staff and travellers. The solar panel tops up slowly in direct sun.', 'Capacity: 5,000 mAh
Output: 5V 1A
Input: USB-C and solar
Material: Recycled ABS', '10.500', '0', 'assets/illustrations/device-2e8b57.svg'),
('ALG-047', 'organic-cotton-pouch', 'Organic Cotton Pouch', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A zip pouch in organic cotton for cables, make-up or stationery.', 'The Organic Cotton Pouch suits welcome kits and wellness bags. A flat front panel takes embroidery or print.', 'Material: Organic cotton canvas
Size: 22 x 14 cm
Closure: Zip
Print area: 10 x 8 cm', '2.800', '1', 'assets/illustrations/bag-d2b48c.svg'),
('ALG-048', 'cork-mouse-mat', 'Cork Mouse Mat', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A thin cork mouse mat with a non-slip rubber back.', 'The Cork Mouse Mat is a desk gift that debosses neatly with a small logo. The surface is smooth enough for any optical mouse.', 'Material: Cork, natural rubber
Size: 22 x 18 cm
Thickness: 3 mm
Logo: Deboss or print', '2.500', '0', 'assets/illustrations/device-d2b48c.svg'),
('ALG-049', 'rice-husk-coffee-cup', 'Rice Husk Coffee Cup', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A reusable coffee cup made partly from rice husk with a silicone lid.', 'The Rice Husk Coffee Cup gives teams a cup for the office kitchen and takeaway runs. The sleeve takes a full-colour logo.', 'Material: Rice husk composite, silicone
Capacity: 350 ml
Height: 12 cm
Dishwasher safe: Yes', '3.800', '0', 'assets/illustrations/mug-e0d2b0.svg'),
('ALG-050', 'recycled-aluminium-bottle', 'Recycled Aluminium Bottle', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A light recycled aluminium bottle with a screw cap.', 'The Recycled Aluminium Bottle is a sustainable alternative to plastic bottles at events. The body suits engraving or print.', 'Material: Recycled aluminium
Capacity: 500 ml
Height: 21 cm
Cap: Stainless steel', '5.200', '0', 'assets/illustrations/bottle-b5bcc4.svg'),
('ALG-051', 'bamboo-phone-stand', 'Bamboo Phone Stand', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A foldable bamboo stand for phones and small tablets.', 'The Bamboo Phone Stand is a desk gift for calls and video meetings. The front edge can be engraved with a short line.', 'Material: Bamboo
Fits: Phones and tablets up to 10 inch
Size: 10 x 8 cm folded
Engraving area: 5 x 1.5 cm', '2.200', '0', 'assets/illustrations/device-d2b48c.svg'),
('ALG-052', 'jute-shopping-bag', 'Jute Shopping Bag', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A sturdy jute bag with cotton handles and a cotton lining.', 'The Jute Shopping Bag suits retail handouts and exhibition stands. The wide front panel takes a one or two colour logo.', 'Material: Jute, cotton lining
Capacity: 20 litres
Size: 40 x 35 x 12 cm
Print area: 20 x 20 cm', '4.200', '0', 'assets/illustrations/bag-d2b48c.svg'),
('ALG-053', 'plantable-pencil-set', 'Plantable Pencil Set', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'Five pencils with a seed capsule at the end instead of an eraser.', 'The Plantable Pencil Set is a green giveaway for schools and community events. Each capsule grows a herb or flower.', 'Material: Cedar wood, seed capsule
Pieces: 5
Length: 17 cm
Seeds: Mixed herbs', '1.500', '0', 'assets/illustrations/pen-3f8f6b.svg'),
('ALG-054', 'eco-desk-calendar', 'Eco Desk Calendar', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A desk calendar printed on recycled card with a bamboo stand.', 'The Eco Desk Calendar keeps the brand on the desk all year. The stand is reusable when the pages are replaced.', 'Material: Recycled card, bamboo stand
Size: 21 x 15 cm
Pages: 12 months
Language: English and Arabic', '3.200', '1', 'assets/illustrations/book-3f8f6b.svg'),
('ALG-055', 'reusable-produce-bag-set', 'Reusable Produce Bag Set', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'Four mesh bags for fruit and vegetables in a small carry pouch.', 'The Reusable Produce Bag Set is a practical gift for community and sustainability campaigns. The pouch carries a printed logo.', 'Material: Recycled polyester mesh
Pieces: 4 plus pouch
Size: 30 x 35 cm
Washable: Yes', '2.600', '0', 'assets/illustrations/bag-d2b48c.svg'),
('ALG-056', 'biodegradable-phone-case', 'Biodegradable Phone Case', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A plant-based phone case that breaks down in industrial composting.', 'The Biodegradable Phone Case is a branded accessory for eco-minded teams. The back panel takes a full-colour print.', 'Material: Plant-based composite
Fits: Common iPhone and Android models
Finish: Matte
Print area: 6 x 10 cm', '5.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-057', 'linen-table-runner', 'Linen Table Runner', 'eco-friendly-and-sustainable-gifts', 'pebble-and-pine', 'A natural linen table runner with a stitched edge.', 'The Linen Table Runner adds a quiet brand touch to hospitality and meeting tables. A small label or print sits at one end.', 'Material: Linen blend
Size: 140 x 35 cm
Care: Machine wash cool
Print area: 10 x 6 cm', '9.000', '0', 'assets/illustrations/banner-d2b48c.svg'),
('ALG-058', 'wireless-earbuds', 'Wireless Earbuds', 'technology', 'vantage-mark', 'Compact Bluetooth earbuds with a pocket-sized charging case.', 'The Wireless Earbuds is a premium tech gift for staff and key clients. The case lid takes a laser engraved logo.', 'Bluetooth: 5.3
Playtime: 5 hours, 20 with case
Charging: USB-C
Water resistance: IPX4', '14.000', '0', 'assets/illustrations/phones-2b2b2e.svg'),
('ALG-059', '20-000-mah-power-bank', '20,000 mAh Power Bank', 'technology', 'vantage-mark', 'A large capacity power bank with two USB ports and a USB-C port.', 'The 20,000 mAh Power Bank keeps phones and tablets charged on long trips. The flat top takes a full-colour logo.', 'Capacity: 20,000 mAh
Ports: 2 x USB-A, 1 x USB-C
Fast charging: 18W
Size: 15 x 7 x 2.5 cm', '16.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-060', 'mechanical-desk-clock', 'Mechanical Desk Clock', 'technology', 'vantage-mark', 'A quiet alarm clock with a large dial and a glow function.', 'The Mechanical Desk Clock suits desk and bedside gifts. The dial can show a small logo.', 'Display: Analogue
Power: 1 x AA battery
Size: 10 cm diameter
Alarm: Soft beep', '6.000', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-061', 'smart-wireless-mouse', 'Smart Wireless Mouse', 'technology', 'vantage-mark', 'A slim rechargeable wireless mouse with a silent click.', 'The Smart Wireless Mouse is a welcome gift for remote and office teams. The top shell takes a printed logo.', 'Connection: 2.4 GHz USB receiver
Battery: Rechargeable, up to 40 days
DPI: 800 to 1600
Weight: 70 g', '7.500', '1', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-062', 'usb-c-fast-charger', 'USB-C Fast Charger', 'technology', 'vantage-mark', 'A 30W USB-C wall charger with a folding plug.', 'The USB-C Fast Charger is a handy extra for travel kits and tech bundles. The face takes a one-colour logo.', 'Output: 30W USB-C
Plug: Type G (UK) with folding pins
Safety: Over-heat and over-current protection
Size: 5.5 x 3 x 3 cm', '6.500', '0', 'assets/illustrations/device-cfccc4.svg'),
('ALG-063', 'bluetooth-keyboard', 'Bluetooth Keyboard', 'technology', 'vantage-mark', 'A slim keyboard that pairs with up to three devices.', 'The Bluetooth Keyboard is a good gift for hybrid teams who work on tablets and laptops. The corner can carry a small logo.', 'Connection: Bluetooth 5.0 for 3 devices
Layout: English and Arabic
Battery: Rechargeable
Size: 28 x 12 cm', '13.000', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-064', 'webcam-privacy-cover-set', 'Webcam Privacy Cover Set', 'technology', 'vantage-mark', 'Three slim sliding covers for laptop and tablet cameras.', 'The Webcam Privacy Cover Set is a low-cost giveaway for cybersecurity days and conferences. Each cover has a printed logo area.', 'Material: ABS plastic
Pieces: 3
Thickness: 0.7 mm
Adhesive: Reusable', '0.800', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-065', 'tablet-stand-with-charging-dock', 'Tablet Stand with Charging Dock', 'technology', 'vantage-mark', 'An aluminium stand that holds a tablet and charges a phone.', 'The Tablet Stand with Charging Dock suits reception desks and executive gifts. The base takes an engraved logo.', 'Material: Aluminium
Fits: Tablets 7 to 12 inch
Charging: Phone slot with USB-C
Angle: Adjustable', '12.000', '0', 'assets/illustrations/device-b5bcc4.svg'),
('ALG-066', 'portable-led-desk-lamp', 'Portable LED Desk Lamp', 'technology', 'vantage-mark', 'A folding LED lamp with three brightness levels and a USB-C port.', 'The Portable LED Desk Lamp makes a useful desk gift for students and staff. The base can carry a print or engraving.', 'Light: LED, 3 levels
Power: USB-C rechargeable
Runtime: Up to 8 hours
Height: 32 cm', '9.500', '0', 'assets/illustrations/lamp-cfccc4.svg'),
('ALG-067', 'smart-fitness-band', 'Smart Fitness Band', 'technology', 'vantage-mark', 'A basic fitness band that counts steps, heart rate and sleep.', 'The Smart Fitness Band is a wellness campaign gift. The strap and start screen can show a logo.', 'Display: 1.1 inch colour
Battery: Up to 10 days
Water resistance: IP67
Compatible: iOS and Android', '15.000', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-068', 'wireless-presenter-pointer', 'Wireless Presenter Pointer', 'technology', 'vantage-mark', 'A presentation remote with a red laser pointer and a USB receiver.', 'The Wireless Presenter Pointer is a good gift for trainers and event teams. The barrel takes a one-colour print.', 'Range: Up to 15 m
Laser: Class 2 red
Battery: 2 x AAA
Compatible: PowerPoint, Keynote, Google Slides', '6.800', '1', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-069', 'bluetooth-tracker-tag', 'Bluetooth Tracker Tag', 'technology', 'vantage-mark', 'A key and bag tracker that works with a phone app.', 'The Bluetooth Tracker Tag is a small premium gift for travellers. The face takes a printed or engraved logo.', 'Range: Up to 50 m
Battery: Replaceable coin cell
Size: 3.5 cm diameter
Alert: Loud ring', '5.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-070', 'cable-organiser-set', 'Cable Organiser Set', 'technology', 'vantage-mark', 'A set of cable ties, clips and a small zip case.', 'The Cable Organiser Set tidies desks and travel bags. The case takes an embroidered or printed logo.', 'Pieces: 10 plus case
Material: Silicone and polyester
Case size: 16 x 10 cm
Colours: Mixed accessories', '3.200', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-071', 'usb-hub-four-port', 'USB Hub Four Port', 'technology', 'vantage-mark', 'A slim aluminium hub with four USB 3.0 ports.', 'The USB Hub Four Port adds ports for laptops in meeting rooms and desks. The top can be laser engraved.', 'Ports: 4 x USB 3.0
Cable: 15 cm
Material: Aluminium
Speed: Up to 5 Gbps', '7.000', '0', 'assets/illustrations/device-b5bcc4.svg'),
('ALG-072', 'wireless-neckband-headphones', 'Wireless Neckband Headphones', 'technology', 'vantage-mark', 'Sport neckband headphones with magnetic earbuds.', 'The Wireless Neckband Headphones suit active teams and commuter gifts. The band takes a printed logo.', 'Bluetooth: 5.2
Playtime: 10 hours
Charging: USB-C
Water resistance: IPX5', '9.500', '0', 'assets/illustrations/phones-2b2b2e.svg'),
('ALG-073', 'smart-speaker-alarm-clock', 'Smart Speaker Alarm Clock', 'technology', 'vantage-mark', 'A Bluetooth speaker with a clock and wireless charging pad on top.', 'The Smart Speaker Alarm Clock is a bedside or desk gift for executives. The front can display a logo.', 'Speaker: 5W
Charging: 10W wireless pad
Display: LED clock
Input: USB-C', '17.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-074', 'insulated-coffee-tumbler', 'Insulated Coffee Tumbler', 'drinkware-and-tableware', 'alder-and-co', 'A leak-proof tumbler that keeps coffee hot for hours.', 'The Insulated Coffee Tumbler suits commuters and field teams. The matte body takes an engraved logo.', 'Material: 18/8 stainless steel
Capacity: 450 ml
Keeps hot: 6 hours
Fits: Most car cup holders', '5.800', '0', 'assets/illustrations/mug-2b2b2e.svg'),
('ALG-075', 'glass-water-bottle-with-sleeve', 'Glass Water Bottle with Sleeve', 'drinkware-and-tableware', 'alder-and-co', 'A borosilicate glass bottle in a protective silicone sleeve.', 'The Glass Water Bottle with Sleeve is a clean and simple desk bottle. The sleeve takes a printed logo.', 'Material: Borosilicate glass, silicone
Capacity: 600 ml
Height: 23 cm
Cap: Bamboo', '5.200', '1', 'assets/illustrations/bottle-bfe0ea.svg'),
('ALG-076', 'enamel-camping-mug', 'Enamel Camping Mug', 'drinkware-and-tableware', 'alder-and-co', 'A speckled enamel mug with a stainless steel rim.', 'The Enamel Camping Mug works for outdoor events and office kitchens. The side takes a printed logo.', 'Material: Enamel on steel
Capacity: 350 ml
Weight: 120 g
Hand wash recommended', '3.200', '0', 'assets/illustrations/mug-cfccc4.svg'),
('ALG-077', 'stainless-steel-lunch-box', 'Stainless Steel Lunch Box', 'drinkware-and-tableware', 'alder-and-co', 'A two-tier steel lunch box with a carry strap.', 'The Stainless Steel Lunch Box suits staff lunch and wellness campaigns. The lid can be laser engraved.', 'Material: Stainless steel
Capacity: 1,100 ml, two tiers
Size: 17 x 12 cm
Includes: Carry strap', '8.500', '0', 'assets/illustrations/gift-b5bcc4.svg'),
('ALG-078', 'espresso-cup-set', 'Espresso Cup Set', 'drinkware-and-tableware', 'alder-and-co', 'Two ceramic espresso cups with matching saucers.', 'The Espresso Cup Set makes a hospitality gift for meeting rooms and clients. The saucer takes a transfer logo.', 'Material: Porcelain
Pieces: 2 cups, 2 saucers
Cup: 80 ml
Dishwasher safe: Yes', '7.000', '0', 'assets/illustrations/mug-cfccc4.svg'),
('ALG-079', 'tea-infuser-mug', 'Tea Infuser Mug', 'drinkware-and-tableware', 'alder-and-co', 'A ceramic mug with a stainless infuser and a lid.', 'The Tea Infuser Mug is a gift for tea drinkers in the office. The side takes a full-colour print.', 'Material: Ceramic, stainless infuser
Capacity: 350 ml
Lid: Bamboo
Dishwasher safe: Yes', '4.800', '0', 'assets/illustrations/mug-cfccc4.svg'),
('ALG-080', 'foldable-silicone-cup', 'Foldable Silicone Cup', 'drinkware-and-tableware', 'alder-and-co', 'A collapsible cup that packs flat in a bag.', 'The Foldable Silicone Cup suits travellers and event teams. The side takes a printed logo.', 'Material: Food-grade silicone
Capacity: 350 ml
Height: 4 cm folded
Heat safe: Up to 200 C', '2.400', '0', 'assets/illustrations/mug-2b2b2e.svg'),
('ALG-081', 'wine-glass-gift-pair', 'Wine Glass Gift Pair', 'drinkware-and-tableware', 'alder-and-co', 'Two stemless glasses in a printed gift box.', 'The Wine Glass Gift Pair is a table gift for company dinners. The glasses can be sand-blasted with a logo.', 'Material: Glass
Pieces: 2
Capacity: 420 ml each
Box: Printed card', '8.800', '0', 'assets/illustrations/gift-bfe0ea.svg'),
('ALG-082', 'dinnerware-set-for-two', 'Dinnerware Set for Two', 'drinkware-and-tableware', 'alder-and-co', 'A ceramic set of two plates and two bowls.', 'The Dinnerware Set for Two suits housewarming and anniversary gifts. The box takes a branded sleeve.', 'Material: Ceramic
Pieces: 2 plates, 2 bowls
Plate: 24 cm
Dishwasher and microwave safe', '14.500', '1', 'assets/illustrations/gift-cfccc4.svg'),
('ALG-083', 'cold-brew-bottle', 'Cold Brew Bottle', 'drinkware-and-tableware', 'alder-and-co', 'A glass bottle with a stainless filter for cold brew and iced tea.', 'The Cold Brew Bottle is a summer gift for coffee lovers. The sleeve takes a printed logo.', 'Material: Glass, stainless filter
Capacity: 700 ml
Height: 26 cm
Cap: Airtight', '7.800', '0', 'assets/illustrations/bottle-bfe0ea.svg'),
('ALG-084', 'shaker-bottle', 'Shaker Bottle', 'drinkware-and-tableware', 'alder-and-co', 'A gym shaker with a mixing ball and a flip cap.', 'The Shaker Bottle is useful for wellness and fitness giveaways. The side takes a full-colour print.', 'Material: BPA-free plastic
Capacity: 600 ml
Includes: Mixing ball
Dishwasher safe: Top rack', '2.800', '0', 'assets/illustrations/bottle-2b2b2e.svg'),
('ALG-085', 'thermos-flask-with-cups', 'Thermos Flask with Cups', 'drinkware-and-tableware', 'alder-and-co', 'A vacuum flask with two small cups for sharing.', 'The Thermos Flask with Cups suits meetings, site visits and family gifts. The body can be engraved.', 'Material: Stainless steel
Capacity: 1,000 ml
Keeps hot: 12 hours
Includes: 2 cups', '12.500', '0', 'assets/illustrations/bottle-b5bcc4.svg'),
('ALG-086', 'serving-tray-set', 'Serving Tray Set', 'drinkware-and-tableware', 'alder-and-co', 'A bamboo serving tray with four coasters.', 'The Serving Tray Set suits office hospitality and home gifts. The tray handle takes an engraved logo.', 'Material: Bamboo
Tray: 35 x 22 cm
Coasters: 4
Finish: Natural oil', '9.200', '0', 'assets/illustrations/gift-d2b48c.svg');
INSERT INTO incoming_products VALUES
('ALG-087', 'kids-water-bottle', 'Kids Water Bottle', 'drinkware-and-tableware', 'alder-and-co', 'A small steel bottle with a straw lid and a silicone grip.', 'The Kids Water Bottle is a family day and school event gift. The base grip comes in several colours.', 'Material: Stainless steel, silicone
Capacity: 350 ml
Lid: Straw
Keeps cold: 12 hours', '4.500', '0', 'assets/illustrations/bottle-2c6bd1.svg'),
('ALG-088', 'arabic-coffee-cup-set', 'Arabic Coffee Cup Set', 'drinkware-and-tableware', 'alder-and-co', 'A set of six small cups for Arabic coffee with a gold rim.', 'The Arabic Coffee Cup Set is a hospitality gift for Ramadan and Eid. The box takes a branded sleeve.', 'Material: Porcelain
Pieces: 6 cups
Cup: 60 ml
Finish: Gold rim', '11.000', '0', 'assets/illustrations/mug-cfccc4.svg'),
('ALG-089', 'stainless-steel-straw-set', 'Stainless Steel Straw Set', 'drinkware-and-tableware', 'alder-and-co', 'Four steel straws with a cleaning brush and a pouch.', 'The Stainless Steel Straw Set replaces plastic straws in offices and events. The pouch takes a printed logo.', 'Material: Stainless steel
Pieces: 4 straws, 1 brush
Length: 21 cm
Pouch: Cotton', '2.800', '1', 'assets/illustrations/gift-b5bcc4.svg'),
('ALG-090', 'a5-notebook-with-pen-loop', 'A5 Notebook with Pen Loop', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A lined A5 notebook with an elastic band and a pen loop.', 'The A5 Notebook with Pen Loop is an everyday meeting notebook. The cover takes a debossed or printed logo.', 'Cover: PU leather
Size: A5
Pages: 96 lined
Closure: Elastic band', '3.800', '0', 'assets/illustrations/pen-2b2b2e.svg'),
('ALG-091', 'metal-roller-pen', 'Metal Roller Pen', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A smooth roller pen with a metal barrel and a gift sleeve.', 'The Metal Roller Pen is a good gift for managers and clients. The barrel is laser engraved.', 'Material: Brushed metal
Ink: Black, 0.7 mm
Length: 14 cm
Refillable: Yes', '3.200', '0', 'assets/illustrations/pen-b5bcc4.svg'),
('ALG-092', 'sticky-notes-and-flag-set', 'Sticky Notes and Flag Set', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A pocket set of sticky notes, page flags and a ruler.', 'The Sticky Notes and Flag Set is a desk giveaway for events and offices. The cover takes a full-colour print.', 'Contents: 4 sticky pads and flags
Size: 10 x 7 cm
Cover: Recycled card
Adhesive: Repositionable', '1.200', '0', 'assets/illustrations/banner-5aa6c8.svg'),
('ALG-093', 'desk-pen-holder', 'Desk Pen Holder', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A metal mesh pen holder with a felt base.', 'The Desk Pen Holder keeps desks tidy. A small plate on the front takes an engraved logo.', 'Material: Powder coated steel
Size: 10 x 8 cm
Base: Felt
Compartments: 1', '3.000', '0', 'assets/illustrations/pen-2b2b2e.svg'),
('ALG-094', 'wooden-pencil-set', 'Wooden Pencil Set', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A set of twelve HB pencils in a stand-up box.', 'The Wooden Pencil Set is a low-cost gift for training days and schools. The box takes a printed logo.', 'Pieces: 12 HB pencils
Material: Cedar wood
Length: 17.5 cm
Box: Recycled card', '1.600', '0', 'assets/illustrations/pen-d2b48c.svg'),
('ALG-095', 'executive-pen-gift-box', 'Executive Pen Gift Box', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A ballpoint and a roller pen in a hard gift box.', 'The Executive Pen Gift Box marks promotions and thank-you moments. Both pens can be engraved.', 'Pieces: Ballpoint and roller pen
Material: Metal
Ink: Blue and black
Box: Hard case with foam', '9.000', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-096', 'desk-organiser-tray', 'Desk Organiser Tray', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A leather-look tray with sections for pens, cards and a phone.', 'The Desk Organiser Tray gives a premium look to reception and manager desks. The front can be debossed.', 'Material: PU leather, wood base
Size: 28 x 18 cm
Sections: 4
Finish: Matte', '8.500', '1', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-097', 'mouse-pad-with-wrist-rest', 'Mouse Pad with Wrist Rest', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A large mouse pad with a gel wrist rest.', 'The Mouse Pad with Wrist Rest is a comfortable desk gift for office teams. The surface takes a full-colour print.', 'Material: Neoprene and gel
Size: 25 x 22 cm
Base: Non-slip rubber
Print: Full colour', '3.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-098', 'whiteboard-notebook', 'Whiteboard Notebook', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A reusable notebook with erasable pages and a marker.', 'The Whiteboard Notebook suits brainstorming and project teams. The cover takes a printed logo.', 'Pages: 10 erasable
Size: A5
Includes: Marker and eraser
Cover: Hard', '4.800', '0', 'assets/illustrations/book-2b2b2e.svg'),
('ALG-099', 'business-card-holder', 'Business Card Holder', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A slim metal card holder with a magnetic closure.', 'The Business Card Holder is a pocket gift for sales teams. The front is laser engraved.', 'Material: Aluminium
Capacity: About 20 cards
Size: 10 x 6 cm
Closure: Magnetic', '3.600', '0', 'assets/illustrations/wallet-b5bcc4.svg'),
('ALG-100', 'stylus-pen-duo', 'Stylus Pen Duo', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A ballpoint pen with a soft stylus tip at the other end.', 'The Stylus Pen Duo serves tablet and paper users. The clip takes a printed logo.', 'Material: Aluminium
Ink: Blue
Stylus: Rubber tip
Length: 14 cm', '1.400', '0', 'assets/illustrations/pen-2b2b2e.svg'),
('ALG-101', 'highlighter-set', 'Highlighter Set', 'office-essentials-and-writing-instruments', 'alder-and-co', 'Four pastel highlighters in a slim case.', 'The Highlighter Set is a handy study and office gift. The case takes a printed logo.', 'Pieces: 4
Colours: Yellow, pink, green, blue
Tip: Chisel
Case: Plastic', '1.800', '0', 'assets/illustrations/pen-6a5aa8.svg'),
('ALG-102', 'planner-diary-2027', 'Planner Diary 2027', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A weekly planner diary with a ribbon marker and a pocket.', 'The Planner Diary 2027 is a corporate classic that keeps the brand in view all year. The cover takes a deboss or foil.', 'Year: 2027
Size: A5
Layout: Week to view
Language: English and Arabic', '5.500', '0', 'assets/illustrations/book-2b2b2e.svg'),
('ALG-103', 'desk-name-plate', 'Desk Name Plate', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A brushed steel desk name plate with a wooden base.', 'The Desk Name Plate is a gift for new managers and awards. The plate is engraved with a name and title.', 'Material: Brushed steel, wood
Size: 20 x 5 cm
Engraving: Name and title
Base: Walnut', '6.500', '1', 'assets/illustrations/gift-b5bcc4.svg'),
('ALG-104', 'desktop-stapler-set', 'Desktop Stapler Set', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A stapler, staple remover and staples in a matching set.', 'The Desktop Stapler Set tidies the office desk. The base takes a printed logo.', 'Pieces: Stapler, remover, staples
Capacity: 20 sheets
Material: Metal and plastic
Colour: Matched', '3.400', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-105', 'folding-ruler-and-pen', 'Folding Ruler and Pen', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A pocket ruler that folds into a small stand with a pen.', 'The Folding Ruler and Pen is a giveaway for engineers and designers. The ruler takes a printed logo.', 'Length: 30 cm folded to 8 cm
Material: Aluminium
Pen: Ballpoint
Units: cm and inch', '2.200', '0', 'assets/illustrations/pen-b5bcc4.svg'),
('ALG-106', 'leather-document-folder', 'Leather Document Folder', 'office-essentials-and-writing-instruments', 'alder-and-co', 'An A4 zip folder with a notepad and card slots.', 'The Leather Document Folder suits meetings and conferences. The front is debossed with a logo.', 'Material: PU leather
Size: A4
Includes: Notepad, card slots, pen loop
Closure: Zip', '10.500', '0', 'assets/illustrations/book-2b2b2e.svg'),
('ALG-107', 'magnetic-whiteboard-planner', 'Magnetic Whiteboard Planner', 'office-essentials-and-writing-instruments', 'alder-and-co', 'A fridge or wall planner with a marker and an eraser.', 'The Magnetic Whiteboard Planner helps teams plan the week. The corner takes a printed logo.', 'Size: A3
Surface: Dry wipe
Includes: Marker, eraser, magnets
Mount: Adhesive', '6.000', '0', 'assets/illustrations/book-6a5aa8.svg'),
('ALG-108', 'premium-pique-polo', 'Premium Pique Polo', 'apparel-and-headwear', 'alder-and-co', 'A heavier pique polo with a clean collar and a two-button placket.', 'The Premium Pique Polo is a staff and management uniform. The chest takes embroidery.', 'Fabric: 220 gsm cotton pique
Fit: Regular
Collar: Self fabric
Decoration: Left chest embroidery', '9.500', '0', 'assets/illustrations/shirt-cfccc4.svg'),
('ALG-109', 'crew-neck-t-shirt', 'Crew Neck T-Shirt', 'apparel-and-headwear', 'alder-and-co', 'A soft cotton crew neck tee for events and teams.', 'The Crew Neck T-Shirt suits large giveaways and volunteer days. The front and back take a print.', 'Fabric: 180 gsm cotton
Fit: Regular
Neck: Ribbed crew
Decoration: Screen print', '3.500', '0', 'assets/illustrations/shirt-cfccc4.svg'),
('ALG-110', 'hooded-sweatshirt', 'Hooded Sweatshirt', 'apparel-and-headwear', 'alder-and-co', 'A brushed fleece hoodie with a kangaroo pocket.', 'The Hooded Sweatshirt is a team and winter gift. The chest takes embroidery or print.', 'Fabric: 280 gsm cotton blend
Fit: Regular
Pocket: Front kangaroo
Cuffs: Ribbed', '13.500', '1', 'assets/illustrations/shirt-2b2b2e.svg'),
('ALG-111', 'quarter-zip-pullover', 'Quarter Zip Pullover', 'apparel-and-headwear', 'alder-and-co', 'A lightweight pullover with a short zip collar.', 'The Quarter Zip Pullover suits office and field uniforms. The chest takes embroidery.', 'Fabric: Polyester fleece
Fit: Regular
Collar: Stand with quarter zip
Decoration: Left chest embroidery', '12.000', '0', 'assets/illustrations/shirt-1f2f5a.svg'),
('ALG-112', 'baseball-cap-with-mesh-back', 'Baseball Cap with Mesh Back', 'apparel-and-headwear', 'alder-and-co', 'A six-panel cap with a breathable mesh back.', 'The Baseball Cap with Mesh Back is useful outdoors and at sports days. The front takes embroidery.', 'Fabric: Cotton front, mesh back
Panels: 6
Closure: Adjustable snap
Decoration: Front embroidery', '2.800', '0', 'assets/illustrations/cap-cfccc4.svg'),
('ALG-113', 'bucket-hat', 'Bucket Hat', 'apparel-and-headwear', 'alder-and-co', 'A cotton bucket hat with a short brim.', 'The Bucket Hat is a summer event giveaway. The brim or crown takes a print.', 'Fabric: Cotton twill
Brim: 5 cm
Sizing: One size
Decoration: Embroidery or print', '3.200', '0', 'assets/illustrations/cap-d8c3a0.svg'),
('ALG-114', 'winter-beanie', 'Winter Beanie', 'apparel-and-headwear', 'alder-and-co', 'A knitted beanie with a folded cuff.', 'The Winter Beanie suits staff in cold sites and winter events. The cuff takes a woven label or embroidery.', 'Fabric: Acrylic knit
Fit: One size
Cuff: Folded
Decoration: Embroidery or woven label', '3.000', '0', 'assets/illustrations/cap-2b2b2e.svg'),
('ALG-115', 'softshell-jacket', 'Softshell Jacket', 'apparel-and-headwear', 'alder-and-co', 'A water-resistant softshell jacket with a fleece lining.', 'The Softshell Jacket is a premium jacket for managers and project teams. The chest and back take embroidery.', 'Fabric: 3 layer softshell
Water resistance: 3,000 mm
Pockets: 2 zipped
Decoration: Embroidery', '24.000', '0', 'assets/illustrations/shirt-2b2b2e.svg'),
('ALG-116', 'sleeveless-vest-jacket', 'Sleeveless Vest Jacket', 'apparel-and-headwear', 'alder-and-co', 'A padded vest that keeps the core warm without bulk.', 'The Sleeveless Vest Jacket suits site visits and winter events. The chest takes embroidery.', 'Fabric: Polyester shell, padded
Pockets: 2 zipped
Fit: Regular
Decoration: Embroidery', '14.500', '0', 'assets/illustrations/shirt-2b2b2e.svg'),
('ALG-117', 'long-sleeve-work-shirt', 'Long Sleeve Work Shirt', 'apparel-and-headwear', 'alder-and-co', 'A cotton blend shirt with a button collar for office uniforms.', 'The Long Sleeve Work Shirt gives staff a consistent look. A chest pocket takes embroidery.', 'Fabric: Cotton polyester blend
Fit: Regular
Pocket: 1 chest
Decoration: Embroidery', '10.000', '1', 'assets/illustrations/shirt-cfccc4.svg'),
('ALG-118', 'sports-dry-fit-shirt', 'Sports Dry-Fit Shirt', 'apparel-and-headwear', 'alder-and-co', 'A breathable shirt that wicks sweat away.', 'The Sports Dry-Fit Shirt suits fun runs, sports days and wellness campaigns. The front and back take a print.', 'Fabric: Polyester dry-fit
Fit: Athletic
Neck: Crew
Decoration: Heat transfer', '4.500', '0', 'assets/illustrations/shirt-2c6bd1.svg'),
('ALG-119', 'kids-t-shirt', 'Kids T-Shirt', 'apparel-and-headwear', 'alder-and-co', 'A soft cotton tee in small sizes for family days.', 'The Kids T-Shirt is a gift for staff family events. The front takes a print.', 'Fabric: 160 gsm cotton
Fit: Regular
Neck: Crew
Decoration: Screen print', '2.800', '0', 'assets/illustrations/shirt-cfccc4.svg'),
('ALG-120', 'event-staff-apron', 'Event Staff Apron', 'apparel-and-headwear', 'alder-and-co', 'A cotton twill apron with a front pocket and an adjustable neck strap.', 'The Event Staff Apron suits hospitality and event teams. The chest takes a print or patch.', 'Fabric: Cotton twill
Size: 70 x 80 cm
Pocket: 1 front
Decoration: Print or embroidery', '4.800', '0', 'assets/illustrations/shirt-2b2b2e.svg'),
('ALG-121', 'embroidered-scarf', 'Embroidered Scarf', 'apparel-and-headwear', 'alder-and-co', 'A soft scarf with an embroidered edge.', 'The Embroidered Scarf is a seasonal gift for staff and guests. A corner takes embroidery.', 'Fabric: Acrylic blend
Size: 180 x 30 cm
Care: Hand wash
Decoration: Embroidery', '6.500', '0', 'assets/illustrations/roll-8a9096.svg'),
('ALG-122', 'visor-cap', 'Visor Cap', 'apparel-and-headwear', 'alder-and-co', 'A light visor with an adjustable strap.', 'The Visor Cap suits outdoor sports days and sun protection. The front takes a print or embroidery.', 'Fabric: Cotton twill
Closure: Adjustable strap
Fit: One size
Decoration: Embroidery', '2.200', '0', 'assets/illustrations/cap-cfccc4.svg'),
('ALG-123', 'rain-poncho', 'Rain Poncho', 'apparel-and-headwear', 'alder-and-co', 'A light waterproof poncho with a hood.', 'The Rain Poncho is a handy giveaway for outdoor events. The back takes a one-colour print.', 'Material: Waterproof PE
Size: One size
Hood: Yes
Packed size: 15 x 10 cm', '1.200', '0', 'assets/illustrations/shirt-bfe0ea.svg'),
('ALG-124', 'hi-vis-polo-shirt', 'Hi-Vis Polo Shirt', 'apparel-and-headwear', 'alder-and-co', 'A bright polo for site visits and event crews.', 'The Hi-Vis Polo Shirt helps staff stand out in busy places. The chest takes a print.', 'Fabric: Polyester pique
Fit: Regular
Visibility: High
Decoration: Heat transfer', '6.500', '1', 'assets/illustrations/shirt-f2c230.svg'),
('ALG-125', 'pop-up-display-wall', 'Pop-Up Display Wall', 'exhibition-and-conference', 'vantage-mark', 'A foldable pop-up backdrop with a printed fabric front.', 'The Pop-Up Display Wall creates an instant photo wall at exhibitions and launches. The frame folds into a carry case.', 'Size: 240 x 230 cm
Frame: Aluminium
Graphic: Dye-sub fabric
Case: Wheeled', '135.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-126', 'roll-up-banner-85-x-200', 'Roll-Up Banner 85 x 200', 'exhibition-and-conference', 'vantage-mark', 'A standard roll-up banner with a printed graphic and a carry bag.', 'The Roll-Up Banner 85 x 200 is a quick exhibition stand and lobby display. The graphic can be replaced.', 'Size: 85 x 200 cm
Graphic: 440 gsm PVC
Base: Aluminium cassette
Bag: Included', '21.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-127', 'feather-flag', 'Feather Flag', 'exhibition-and-conference', 'vantage-mark', 'A tall feather flag with a ground spike and a printed flag.', 'The Feather Flag draws attention outdoors at events and roadshows. The flag is printed on both sides.', 'Height: 3.4 m
Flag: Polyester
Pole: Fibreglass
Base: Ground spike', '18.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-128', 'folding-exhibition-table', 'Folding Exhibition Table', 'exhibition-and-conference', 'vantage-mark', 'A light table with a printed cover that fits an event stand.', 'The Folding Exhibition Table suits registration and product demos. The cover is printed in full colour.', 'Size: 180 x 75 cm
Frame: Aluminium
Cover: Polyester, printed
Carry: Folds flat', '45.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-129', 'brochure-stand', 'Brochure Stand', 'exhibition-and-conference', 'vantage-mark', 'A freestanding display with several pockets for brochures.', 'The Brochure Stand keeps printed material in reach at stands and receptions. The header panel can carry a logo.', 'Pockets: 4
Format: A4
Frame: Aluminium
Height: 160 cm', '17.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-130', 'tote-bag-for-visitors', 'Tote Bag for Visitors', 'exhibition-and-conference', 'vantage-mark', 'A non-woven carry bag for exhibition visitors.', 'The Tote Bag for Visitors gives visitors something to carry brochures in. The bag is printed on both sides.', 'Material: Non-woven
Size: 38 x 42 x 10 cm
Handles: Long
Print: One or two colours', '0.650', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-131', 'retractable-badge-reel', 'Retractable Badge Reel', 'exhibition-and-conference', 'vantage-mark', 'A reel that keeps a visitor card handy.', 'The Retractable Badge Reel suits conference passes and secure areas. The front takes a printed logo.', 'Cable: 80 cm
Clip: Belt or pocket
Material: ABS
Print: One colour', '0.700', '1', 'assets/illustrations/badge-2b2b2e.svg'),
('ALG-132', 'custom-lanyard-20mm', 'Custom Lanyard 20mm', 'exhibition-and-conference', 'vantage-mark', 'A wide lanyard with a printed logo and a safety break.', 'The Custom Lanyard 20mm is the standard conference lanyard. It is printed on both sides in full colour.', 'Width: 20 mm
Length: 90 cm
Attachment: Metal hook
Safety break: Yes', '0.800', '0', 'assets/illustrations/banner-1f2f5a.svg'),
('ALG-133', 'name-badge-with-magnet', 'Name Badge with Magnet', 'exhibition-and-conference', 'vantage-mark', 'A reusable name badge with a magnetic back.', 'The Name Badge with Magnet keeps clothing free of pin holes. The badge is engraved or printed with the name.', 'Material: Aluminium
Size: 7.5 x 2.5 cm
Fixing: Magnet
Engraving: Name and logo', '2.200', '0', 'assets/illustrations/badge-b5bcc4.svg'),
('ALG-134', 'conference-folder', 'Conference Folder', 'exhibition-and-conference', 'vantage-mark', 'A slim A4 folder with a pocket for papers.', 'The Conference Folder is useful for conference packs and training days. The cover is printed in full colour.', 'Size: A4
Pocket: 1 inner
Material: 350 gsm card
Print: Full colour', '0.900', '0', 'assets/illustrations/book-1f2f5a.svg'),
('ALG-135', 'table-top-display-stand', 'Table Top Display Stand', 'exhibition-and-conference', 'vantage-mark', 'A compact A4 display stand for a table or counter.', 'The Table Top Display Stand suits front desk promotions and tasting tables. The graphic is replaceable.', 'Format: A4 portrait
Material: Acrylic
Height: 25 cm
Graphic: Printed insert', '5.500', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-136', 'event-wristbands', 'Event Wristbands', 'exhibition-and-conference', 'vantage-mark', 'Soft wristbands printed with a logo and a number.', 'The Event Wristbands work for access control at events. They are tear-resistant.', 'Material: Tyvek
Width: 19 mm
Closure: Adhesive
Print: One colour', '0.200', '0', 'assets/illustrations/badge-f2c230.svg'),
('ALG-137', 'pull-up-poster-frame', 'Pull-Up Poster Frame', 'exhibition-and-conference', 'vantage-mark', 'A snap frame that holds an A1 poster.', 'The Pull-Up Poster Frame suits entrances and event halls. The poster is easy to replace.', 'Size: A1
Frame: Aluminium
Front: Anti-glare
Fixing: Wall or stand', '13.500', '0', 'assets/illustrations/book-a85a7a.svg'),
('ALG-138', 'light-box-sign', 'Light Box Sign', 'exhibition-and-conference', 'vantage-mark', 'A slim LED light box with a printed fabric front.', 'The Light Box Sign makes a bright logo wall at an exhibition booth. The fabric is replaceable.', 'Size: 100 x 100 cm
Light: LED
Frame: Aluminium
Power: Mains', '85.000', '1', 'assets/illustrations/lamp-a85a7a.svg'),
('ALG-139', 'giveaway-sunglasses', 'Giveaway Sunglasses', 'exhibition-and-conference', 'vantage-mark', 'Light sunglasses with a printed arm.', 'The Giveaway Sunglasses are a popular outdoor event giveaway. The arm carries a logo.', 'Lens: UV400
Frame: Plastic
Fit: One size
Print: One colour on arm', '0.950', '0', 'assets/illustrations/glasses-2b2b2e.svg'),
('ALG-140', 'mini-hand-fan', 'Mini Hand Fan', 'exhibition-and-conference', 'vantage-mark', 'A foldable paper and bamboo fan.', 'The Mini Hand Fan is a low-cost summer giveaway. The fan face is printed in full colour.', 'Material: Paper and bamboo
Size: 21 cm
Print: Full colour
Pack: Individually wrapped', '0.450', '0', 'assets/illustrations/gift-a85a7a.svg'),
('ALG-141', 'backdrop-stand-frame', 'Backdrop Stand Frame', 'exhibition-and-conference', 'vantage-mark', 'An adjustable stand for hanging a backdrop banner.', 'The Backdrop Stand Frame suits photo walls and stage backdrops. The banner is sold separately.', 'Width: 2 to 3 m
Height: 2 to 2.4 m
Material: Steel
Carry bag: Included', '22.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-142', 'exhibition-floor-banner-stand', 'Exhibition Floor Banner Stand', 'exhibition-and-conference', 'vantage-mark', 'A wide banner stand for a stage or a booth.', 'The Exhibition Floor Banner Stand makes a bold stand display. The banner is replaceable.', 'Size: 150 x 200 cm
Graphic: PVC
Stand: Aluminium
Bag: Included', '32.000', '0', 'assets/illustrations/banner-a85a7a.svg'),
('ALG-143', 'coffee-lover-gift-set', 'Coffee Lover Gift Set', 'combination-gift-sets', 'alder-and-co', 'A tumbler, a ground coffee pack and a tin of biscuits.', 'The Coffee Lover Gift Set is a thank-you gift for staff and clients. The tumbler is engraved.', 'Contents: Steel tumbler, coffee 200 g, biscuit tin
Box: Printed gift box
Weight: 1.2 kg
Engraving: Tumbler', '18.500', '0', 'assets/illustrations/gift-c08a2a.svg'),
('ALG-144', 'wellness-gift-box', 'Wellness Gift Box', 'combination-gift-sets', 'alder-and-co', 'A water bottle, a yoga band and a towel in a box.', 'The Wellness Gift Box supports wellness campaigns and health days. The box takes a printed sleeve.', 'Contents: Bottle, yoga band, towel
Box: Printed card
Size: 30 x 24 x 10 cm
Weight: 1.1 kg', '15.000', '0', 'assets/illustrations/gift-c08a2a.svg'),
('ALG-145', 'tech-starter-gift-set', 'Tech Starter Gift Set', 'combination-gift-sets', 'alder-and-co', 'A power bank, a charging cable and earbuds in one box.', 'The Tech Starter Gift Set is a welcome pack for new staff. The box takes a printed sleeve.', 'Contents: 5,000 mAh power bank, cable, wired earbuds
Box: Printed
Weight: 0.5 kg
Size: 24 x 16 x 6 cm', '13.500', '1', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-146', 'desk-starter-kit', 'Desk Starter Kit', 'combination-gift-sets', 'alder-and-co', 'A notebook, pen, cable holder and mouse mat for new desks.', 'The Desk Starter Kit makes the first day easier for new staff. The set arrives in a printed box.', 'Contents: Notebook, pen, mouse mat, cable holder
Box: Printed card
Size: 28 x 20 x 6 cm', '12.000', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-147', 'ramadan-gift-box', 'Ramadan Gift Box', 'combination-gift-sets', 'alder-and-co', 'A date box, a prayer mat bag and a small lantern.', 'The Ramadan Gift Box is a seasonal gift for staff and partners. The box takes a printed sleeve.', 'Contents: Dates 250 g, mat bag, lantern
Box: Printed rigid
Size: 32 x 24 x 9 cm
Season: Ramadan', '22.000', '0', 'assets/illustrations/gift-d4a72c.svg'),
('ALG-148', 'eid-gift-set', 'Eid Gift Set', 'combination-gift-sets', 'alder-and-co', 'A sweets box, a perfume mist and a greeting card.', 'The Eid Gift Set is a gift for staff and clients at Eid. The box carries a ribbon and a card.', 'Contents: Sweets, perfume mist 30 ml, card
Box: Rigid
Size: 28 x 20 x 8 cm', '19.500', '0', 'assets/illustrations/gift-d4a72c.svg'),
('ALG-149', 'travel-essentials-set', 'Travel Essentials Set', 'combination-gift-sets', 'alder-and-co', 'A toiletry bag, a neck pillow and an eye mask.', 'The Travel Essentials Set suits travel teams and frequent flyers. The pouch takes a printed logo.', 'Contents: Toiletry bag, neck pillow, eye mask
Size: 25 x 18 cm
Material: Polyester', '14.000', '0', 'assets/illustrations/gift-1f2f5a.svg'),
('ALG-150', 'notebook-and-pen-gift-set', 'Notebook and Pen Gift Set', 'combination-gift-sets', 'alder-and-co', 'An A5 notebook and a metal pen in a card box.', 'The Notebook and Pen Gift Set is a classic corporate gift. Both items can carry a logo.', 'Contents: A5 notebook, metal pen
Box: Printed card
Size: 22 x 16 x 3 cm', '7.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-151', 'mug-and-chocolate-set', 'Mug and Chocolate Set', 'combination-gift-sets', 'alder-and-co', 'A ceramic mug filled with wrapped chocolates.', 'The Mug and Chocolate Set is a small gift for staff and customers. The mug is printed with a logo.', 'Contents: Mug, 8 chocolates
Mug: 330 ml
Box: Printed
Weight: 0.4 kg', '9.000', '0', 'assets/illustrations/mug-cfccc4.svg'),
('ALG-152', 'tea-time-gift-set', 'Tea Time Gift Set', 'combination-gift-sets', 'alder-and-co', 'A teapot, two cups and a tea assortment.', 'The Tea Time Gift Set is a hospitality gift for guests. The box carries a branded sleeve.', 'Contents: Teapot, 2 cups, tea bags
Material: Porcelain
Box: Rigid
Weight: 1.4 kg', '24.000', '1', 'assets/illustrations/gift-c08a2a.svg'),
('ALG-153', 'baby-welcome-gift-set', 'Baby Welcome Gift Set', 'combination-gift-sets', 'alder-and-co', 'A soft blanket, a bib and a rattle in a box.', 'The Baby Welcome Gift Set marks the arrival of a colleague''s baby. The box can carry a message card.', 'Contents: Blanket, bib, rattle
Fabric: Cotton
Box: Rigid
Size: 30 x 24 x 8 cm', '16.500', '0', 'assets/illustrations/gift-2c6bd1.svg'),
('ALG-154', 'graduation-gift-set', 'Graduation Gift Set', 'combination-gift-sets', 'alder-and-co', 'A pen, a keyring and a certificate holder.', 'The Graduation Gift Set recognises a graduate or a trainee finishing a programme. The pen can be engraved.', 'Contents: Metal pen, keyring, A4 holder
Box: Rigid
Size: 32 x 24 x 4 cm', '11.000', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-155', 'outdoor-picnic-set', 'Outdoor Picnic Set', 'combination-gift-sets', 'alder-and-co', 'A blanket, a cooler bag and two cups.', 'The Outdoor Picnic Set suits staff days out and family days. The bag takes a printed logo.', 'Contents: Blanket, cooler bag, 2 cups
Blanket: 130 x 150 cm
Cooler: 8 litres', '17.000', '0', 'assets/illustrations/gift-1f2f5a.svg'),
('ALG-156', 'fitness-gift-set', 'Fitness Gift Set', 'combination-gift-sets', 'alder-and-co', 'A resistance band set, a towel and a bottle.', 'The Fitness Gift Set is a team wellness gift. The towel and bottle are printed.', 'Contents: 3 bands, towel, bottle
Towel: 30 x 100 cm
Bottle: 600 ml', '15.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-157', 'welcome-kit-box', 'Welcome Kit Box', 'combination-gift-sets', 'alder-and-co', 'A tote, a bottle, a notebook and a pen for new hires.', 'The Welcome Kit Box gives new staff a full first-day pack. Every item carries the company logo.', 'Contents: Tote, bottle, notebook, pen
Box: Printed mailer
Size: 35 x 26 x 10 cm', '20.000', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-158', 'home-office-gift-set', 'Home Office Gift Set', 'combination-gift-sets', 'alder-and-co', 'A laptop stand, a mouse mat and a notebook.', 'The Home Office Gift Set supports remote working staff. The stand folds flat.', 'Contents: Foldable stand, mouse mat, notebook
Stand: Aluminium
Box: Printed', '21.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-159', 'executive-leather-set', 'Executive Leather Set', 'combination-gift-sets', 'alder-and-co', 'A leather card holder, a key holder and a pen.', 'The Executive Leather Set is a premium gift for directors and partners. All items are engraved.', 'Contents: Card holder, key holder, pen
Material: Leather, metal
Box: Rigid, lined
Engraving: Initials', '28.000', '1', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-160', 'crystal-star-award', 'Crystal Star Award', 'awards', 'alder-and-co', 'A star shaped crystal trophy on a black base.', 'The Crystal Star Award marks outstanding service and winners at ceremonies. The crystal is laser engraved.', 'Material: Optical crystal, acrylic base
Height: 20 cm
Weight: 0.9 kg
Engraving: Text and logo', '16.000', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-161', 'glass-tower-trophy', 'Glass Tower Trophy', 'awards', 'alder-and-co', 'A tall glass trophy that lights up on a lit base.', 'The Glass Tower Trophy stands out on a shelf and in photos. The glass is engraved.', 'Material: Glass, LED base
Height: 30 cm
Power: USB
Engraving: Text and logo', '24.000', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-162', 'wooden-shield-plaque', 'Wooden Shield Plaque', 'awards', 'alder-and-co', 'A wooden shield with a brass plate.', 'The Wooden Shield Plaque is a traditional award for years of service. The plate is engraved.', 'Material: Walnut wood, brass plate
Size: 20 x 25 cm
Plate: 12 x 6 cm
Mount: Stand or wall', '13.500', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-163', 'acrylic-cube-award', 'Acrylic Cube Award', 'awards', 'alder-and-co', 'A clear acrylic cube with an embedded logo.', 'The Acrylic Cube Award is a modern keepsake for partners. The logo is printed inside.', 'Material: Acrylic
Size: 8 x 8 x 8 cm
Weight: 0.5 kg
Print: Inside', '6.000', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-164', 'brass-medal-with-ribbon', 'Brass Medal with Ribbon', 'awards', 'alder-and-co', 'A heavy medal in a presentation box.', 'The Brass Medal with Ribbon suits runs, competitions and training certificates. The medal is engraved on the back.', 'Material: Zinc alloy, ribbon
Diameter: 6 cm
Finish: Gold, silver, bronze
Engraving: Back', '2.800', '0', 'assets/illustrations/badge-d4a72c.svg'),
('ALG-165', 'metal-cup-trophy', 'Metal Cup Trophy', 'awards', 'alder-and-co', 'A classic cup trophy on a wooden base.', 'The Metal Cup Trophy is a sports and competition award. The base plate is engraved.', 'Material: Metal, wood base
Height: 25 cm
Plate: 5 x 3 cm
Finish: Gold', '8.500', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-166', 'employee-of-the-month-frame', 'Employee of the Month Frame', 'awards', 'alder-and-co', 'A desktop frame for a printed certificate and a plate.', 'The Employee of the Month Frame makes a monthly recognition easy. The plate is engraved with a name.', 'Material: Wood, glass
Size: A4
Plate: Engraved
Stand: Easel back', '9.500', '1', 'assets/illustrations/book-2b2b2e.svg');
INSERT INTO incoming_products VALUES
('ALG-167', 'crystal-globe-award', 'Crystal Globe Award', 'awards', 'alder-and-co', 'A crystal globe on a polished base.', 'The Crystal Globe Award suits international teams and export wins. The base is engraved.', 'Material: K9 crystal
Height: 16 cm
Weight: 1.2 kg
Engraving: Base', '17.500', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-168', 'glass-certificate-plaque', 'Glass Certificate Plaque', 'awards', 'alder-and-co', 'A thin glass plaque with a printed certificate.', 'The Glass Certificate Plaque gives a certificate a long life on a desk. The glass is engraved.', 'Material: Tempered glass
Size: 20 x 15 cm
Thickness: 8 mm
Stand: Included', '10.000', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-169', 'podium-trophy-set', 'Podium Trophy Set', 'awards', 'alder-and-co', 'A three-step podium set for first, second and third place.', 'The Podium Trophy Set suits school and company competitions. Each plate is engraved.', 'Material: Resin
Pieces: 3
Height: 15, 12 and 10 cm
Plates: Engraved', '12.000', '0', 'assets/illustrations/trophy-d4a72c.svg'),
('ALG-170', 'engraved-wooden-box-award', 'Engraved Wooden Box Award', 'awards', 'alder-and-co', 'A wooden box with an engraved lid.', 'The Engraved Wooden Box Award is a keepsake for anniversaries. The lid is laser engraved.', 'Material: Bamboo or walnut
Size: 12 x 8 x 5 cm
Lid: Engraved
Lining: Felt', '7.500', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-171', 'gold-eagle-statue', 'Gold Eagle Statue', 'awards', 'alder-and-co', 'A gold coloured eagle on a marble base.', 'The Gold Eagle Statue is a symbolic award for leadership. The base plate is engraved.', 'Material: Resin, marble
Height: 22 cm
Plate: Engraved
Weight: 1.1 kg', '15.000', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-172', 'years-of-service-pin', 'Years of Service Pin', 'awards', 'alder-and-co', 'A lapel pin with a number for each year of service.', 'The Years of Service Pin is a small gift for employee milestones. The pin is supplied in a box.', 'Material: Brass, enamel
Size: 2 cm
Fixing: Butterfly clutch
Finish: Gold', '1.500', '0', 'assets/illustrations/badge-4a5c7a.svg'),
('ALG-173', 'acrylic-name-plate-stand', 'Acrylic Name Plate Stand', 'awards', 'alder-and-co', 'A clear stand with a printed name card.', 'The Acrylic Name Plate Stand is for desks and meeting rooms. The card is changed when needed.', 'Material: Acrylic
Size: 20 x 5 cm
Card: Printed
Stand: Slotted', '3.800', '1', 'assets/illustrations/banner-4a5c7a.svg'),
('ALG-174', 'leatherette-certificate-holder', 'Leatherette Certificate Holder', 'awards', 'alder-and-co', 'A hard cover holder that keeps a certificate safe.', 'The Leatherette Certificate Holder adds weight to an award or graduation. The cover is embossed.', 'Material: Leatherette
Size: A4
Lining: Satin
Embossing: Gold foil', '4.500', '0', 'assets/illustrations/wallet-2b2b2e.svg'),
('ALG-175', 'crystal-pen-holder-award', 'Crystal Pen Holder Award', 'awards', 'alder-and-co', 'A crystal block with a pen stand and an engraved panel.', 'The Crystal Pen Holder Award is both an award and a desk piece. The panel carries the text.', 'Material: Crystal
Size: 12 x 8 cm
Weight: 0.8 kg
Engraving: Front panel', '11.500', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-176', 'bronze-handshake-statue', 'Bronze Handshake Statue', 'awards', 'alder-and-co', 'A statue of a handshake on a wooden plinth.', 'The Bronze Handshake Statue recognises partnership or long-term cooperation. The plinth takes a plate.', 'Material: Bronze-finish resin
Height: 18 cm
Plinth: Wood
Plate: Engraved', '14.000', '0', 'assets/illustrations/trophy-d4a72c.svg'),
('ALG-177', 'crystal-diamond-award', 'Crystal Diamond Award', 'awards', 'alder-and-co', 'A diamond-shaped crystal on a mirror base.', 'The Crystal Diamond Award suits high achievers and sales awards. The crystal is engraved.', 'Material: K9 crystal
Height: 14 cm
Weight: 0.7 kg
Engraving: Text and logo', '12.000', '0', 'assets/illustrations/trophy-4a5c7a.svg'),
('ALG-178', 'carry-on-trolley-case', 'Carry-On Trolley Case', 'travel-gear-and-bags', 'vantage-mark', 'A hard shell cabin case with spinner wheels and a TSA lock.', 'The Carry-On Trolley Case suits corporate travel and incentive trips. The front takes a small badge or print.', 'Material: ABS and polycarbonate
Size: 55 x 38 x 22 cm
Wheels: 4 spinner
Lock: TSA', '42.000', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-179', 'business-laptop-backpack', 'Business Laptop Backpack', 'travel-gear-and-bags', 'vantage-mark', 'A slim backpack with a padded laptop section and a USB port.', 'The Business Laptop Backpack is a daily carry for staff and consultants. The front takes embroidery.', 'Material: Polyester
Laptop: Up to 15.6 inch
Capacity: 22 litres
Features: USB charging port', '16.500', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-180', 'packing-cube-set', 'Packing Cube Set', 'travel-gear-and-bags', 'vantage-mark', 'Three zip cubes that keep a suitcase organised.', 'The Packing Cube Set makes packing easier for frequent travellers. One cube carries a printed logo.', 'Pieces: 3 sizes
Material: Ripstop polyester
Closure: Zip
Weight: 150 g', '5.500', '1', 'assets/illustrations/book-2b2b2e.svg'),
('ALG-181', 'travel-neck-pillow', 'Travel Neck Pillow', 'travel-gear-and-bags', 'vantage-mark', 'A memory foam neck pillow with a snap closure.', 'The Travel Neck Pillow is a comfort gift for flights and long drives. The cover takes a printed logo.', 'Fill: Memory foam
Cover: Soft polyester
Size: 30 x 28 cm
Carry: Storage bag', '6.500', '0', 'assets/illustrations/gift-8a9096.svg'),
('ALG-182', 'toiletry-bag', 'Toiletry Bag', 'travel-gear-and-bags', 'vantage-mark', 'A hanging toiletry bag with a hook and a wipe-clean lining.', 'The Toiletry Bag suits hotels and gym bags. The front takes a printed logo.', 'Material: Polyester
Size: 24 x 16 x 9 cm
Features: Hanging hook
Lining: Waterproof', '5.800', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-183', 'luggage-tag-set', 'Luggage Tag Set', 'travel-gear-and-bags', 'vantage-mark', 'Two leather-look luggage tags with an ID window.', 'The Luggage Tag Set helps bags stand out on the belt. The tags are debossed.', 'Material: PU leather
Pieces: 2
Size: 11 x 6 cm
ID: Window', '2.800', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-184', 'foldable-travel-bag', 'Foldable Travel Bag', 'travel-gear-and-bags', 'vantage-mark', 'A light bag that folds into its own pocket.', 'The Foldable Travel Bag gives extra space on the way home. The pocket takes a printed logo.', 'Material: Ripstop nylon
Capacity: 30 litres
Folded size: 14 x 10 cm
Handles: Reinforced', '5.200', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-185', 'garment-bag', 'Garment Bag', 'travel-gear-and-bags', 'vantage-mark', 'A foldable garment bag for suits and dresses.', 'The Garment Bag is for business travel. The front pocket takes a printed logo.', 'Material: Polyester
Size: 100 x 60 cm
Closure: Zip
Hanger hook: Yes', '11.500', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-186', 'weekender-duffel-bag', 'Weekender Duffel Bag', 'travel-gear-and-bags', 'vantage-mark', 'A canvas weekender with leather handles.', 'The Weekender Duffel Bag is a gift for executives and incentive winners. The front takes a leather patch.', 'Material: Canvas, leather trim
Capacity: 38 litres
Strap: Detachable
Size: 50 x 26 x 25 cm', '28.000', '0', 'assets/illustrations/bag-b5a26a.svg'),
('ALG-187', 'passport-and-document-holder', 'Passport and Document Holder', 'travel-gear-and-bags', 'vantage-mark', 'A zip travel wallet for passports, cards and a pen.', 'The Passport and Document Holder keeps travel documents in one place. The front is debossed.', 'Material: PU leather
Size: 24 x 13 cm
Pockets: Cards, boarding pass, pen
Closure: Zip', '7.500', '1', 'assets/illustrations/wallet-2b2b2e.svg'),
('ALG-188', 'universal-travel-adapter', 'Universal Travel Adapter', 'travel-gear-and-bags', 'vantage-mark', 'An all-in-one adapter with USB ports.', 'The Universal Travel Adapter suits international trips. The face takes a one-colour print.', 'Plugs: UK, US, EU, AU
Ports: 2 x USB, 1 x USB-C
Rating: 5A
Fuse: Replaceable', '7.000', '0', 'assets/illustrations/device-cfccc4.svg'),
('ALG-189', 'eye-mask-and-ear-plug-set', 'Eye Mask and Ear Plug Set', 'travel-gear-and-bags', 'vantage-mark', 'A soft eye mask with ear plugs in a pouch.', 'The Eye Mask and Ear Plug Set helps with rest on flights and in hotels. The pouch takes a printed logo.', 'Material: Polyester, foam
Includes: Ear plugs
Pouch: Drawstring
Size: 20 x 9 cm', '2.400', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-190', 'cabin-cooler-bag', 'Cabin Cooler Bag', 'travel-gear-and-bags', 'vantage-mark', 'A small insulated bag for snacks and drinks.', 'The Cabin Cooler Bag suits road trips and picnics. The front takes a printed logo.', 'Material: Polyester, aluminium lining
Capacity: 6 litres
Size: 23 x 16 x 20 cm
Closure: Zip', '6.000', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-191', 'tablet-sling-bag', 'Tablet Sling Bag', 'travel-gear-and-bags', 'vantage-mark', 'A slim shoulder bag for a tablet and small items.', 'The Tablet Sling Bag suits quick trips and city days. The front takes embroidery.', 'Material: Polyester
Fits: Tablets up to 11 inch
Pockets: 3
Strap: Adjustable', '8.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-192', 'wheeled-duffel-bag', 'Wheeled Duffel Bag', 'travel-gear-and-bags', 'vantage-mark', 'A duffel with wheels and a telescopic handle.', 'The Wheeled Duffel Bag is a practical bag for sports teams and groups. The side takes a printed logo.', 'Material: Polyester
Capacity: 60 litres
Wheels: 2
Handle: Telescopic', '24.000', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-193', 'money-belt', 'Money Belt', 'travel-gear-and-bags', 'vantage-mark', 'A flat belt pouch worn under clothes.', 'The Money Belt keeps cash and cards safe on trips. The pouch is lightly padded.', 'Material: Polyester
Size: 18 x 11 cm
Closure: Zip
RFID: Blocking', '3.200', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-194', 'compression-socks-travel-pack', 'Compression Socks Travel Pack', 'travel-gear-and-bags', 'vantage-mark', 'Three pairs of travel socks that help leg comfort.', 'The Compression Socks Travel Pack is a gift for long-haul travellers. The pack is printed.', 'Pairs: 3
Sizes: S/M and L/XL
Fabric: Nylon blend
Care: Machine wash', '9.000', '1', 'assets/illustrations/roll-5a8a3a.svg'),
('ALG-195', 'hanging-travel-organiser', 'Hanging Travel Organiser', 'travel-gear-and-bags', 'vantage-mark', 'A roll-up organiser with a hook for hotel bathrooms.', 'The Hanging Travel Organiser keeps toiletries and cables in place. The outside takes a printed logo.', 'Material: Polyester
Open size: 55 x 26 cm
Pockets: 8
Hook: Yes', '7.800', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-196', 'leather-key-holder', 'Leather Key Holder', 'personal-accessories', 'alder-and-co', 'A leather case that holds keys neatly in a row.', 'The Leather Key Holder is a small gift for staff and clients. The front is debossed.', 'Material: PU leather
Capacity: Up to 6 keys
Size: 10 x 4 cm
Closure: Snap', '3.500', '0', 'assets/illustrations/wallet-2b2b2e.svg'),
('ALG-197', 'bifold-wallet', 'Bifold Wallet', 'personal-accessories', 'alder-and-co', 'A slim bifold wallet with card slots and an RFID block.', 'The Bifold Wallet is a premium personal gift. The inside is debossed.', 'Material: Leather-look
Card slots: 6
Coin: Zip pocket
RFID: Blocking', '7.500', '0', 'assets/illustrations/wallet-2b2b2e.svg'),
('ALG-198', 'metal-keyring-bottle-opener', 'Metal Keyring Bottle Opener', 'personal-accessories', 'alder-and-co', 'A keyring with a built-in bottle opener.', 'The Metal Keyring Bottle Opener is a classic giveaway. The face is laser engraved.', 'Material: Zinc alloy
Size: 7 x 3 cm
Finish: Brushed
Engraving: Logo', '1.200', '0', 'assets/illustrations/bottle-b5bcc4.svg'),
('ALG-199', 'sunglasses-with-case', 'Sunglasses with Case', 'personal-accessories', 'alder-and-co', 'UV400 sunglasses with a soft case and a cloth.', 'The Sunglasses with Case is a summer gift for staff and clients. The case takes a printed logo.', 'Lens: UV400
Frame: Plastic
Includes: Case, cloth
Fit: One size', '5.500', '0', 'assets/illustrations/glasses-2b2b2e.svg'),
('ALG-200', 'foldable-mirror-compact', 'Foldable Mirror Compact', 'personal-accessories', 'alder-and-co', 'A small folding mirror in a slim case.', 'The Foldable Mirror Compact is a handy gift for events. The case takes a print.', 'Material: Plastic, glass
Size: 7 cm diameter
Mirror: Single
Print: Full colour', '1.800', '0', 'assets/illustrations/gift-e58aa8.svg'),
('ALG-201', 'hand-sanitiser-spray', 'Hand Sanitiser Spray', 'personal-accessories', 'alder-and-co', 'A pocket spray bottle with a keyring clip.', 'The Hand Sanitiser Spray is a hygiene giveaway for events. The label is printed with a logo.', 'Capacity: 30 ml
Alcohol: 70 percent
Material: PET
Clip: Keyring', '0.900', '1', 'assets/illustrations/gift-9a5a3a.svg'),
('ALG-202', 'lip-balm-tube', 'Lip Balm Tube', 'personal-accessories', 'alder-and-co', 'A small lip balm in a printed tube.', 'The Lip Balm Tube is an affordable personal gift. The tube is fully printed.', 'Capacity: 4.5 g
SPF: 15
Flavour: Mint or plain
Material: PP', '0.600', '0', 'assets/illustrations/gift-9a5a3a.svg'),
('ALG-203', 'folding-hairbrush', 'Folding Hairbrush', 'personal-accessories', 'alder-and-co', 'A compact brush and mirror in one case.', 'The Folding Hairbrush is a handy bag item. The cover takes a printed logo.', 'Material: ABS
Size: 9 x 5 cm closed
Features: Brush and mirror
Print: Full colour', '2.200', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-204', 'pocket-tissue-pack', 'Pocket Tissue Pack', 'personal-accessories', 'alder-and-co', 'A small pack of tissues with a printed cover.', 'The Pocket Tissue Pack is a low-cost giveaway. The pack is printed in full colour.', 'Sheets: 10 x 3 ply
Size: 10 x 6 cm
Pack: Individually wrapped
Print: Full colour', '0.150', '0', 'assets/illustrations/gift-9a5a3a.svg'),
('ALG-205', 'wireless-charger-phone-stand', 'Wireless Charger Phone Stand', 'personal-accessories', 'alder-and-co', 'A foldable stand that charges a phone wirelessly.', 'The Wireless Charger Phone Stand is a desk gift for staff. The base takes a printed logo.', 'Output: 10W wireless
Material: ABS
Input: USB-C
Angle: Adjustable', '9.500', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-206', 'phone-ring-holder', 'Phone Ring Holder', 'personal-accessories', 'alder-and-co', 'A ring that sticks to a phone for grip and stand use.', 'The Phone Ring Holder is a small gift for everyday use. The ring takes a printed logo.', 'Material: Metal and silicone
Size: 3 cm
Fixing: Adhesive
Rotation: 360 degrees', '0.900', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-207', 'silicone-wristband', 'Silicone Wristband', 'personal-accessories', 'alder-and-co', 'A soft wristband with an embossed logo.', 'The Silicone Wristband is a campaign and event giveaway. The band is debossed or printed.', 'Material: Silicone
Width: 12 mm
Sizes: Adult and kids
Finish: Matte', '0.200', '0', 'assets/illustrations/badge-2c6bd1.svg'),
('ALG-208', 'pocket-mirror-and-comb-set', 'Pocket Mirror and Comb Set', 'personal-accessories', 'alder-and-co', 'A pocket comb with a small mirror.', 'The Pocket Mirror and Comb Set is a handy gift for events. The case is printed.', 'Material: Plastic
Size: 9 x 5 cm
Includes: Comb and mirror
Print: One colour', '0.800', '1', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-209', 'pill-box-organiser', 'Pill Box Organiser', 'personal-accessories', 'alder-and-co', 'A small weekly pill box with a snap lid.', 'The Pill Box Organiser is a practical gift for wellness days. The lid takes a printed logo.', 'Material: Plastic
Compartments: 7
Size: 12 x 5 cm
Closure: Snap', '1.600', '0', 'assets/illustrations/bag-cfccc4.svg'),
('ALG-210', 'compact-travel-umbrella-automatic', 'Compact Travel Umbrella Automatic', 'personal-accessories', 'alder-and-co', 'A one-touch umbrella with a strong frame.', 'The Compact Travel Umbrella Automatic is an upgrade on a standard umbrella. The canopy is printed on all panels.', 'Canopy: 190T pongee
Arc: 100 cm
Opening: Automatic
Frame: Windproof', '6.000', '0', 'assets/illustrations/umbrella-2b2b2e.svg'),
('ALG-211', 'metal-nail-care-set', 'Metal Nail Care Set', 'personal-accessories', 'alder-and-co', 'A nail clipper set in a slim leather-look case.', 'The Metal Nail Care Set is a grooming gift for staff. The case is debossed.', 'Contents: 5 tools
Material: Stainless steel
Case: PU leather
Size: 10 x 6 cm', '3.800', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-212', 'reading-glasses-pouch-set', 'Reading Glasses Pouch Set', 'personal-accessories', 'alder-and-co', 'A soft case with a cleaning cloth for glasses.', 'The Reading Glasses Pouch Set is a gift to protect glasses. The case takes a printed logo.', 'Material: Microfibre
Size: 17 x 8 cm
Includes: Cloth
Closure: Magnetic', '2.200', '0', 'assets/illustrations/mug-2b2b2e.svg'),
('ALG-213', 'leather-luggage-strap', 'Leather Luggage Strap', 'personal-accessories', 'alder-and-co', 'A leather luggage strap with a name tag.', 'The Leather Luggage Strap helps a bag stand out. The tag is debossed with a name.', 'Material: PU leather
Length: 100 cm
Closure: Buckle
Tag: Debossed', '2.600', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-214', 'branded-pen-value-pack', 'Branded Pen Value Pack', 'promotional-giveaways', 'vantage-mark', 'A pack of plastic ballpoint pens with a printed barrel.', 'The Branded Pen Value Pack is the everyday giveaway for large events. The barrel is printed in one colour.', 'Pieces: 50
Ink: Blue
Barrel: Plastic
Print: One colour', '12.000', '0', 'assets/illustrations/pen-2c6bd1.svg'),
('ALG-215', 'key-ring-bottle-opener-mini', 'Key Ring Bottle Opener Mini', 'promotional-giveaways', 'vantage-mark', 'A small steel bottle opener on a keyring.', 'The Key Ring Bottle Opener Mini is a useful low-cost giveaway. The face is printed.', 'Material: Steel
Size: 6 x 2 cm
Fixing: Split ring
Print: One colour', '0.600', '1', 'assets/illustrations/bottle-b5bcc4.svg'),
('ALG-216', 'foam-stress-star', 'Foam Stress Star', 'promotional-giveaways', 'vantage-mark', 'A squeezy foam star for stress relief.', 'The Foam Stress Star is a fun giveaway for campaigns and trade shows. The face is printed.', 'Material: PU foam
Size: 7 cm
Print: One colour
Pack: Bulk', '0.900', '0', 'assets/illustrations/ball-c8372d.svg'),
('ALG-217', 'mini-notebook-giveaway', 'Mini Notebook Giveaway', 'promotional-giveaways', 'vantage-mark', 'A small notebook with a pen loop.', 'The Mini Notebook Giveaway is a handy extra at events. The cover is printed.', 'Size: A7
Pages: 40 lined
Cover: Card
Print: Full colour', '0.700', '0', 'assets/illustrations/book-2c6bd1.svg'),
('ALG-218', 'mouse-mat-round-giveaway', 'Mouse Mat Round Giveaway', 'promotional-giveaways', 'vantage-mark', 'A round mouse mat with a rubber back.', 'The Mouse Mat Round Giveaway is a desk giveaway at events. The surface is printed.', 'Diameter: 20 cm
Material: Fabric, rubber
Print: Full colour
Thickness: 3 mm', '0.900', '0', 'assets/illustrations/device-2b2b2e.svg'),
('ALG-219', 'phone-screen-cleaner-sticker', 'Phone Screen Cleaner Sticker', 'promotional-giveaways', 'vantage-mark', 'A microfibre sticker that wipes phone screens.', 'The Phone Screen Cleaner Sticker is a clever low-cost giveaway. The cloth is printed in full colour.', 'Material: Microfibre
Size: 6 x 6 cm
Fixing: Adhesive
Print: Full colour', '0.300', '0', 'assets/illustrations/device-d0643c.svg'),
('ALG-220', 'plastic-water-bottle-500-ml', 'Plastic Water Bottle 500 ml', 'promotional-giveaways', 'vantage-mark', 'A BPA-free sports bottle with a flip cap.', 'The Plastic Water Bottle 500 ml is a staple at events and sports days. The side is printed.', 'Capacity: 500 ml
Material: BPA-free plastic
Cap: Flip
Print: Full colour', '1.100', '0', 'assets/illustrations/bottle-2c6bd1.svg'),
('ALG-221', 'drawstring-bag-giveaway', 'Drawstring Bag Giveaway', 'promotional-giveaways', 'vantage-mark', 'A light polyester drawstring bag.', 'The Drawstring Bag Giveaway is a practical bag for events and school days. The front is printed.', 'Material: 210D polyester
Size: 34 x 42 cm
Closure: Drawstring
Print: One colour', '0.800', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-222', 'paper-cup-sleeve-pack', 'Paper Cup Sleeve Pack', 'promotional-giveaways', 'vantage-mark', 'A pack of printed sleeves for coffee cups.', 'The Paper Cup Sleeve Pack adds brand space to takeaway drinks. The sleeve is printed in full colour.', 'Pieces: 500
Material: Corrugated card
Fits: 8 to 16 oz cups
Print: Full colour', '35.000', '1', 'assets/illustrations/mug-d0643c.svg'),
('ALG-223', 'usb-light-giveaway', 'USB Light Giveaway', 'promotional-giveaways', 'vantage-mark', 'A flexible USB light for laptops.', 'The USB Light Giveaway is a clever tech giveaway. The head is printed.', 'Light: LED
Connection: USB-A
Length: 30 cm
Print: One colour', '1.400', '0', 'assets/illustrations/lamp-2b2b2e.svg'),
('ALG-224', 'printed-balloons-pack', 'Printed Balloons Pack', 'promotional-giveaways', 'vantage-mark', 'A pack of latex balloons printed with a logo.', 'The Printed Balloons Pack adds colour to events and openings. Each balloon is printed on one side.', 'Pieces: 100
Size: 30 cm
Material: Latex
Print: One colour', '6.500', '0', 'assets/illustrations/ball-c8372d.svg'),
('ALG-225', 'paper-fan-giveaway', 'Paper Fan Giveaway', 'promotional-giveaways', 'vantage-mark', 'A folding paper fan.', 'The Paper Fan Giveaway is a low-cost summer item. The face is printed.', 'Material: Paper
Size: 20 cm
Print: Full colour
Pack: Bulk', '0.250', '0', 'assets/illustrations/gift-d0643c.svg'),
('ALG-226', 'cotton-wristband-sweatband', 'Cotton Wristband Sweatband', 'promotional-giveaways', 'vantage-mark', 'A soft cotton sweatband with a woven logo.', 'The Cotton Wristband Sweatband is a sports event giveaway. The band is embroidered.', 'Material: Cotton
Size: 8 cm
Logo: Embroidered
Pack: Pair', '0.800', '0', 'assets/illustrations/badge-cfccc4.svg'),
('ALG-227', 'magnetic-notepad', 'Magnetic Notepad', 'promotional-giveaways', 'vantage-mark', 'A fridge notepad with a magnet.', 'The Magnetic Notepad keeps a brand on the fridge door. The pad is printed.', 'Pages: 50
Size: 10 x 7 cm
Magnet: Strong
Print: Full colour', '0.700', '0', 'assets/illustrations/book-cfccc4.svg'),
('ALG-228', 'pop-socket-grip', 'Pop Socket Grip', 'promotional-giveaways', 'vantage-mark', 'A collapsible grip for phones.', 'The Pop Socket Grip is a popular giveaway for young audiences. The top is printed.', 'Material: Plastic
Diameter: 3 cm
Fixing: Adhesive
Print: Full colour', '0.600', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-229', 'wooden-ruler-30-cm', 'Wooden Ruler 30 cm', 'promotional-giveaways', 'vantage-mark', 'A wooden ruler with a printed logo.', 'The Wooden Ruler 30 cm suits schools and offices. The ruler is printed on one side.', 'Material: Wood
Length: 30 cm
Units: cm and inch
Print: One colour', '0.450', '1', 'assets/illustrations/pen-d2b48c.svg'),
('ALG-230', 'silicone-card-wallet', 'Silicone Card Wallet', 'promotional-giveaways', 'vantage-mark', 'A phone sticker wallet for a few cards.', 'The Silicone Card Wallet is a small useful gift for events. The front is printed.', 'Material: Silicone
Capacity: 3 cards
Fixing: Adhesive
Print: One colour', '0.700', '0', 'assets/illustrations/wallet-2b2b2e.svg'),
('ALG-231', 'ramadan-lantern', 'Ramadan Lantern', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A decorative metal lantern with a glass panel.', 'The Ramadan Lantern is a seasonal gift for Ramadan. The base can be engraved with a greeting.', 'Material: Metal, glass
Height: 22 cm
Light: Battery candle
Engraving: Base', '12.500', '0', 'assets/illustrations/lamp-d4a72c.svg'),
('ALG-232', 'eid-mubarak-greeting-card-set', 'Eid Mubarak Greeting Card Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A set of ten printed Eid cards with envelopes.', 'The Eid Mubarak Greeting Card Set is for staff and client greetings. The cards carry a company message.', 'Pieces: 10 cards, 10 envelopes
Size: A6
Paper: 300 gsm
Print: Full colour', '4.500', '0', 'assets/illustrations/book-d4a72c.svg'),
('ALG-233', 'dates-and-chocolate-gift-box', 'Dates and Chocolate Gift Box', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A box of dates and chocolate truffles.', 'The Dates and Chocolate Gift Box is a gift for Ramadan, Eid and National Day. The box carries a printed sleeve.', 'Contents: Dates 200 g, 6 truffles
Box: Rigid
Weight: 0.5 kg
Size: 20 x 15 x 6 cm', '10.500', '0', 'assets/illustrations/gift-d4a72c.svg'),
('ALG-234', 'national-day-gift-set', 'National Day Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A flag pin, a lanyard and a keyring in red and white.', 'The National Day Gift Set supports national celebrations in the office. The set is bundled in a bag.', 'Contents: Pin, lanyard, keyring
Colours: Red and white
Bag: Organza
Season: National Day', '4.800', '0', 'assets/illustrations/gift-8a4a8a.svg'),
('ALG-235', 'christmas-gift-hamper', 'Christmas Gift Hamper', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A hamper with sweets, a candle and a mug.', 'The Christmas Gift Hamper is a seasonal client gift. The hamper is wrapped in a printed sleeve.', 'Contents: Sweets, candle, mug
Box: Rigid
Weight: 1.5 kg
Season: December', '22.000', '0', 'assets/illustrations/gift-8a4a8a.svg'),
('ALG-236', 'new-year-desk-calendar-set', 'New Year Desk Calendar Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A desk calendar and a planner in a gift box.', 'The New Year Desk Calendar Set is a year-end gift for clients. The box takes a printed sleeve.', 'Contents: Desk calendar, planner
Box: Printed
Language: English and Arabic
Year: 2027', '9.000', '1', 'assets/illustrations/book-d4a72c.svg'),
('ALG-237', 'valentine-rose-gift-box', 'Valentine Rose Gift Box', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A box with a preserved rose and a card.', 'The Valentine Rose Gift Box is a thoughtful seasonal gift. The box takes a printed message.', 'Contents: Preserved rose, card
Box: Rigid
Colour: Red
Size: 18 x 18 x 10 cm', '11.500', '0', 'assets/illustrations/gift-c8372d.svg'),
('ALG-238', 'mothers-day-gift-set', 'Mother''s Day Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A candle, a hand cream and a card.', 'The Mother''s Day Gift Set is a seasonal gift for staff and customers. The set is boxed with a ribbon.', 'Contents: Candle, hand cream 50 ml, card
Box: Rigid
Weight: 0.6 kg', '13.000', '0', 'assets/illustrations/gift-8a4a8a.svg'),
('ALG-239', 'fathers-day-gift-set', 'Father''s Day Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A card holder, a pen and a keyring.', 'The Father''s Day Gift Set is a seasonal gift for dads on the team. The set is boxed.', 'Contents: Card holder, pen, keyring
Box: Rigid
Colour: Black', '12.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-240', 'teachers-day-gift-set', 'Teacher''s Day Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A notebook, a pen and a mug.', 'The Teacher''s Day Gift Set says thank you to teachers. The set is boxed with a card.', 'Contents: Notebook, pen, mug
Box: Printed card
Weight: 0.7 kg', '9.500', '0', 'assets/illustrations/gift-8a4a8a.svg'),
('ALG-241', 'eid-cookie-and-date-tin', 'Eid Cookie and Date Tin', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A tin of cookies and stuffed dates.', 'The Eid Cookie and Date Tin is a sweet Eid gift. The tin carries a printed label.', 'Contents: Cookies, stuffed dates
Tin: Metal
Weight: 0.4 kg
Season: Eid', '8.500', '0', 'assets/illustrations/gift-d4a72c.svg'),
('ALG-242', 'winter-warm-gift-set', 'Winter Warm Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A beanie, gloves and a flask.', 'The Winter Warm Gift Set is a gift for cold weather and site teams. The beanie is embroidered.', 'Contents: Beanie, gloves, flask 350 ml
Fabric: Acrylic
Flask: Steel', '17.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-243', 'summer-cool-gift-set', 'Summer Cool Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A cooling towel, a bottle and sunglasses.', 'The Summer Cool Gift Set is a gift for the hot season. Items are printed with a logo.', 'Contents: Cooling towel, bottle, sunglasses
Bottle: 500 ml
Towel: 30 x 90 cm', '11.000', '1', 'assets/illustrations/gift-2c6bd1.svg'),
('ALG-244', 'autumn-candle-gift-box', 'Autumn Candle Gift Box', 'thematic-and-seasonal-gifts', 'alder-and-co', 'Two scented candles in a seasonal box.', 'The Autumn Candle Gift Box is a calm gift for staff and clients. The label is printed.', 'Contents: 2 candles 150 g
Scent: Amber and vanilla
Box: Rigid
Burn time: 35 hours', '12.000', '0', 'assets/illustrations/gift-8a4a8a.svg'),
('ALG-245', 'spring-seed-gift-set', 'Spring Seed Gift Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A pot, soil and herb seeds in a box.', 'The Spring Seed Gift Set suits Earth Day and spring campaigns. The pot is printed.', 'Contents: Ceramic pot, soil, seeds
Pot: 8 cm
Box: Printed card', '8.000', '0', 'assets/illustrations/gift-8a4a8a.svg'),
('ALG-246', 'anniversary-gift-frame', 'Anniversary Gift Frame', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A photo frame engraved with a company anniversary.', 'The Anniversary Gift Frame marks a milestone for a company or a partnership. The plate is engraved.', 'Material: Wood, glass
Size: 15 x 20 cm
Plate: Engraved
Stand: Easel', '9.500', '0', 'assets/illustrations/gift-2b2b2e.svg');
INSERT INTO incoming_products VALUES
('ALG-247', 'graduation-season-pin-set', 'Graduation Season Pin Set', 'thematic-and-seasonal-gifts', 'alder-and-co', 'Three pins for a graduating class.', 'The Graduation Season Pin Set is a gift for interns and graduates. The pins are supplied in a pouch.', 'Material: Enamel pins
Pieces: 3
Size: 2.5 cm
Pouch: Velvet', '3.500', '0', 'assets/illustrations/badge-d4a72c.svg'),
('ALG-248', 'back-to-school-kit', 'Back to School Kit', 'thematic-and-seasonal-gifts', 'alder-and-co', 'A pencil case, pencils and a notebook.', 'The Back to School Kit suits community and school events. The pencil case is printed.', 'Contents: Pencil case, 6 pencils, notebook
Notebook: A5
Case: Zip', '5.000', '0', 'assets/illustrations/gift-2c6bd1.svg'),
('ALG-249', 'hard-hat-with-chin-strap', 'Hard Hat with Chin Strap', 'safety-gear-and-utility-tools', 'vantage-mark', 'An industrial hard hat with a four-point chin strap.', 'The Hard Hat with Chin Strap is standard head protection on construction sites. The front takes a printed logo.', 'Material: HDPE
Standard: EN 397
Suspension: 6 point ratchet
Colours: Several', '4.500', '0', 'assets/illustrations/helmet-cfccc4.svg'),
('ALG-250', 'safety-goggles-clear', 'Safety Goggles Clear', 'safety-gear-and-utility-tools', 'vantage-mark', 'Clear safety goggles with an anti-fog coating.', 'The Safety Goggles Clear protect eyes from dust and splashes. The strap takes a printed logo.', 'Lens: Polycarbonate
Standard: EN 166
Coating: Anti-fog
Strap: Adjustable', '1.800', '1', 'assets/illustrations/glasses-bfe0ea.svg'),
('ALG-251', 'cut-resistant-work-gloves', 'Cut Resistant Work Gloves', 'safety-gear-and-utility-tools', 'vantage-mark', 'Gloves with a coated palm for firm grip.', 'The Cut Resistant Work Gloves suit warehouse and site work. The cuff takes a printed label.', 'Material: Polyester with PU coating
Standard: EN 388
Sizes: M to XL
Cut level: B', '1.600', '0', 'assets/illustrations/gift-d29a1a.svg'),
('ALG-252', 'hi-vis-safety-jacket', 'Hi-Vis Safety Jacket', 'safety-gear-and-utility-tools', 'vantage-mark', 'A bright jacket with reflective bands and zip.', 'The Hi-Vis Safety Jacket keeps site teams visible in low light. The back takes a printed logo.', 'Fabric: Polyester
Standard: EN ISO 20471
Pockets: 2
Decoration: Print', '9.500', '0', 'assets/illustrations/shirt-f2c230.svg'),
('ALG-253', 'ear-defenders', 'Ear Defenders', 'safety-gear-and-utility-tools', 'vantage-mark', 'Comfortable ear defenders for noisy areas.', 'The Ear Defenders protect hearing at sites and workshops. The headband takes a printed logo.', 'Standard: EN 352
SNR: 28 dB
Fit: Adjustable
Weight: 200 g', '4.200', '0', 'assets/illustrations/phones-2b2b2e.svg'),
('ALG-254', 'dust-mask-box', 'Dust Mask Box', 'safety-gear-and-utility-tools', 'vantage-mark', 'A box of disposable dust masks.', 'The Dust Mask Box supports clean-air policies on sites. The box is branded.', 'Pieces: 20
Standard: FFP2
Valve: Yes
Packaging: Box', '7.500', '0', 'assets/illustrations/gift-d29a1a.svg'),
('ALG-255', 'torch-headlamp', 'Torch Headlamp', 'safety-gear-and-utility-tools', 'vantage-mark', 'A bright LED headlamp with an adjustable band.', 'The Torch Headlamp frees hands for work in the dark. The band takes a printed logo.', 'Light: LED 3 modes
Battery: 3 x AAA
Runtime: 20 hours
Water resistance: IPX4', '3.800', '0', 'assets/illustrations/lamp-2b2b2e.svg'),
('ALG-256', 'tape-measure-5m', 'Tape Measure 5m', 'safety-gear-and-utility-tools', 'vantage-mark', 'A steel tape measure with a belt clip.', 'The Tape Measure 5m is a daily tool for site teams. The case is printed with a logo.', 'Length: 5 m
Blade: Steel
Lock: Yes
Case: ABS', '1.800', '0', 'assets/illustrations/key-2b2b2e.svg'),
('ALG-257', 'pocket-torch-aluminium', 'Pocket Torch Aluminium', 'safety-gear-and-utility-tools', 'vantage-mark', 'A compact aluminium torch with a lanyard.', 'The Pocket Torch Aluminium is a handy gift for crews and drivers. The barrel is laser engraved.', 'Light: LED
Power: 1 x AA
Material: Aluminium
Length: 9 cm', '2.800', '1', 'assets/illustrations/lamp-2b2b2e.svg'),
('ALG-258', 'steel-toe-safety-boots', 'Steel Toe Safety Boots', 'safety-gear-and-utility-tools', 'vantage-mark', 'Leather boots with a steel toe cap and oil-resistant sole.', 'The Steel Toe Safety Boots protect feet on heavy sites. The side takes a small logo.', 'Standard: EN ISO 20345 S3
Upper: Leather
Toe cap: Steel
Sole: Anti-slip', '24.000', '0', 'assets/illustrations/gift-d29a1a.svg'),
('ALG-259', 'first-aid-kit-compact', 'First Aid Kit Compact', 'safety-gear-and-utility-tools', 'vantage-mark', 'A small first aid kit in a zip pouch.', 'The First Aid Kit Compact is a must for vehicles and small sites. The pouch is printed.', 'Contents: Plasters, bandages, wipes, scissors
Pouch: Zip, nylon
Size: 18 x 12 cm', '5.500', '0', 'assets/illustrations/gift-d29a1a.svg'),
('ALG-260', 'safety-whistle-and-lanyard', 'Safety Whistle and Lanyard', 'safety-gear-and-utility-tools', 'vantage-mark', 'A loud whistle with a breakaway lanyard.', 'The Safety Whistle and Lanyard is an emergency tool for event marshals. The lanyard is printed.', 'Material: Plastic
Sound: 100 dB
Lanyard: Breakaway
Length: 50 cm', '0.800', '0', 'assets/illustrations/banner-ee8a2b.svg'),
('ALG-261', 'utility-knife-retractable', 'Utility Knife Retractable', 'safety-gear-and-utility-tools', 'vantage-mark', 'A retractable knife with a snap blade.', 'The Utility Knife Retractable is a daily tool for warehouses. The handle takes a printed logo.', 'Blade: 18 mm snap-off
Body: Metal
Lock: Yes
Length: 16 cm', '2.200', '0', 'assets/illustrations/banner-2b2b2e.svg'),
('ALG-262', 'work-gloves-leather', 'Work Gloves Leather', 'safety-gear-and-utility-tools', 'vantage-mark', 'Leather work gloves with a stitched palm.', 'The Work Gloves Leather are for heavy lifting and site work. The back takes a printed logo.', 'Material: Cow leather
Sizes: M to XL
Cuff: Safety
Colour: Tan', '3.500', '0', 'assets/illustrations/gift-d29a1a.svg'),
('ALG-263', 'cooling-neck-towel', 'Cooling Neck Towel', 'safety-gear-and-utility-tools', 'vantage-mark', 'A cooling towel that stays cold when wet.', 'The Cooling Neck Towel helps outdoor teams in hot weather. The towel is printed.', 'Material: Microfibre
Size: 100 x 30 cm
Cooling: Wet and wring
Print: One colour', '1.800', '0', 'assets/illustrations/roll-2c6bd1.svg'),
('ALG-264', 'led-safety-armband', 'LED Safety Armband', 'safety-gear-and-utility-tools', 'vantage-mark', 'A light armband that makes staff visible at night.', 'The LED Safety Armband suits marshals and runners. The band is printed.', 'Light: LED, 3 modes
Battery: 2 x CR2032
Length: 35 cm
Fixing: Velcro', '1.500', '1', 'assets/illustrations/roll-ee8a2b.svg'),
('ALG-265', 'multi-purpose-pliers-tool', 'Multi-purpose Pliers Tool', 'safety-gear-and-utility-tools', 'vantage-mark', 'A folding pliers tool with several attachments.', 'The Multi-purpose Pliers Tool is a gift for technicians and engineers. The handle is engraved.', 'Material: Stainless steel
Tools: 12
Sheath: Nylon
Weight: 250 g', '12.500', '0', 'assets/illustrations/key-b5bcc4.svg'),
('ALG-266', 'hand-cleaner-gel-pump', 'Hand Cleaner Gel Pump', 'safety-gear-and-utility-tools', 'vantage-mark', 'A heavy-duty hand cleaner for site teams.', 'The Hand Cleaner Gel Pump is stocked in workshops and vehicles. The bottle is labelled.', 'Capacity: 500 ml
Type: Gel with grit
Pump: Yes
Fragrance: Citrus', '2.500', '0', 'assets/illustrations/gift-d29a1a.svg'),
('ALG-267', 'engraved-leather-notebook', 'Engraved Leather Notebook', 'customized-gifts', 'alder-and-co', 'A leather notebook with a name engraved on the cover.', 'The Engraved Leather Notebook is a personal gift for new managers and staff. The cover is engraved with a name.', 'Material: Leather
Size: A5
Pages: 120 lined
Engraving: Name', '11.000', '0', 'assets/illustrations/book-2b2b2e.svg'),
('ALG-268', 'custom-name-pen', 'Custom Name Pen', 'customized-gifts', 'alder-and-co', 'A metal pen with a name laser engraved.', 'The Custom Name Pen makes a gift feel personal. The barrel is engraved.', 'Material: Metal
Ink: Blue
Engraving: Name
Length: 14 cm', '3.500', '0', 'assets/illustrations/pen-2b2b2e.svg'),
('ALG-269', 'personalised-photo-mug', 'Personalised Photo Mug', 'customized-gifts', 'alder-and-co', 'A ceramic mug printed with a photo or a design.', 'The Personalised Photo Mug suits birthdays and anniversaries. The mug is printed in full colour.', 'Material: Ceramic
Capacity: 330 ml
Print: Full colour wrap
Dishwasher safe: Yes', '3.800', '0', 'assets/illustrations/mug-cfccc4.svg'),
('ALG-270', 'custom-puzzle-gift', 'Custom Puzzle Gift', 'customized-gifts', 'alder-and-co', 'A jigsaw puzzle with a printed team photo.', 'The Custom Puzzle Gift is a team memory gift. The box carries a print.', 'Pieces: 252
Size: 30 x 20 cm
Material: Card
Box: Printed', '6.500', '0', 'assets/illustrations/gift-3a8a8a.svg'),
('ALG-271', 'engraved-wooden-keyring', 'Engraved Wooden Keyring', 'customized-gifts', 'alder-and-co', 'A wooden keyring with a name engraved.', 'The Engraved Wooden Keyring is a small personal gift. The wood is laser engraved.', 'Material: Bamboo
Size: 5 x 3 cm
Engraving: Name
Fixing: Split ring', '1.200', '1', 'assets/illustrations/key-3a8a8a.svg'),
('ALG-272', 'personalised-cutting-board', 'Personalised Cutting Board', 'customized-gifts', 'alder-and-co', 'A bamboo cutting board with an engraved name.', 'The Personalised Cutting Board makes a housewarming gift. The board is engraved on one side.', 'Material: Bamboo
Size: 30 x 20 cm
Engraving: Name
Handle: Hole', '8.500', '0', 'assets/illustrations/gift-3a8a8a.svg'),
('ALG-273', 'custom-calendar', 'Custom Calendar', 'customized-gifts', 'alder-and-co', 'A desk calendar printed with team photos.', 'The Custom Calendar is a year-end gift for teams. Each month carries a photo.', 'Pages: 12 months
Size: A5
Language: English and Arabic
Stand: Card', '5.500', '0', 'assets/illustrations/book-3a8a8a.svg'),
('ALG-274', 'photo-block-cube', 'Photo Block Cube', 'customized-gifts', 'alder-and-co', 'A clear cube with a printed photo.', 'The Photo Block Cube keeps a special moment on a desk. The photo is printed inside.', 'Material: Acrylic
Size: 8 x 8 x 8 cm
Print: Photo
Base: Plain', '7.500', '0', 'assets/illustrations/book-3a8a8a.svg'),
('ALG-275', 'personalised-phone-case', 'Personalised Phone Case', 'customized-gifts', 'alder-and-co', 'A phone case printed with a name or a photo.', 'The Personalised Phone Case is a gift for staff and friends. The back is printed.', 'Material: TPU
Fits: Common models
Finish: Glossy
Print: Full colour', '4.800', '0', 'assets/illustrations/device-3a8a8a.svg'),
('ALG-276', 'embroidered-towel', 'Embroidered Towel', 'customized-gifts', 'alder-and-co', 'A cotton towel with a name embroidered.', 'The Embroidered Towel is a gift for gyms and weddings. The corner is embroidered.', 'Material: Cotton
Size: 50 x 100 cm
Weight: 400 gsm
Embroidery: Name', '7.000', '0', 'assets/illustrations/roll-cfccc4.svg'),
('ALG-277', 'engraved-metal-bookmark', 'Engraved Metal Bookmark', 'customized-gifts', 'alder-and-co', 'A metal bookmark with a name engraved.', 'The Engraved Metal Bookmark is a small gift for readers. The bookmark is laser engraved.', 'Material: Brass
Size: 12 x 3 cm
Finish: Gold
Engraving: Name', '2.500', '0', 'assets/illustrations/book-d4a72c.svg'),
('ALG-278', 'personalised-tote-bag', 'Personalised Tote Bag', 'customized-gifts', 'alder-and-co', 'A cotton tote bag printed with a name or a design.', 'The Personalised Tote Bag suits gifts and events. The bag is printed in full colour.', 'Material: Cotton canvas
Size: 38 x 42 cm
Handles: Long
Print: Full colour', '3.200', '1', 'assets/illustrations/bag-d2b48c.svg'),
('ALG-279', 'custom-chocolate-box', 'Custom Chocolate Box', 'customized-gifts', 'alder-and-co', 'A box of chocolates with a custom wrapper.', 'The Custom Chocolate Box is a sweet personal gift. The wrapper is printed with a message.', 'Pieces: 12 pieces
Box: Printed
Weight: 0.2 kg
Message: Custom', '9.500', '0', 'assets/illustrations/gift-3a8a8a.svg'),
('ALG-280', 'engraved-whisky-glass', 'Engraved Whisky Glass', 'customized-gifts', 'alder-and-co', 'A crystal tumbler engraved with a name or a logo.', 'The Engraved Whisky Glass is a classic gift for executives. The glass is engraved.', 'Material: Crystal glass
Capacity: 300 ml
Engraving: Name
Box: Gift', '8.000', '0', 'assets/illustrations/mug-3a8a8a.svg'),
('ALG-281', 'personalised-cushion', 'Personalised Cushion', 'customized-gifts', 'alder-and-co', 'A soft cushion with a printed photo or text.', 'The Personalised Cushion is a warm gift for staff and friends. The cover is printed.', 'Material: Polyester
Size: 40 x 40 cm
Cover: Removable
Print: Full colour', '6.800', '0', 'assets/illustrations/roll-cfccc4.svg'),
('ALG-282', 'custom-playing-cards', 'Custom Playing Cards', 'customized-gifts', 'alder-and-co', 'A deck of cards with a custom back design.', 'The Custom Playing Cards is a fun gift for team events. The back is printed.', 'Cards: 54
Size: Standard
Box: Printed
Finish: Gloss', '4.500', '0', 'assets/illustrations/book-d4a72c.svg'),
('ALG-283', 'engraved-cufflinks', 'Engraved Cufflinks', 'customized-gifts', 'alder-and-co', 'Metal cufflinks engraved with initials.', 'The Engraved Cufflinks is a gift for formal events. The cufflinks come in a box.', 'Material: Stainless steel
Engraving: Initials
Box: Gift
Size: 1.5 cm', '9.000', '0', 'assets/illustrations/wallet-b5bcc4.svg'),
('ALG-284', 'custom-neon-style-desk-sign', 'Custom Neon Style Desk Sign', 'customized-gifts', 'alder-and-co', 'A light sign that shows a name or a short word.', 'The Custom Neon Style Desk Sign is a modern gift for offices and cafes. The text is set by the order.', 'Light: LED
Power: USB
Size: 30 cm
Text: Custom up to 12 characters', '18.000', '0', 'assets/illustrations/banner-cfccc4.svg'),
('ALG-285', 'yoga-mat', 'Yoga Mat', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A non-slip yoga mat with a carry strap.', 'The Yoga Mat suits wellness days and fitness gifts. The corner takes a printed logo.', 'Material: TPE
Size: 183 x 61 cm
Thickness: 6 mm
Strap: Included', '9.000', '1', 'assets/illustrations/roll-7a4bb8.svg'),
('ALG-286', 'resistance-bands-set', 'Resistance Bands Set', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A set of five bands in different strengths.', 'The Resistance Bands Set is a home workout gift. The pouch takes a printed logo.', 'Pieces: 5 bands plus pouch
Material: Latex
Strengths: Light to extra heavy
Pouch: Mesh', '5.500', '0', 'assets/illustrations/roll-5aa6c8.svg'),
('ALG-287', 'skipping-rope', 'Skipping Rope', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A speed rope with a ball bearing handle.', 'The Skipping Rope is a cardio gift for staff and teams. The handle takes a printed logo.', 'Length: 280 cm adjustable
Handle: Aluminium
Cable: Steel
Bearing: Yes', '2.800', '0', 'assets/illustrations/roll-2b2b2e.svg'),
('ALG-288', 'running-armband', 'Running Armband', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A phone armband for running.', 'The Running Armband suits runners and gym staff. The band takes a printed logo.', 'Material: Neoprene
Fits: Phones up to 6.7 inch
Strap: Adjustable
Key pocket: Yes', '3.200', '0', 'assets/illustrations/roll-2b2b2e.svg'),
('ALG-289', 'sports-water-bottle-with-handle', 'Sports Water Bottle with Handle', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A big sports bottle with a carry handle.', 'The Sports Water Bottle with Handle suits gym and site teams. The side takes a printed logo.', 'Capacity: 1,000 ml
Material: BPA-free plastic
Cap: Flip
Handle: Yes', '3.800', '0', 'assets/illustrations/bottle-2c6bd1.svg'),
('ALG-290', 'cooling-towel', 'Cooling Towel', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A cooling towel for gym and outdoor use.', 'The Cooling Towel is a staple at fun runs and gyms. The towel is printed with a logo.', 'Material: Microfibre
Size: 30 x 100 cm
Cooling: Wet and wring
Pouch: Included', '2.200', '0', 'assets/illustrations/roll-2c6bd1.svg'),
('ALG-291', 'foam-roller', 'Foam Roller', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A firm foam roller for recovery.', 'The Foam Roller supports wellness challenges. The surface takes a printed logo.', 'Material: EVA foam
Size: 33 x 14 cm
Density: Firm
Weight: 400 g', '7.500', '0', 'assets/illustrations/roll-2b2b2e.svg'),
('ALG-292', 'sports-duffel-bag', 'Sports Duffel Bag', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A gym duffel with a shoe pocket.', 'The Sports Duffel Bag is a gift for teams and athletes. The side takes a printed logo.', 'Material: Polyester
Capacity: 35 litres
Pocket: Shoe
Strap: Adjustable', '9.500', '1', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-293', 'hand-grip-strengthener', 'Hand Grip Strengthener', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A hand grip trainer with an adjustable strength.', 'The Hand Grip Strengthener is a small gift for fitness teams. The handle is printed.', 'Material: Metal and foam
Strength: 5 to 60 kg
Counter: Yes
Weight: 150 g', '2.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-294', 'gym-towel-set', 'Gym Towel Set', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'Two soft towels in different sizes.', 'The Gym Towel Set is a gift for gyms and clubs. The towel is embroidered.', 'Material: Cotton
Pieces: 2
Sizes: 30 x 50 and 50 x 100 cm
Embroidery: Logo', '6.000', '0', 'assets/illustrations/roll-8a9096.svg'),
('ALG-295', 'sports-headband', 'Sports Headband', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A stretchy headband that wicks sweat.', 'The Sports Headband suits runs and training. The band is printed.', 'Material: Polyester and elastane
Width: 8 cm
Fit: One size
Print: One colour', '1.200', '0', 'assets/illustrations/roll-2b2b2e.svg'),
('ALG-296', 'insulated-gym-bottle-750ml', 'Insulated Gym Bottle 750ml', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A steel bottle that keeps drinks cold for a day.', 'The Insulated Gym Bottle 750ml is for gym and travel. The body takes engraving.', 'Material: Stainless steel
Capacity: 750 ml
Keeps cold: 24 hours
Cap: Wide mouth', '6.500', '0', 'assets/illustrations/bottle-2b2b2e.svg'),
('ALG-297', 'pedometer-watch', 'Pedometer Watch', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A simple step counter with a clip.', 'The Pedometer Watch supports step challenges at work. The back takes a printed logo.', 'Display: LCD
Battery: Replaceable
Functions: Steps, distance, calories
Clip: Yes', '3.500', '0', 'assets/illustrations/device-cfccc4.svg'),
('ALG-298', 'basketball', 'Basketball', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A branded rubber basketball in size 7.', 'The Basketball is a team sports gift. The panels take a printed logo.', 'Size: 7
Material: Rubber
Use: Indoor and outdoor
Print: Logo', '6.500', '0', 'assets/illustrations/ball-ee8a2b.svg'),
('ALG-299', 'football', 'Football', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A size 5 football with a printed logo.', 'The Football suits tournaments and community events. The panels are printed.', 'Size: 5
Material: PVC
Panels: 32
Use: Outdoor', '5.500', '1', 'assets/illustrations/ball-cfccc4.svg'),
('ALG-300', 'beach-towel', 'Beach Towel', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A large cotton beach towel.', 'The Beach Towel is a summer gift for events. The towel is printed in full colour.', 'Material: Cotton
Size: 70 x 140 cm
Weight: 380 gsm
Print: Full colour', '6.000', '0', 'assets/illustrations/roll-2c6bd1.svg'),
('ALG-301', 'walking-backpack-15l', 'Walking Backpack 15L', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'A small hiking pack with a chest strap.', 'The Walking Backpack 15L suits staff outings and walking events. The front is printed.', 'Material: Ripstop polyester
Capacity: 15 litres
Features: Chest strap, side pockets
Weight: 350 g', '8.500', '0', 'assets/illustrations/bag-2b2b2e.svg'),
('ALG-302', 'badminton-racket-pair', 'Badminton Racket Pair', 'active-lifestyle-and-sports-gear', 'pebble-and-pine', 'Two badminton rackets with a shuttlecock tube.', 'The Badminton Racket Pair is a gift for team building. The cover is printed.', 'Pieces: 2 rackets, 3 shuttles
Material: Aluminium
Cover: Zip
Weight: 100 g', '10.500', '0', 'assets/illustrations/gift-2b2b2e.svg'),
('ALG-303', 'mineral-water-330ml-case', 'Mineral Water 330ml Case', 'custom-bottled-water', 'alder-and-co', 'A case of small labelled water bottles for meetings.', 'The Mineral Water 330ml Case is perfect for boardrooms and conferences. The label carries the company logo.', 'Bottle: 330 ml PET
Pack: 24
Label: Custom full colour
Source: Natural spring', '5.500', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-304', 'mineral-water-500ml-case', 'Mineral Water 500ml Case', 'custom-bottled-water', 'alder-and-co', 'A case of labelled 500 ml water bottles.', 'The Mineral Water 500ml Case is a standard event and office water. The label is printed in full colour.', 'Bottle: 500 ml PET
Pack: 24
Label: Custom full colour
Source: Natural spring', '6.200', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-305', 'mineral-water-1-5l-case', 'Mineral Water 1.5L Case', 'custom-bottled-water', 'alder-and-co', 'A case of large labelled bottles for offices.', 'The Mineral Water 1.5L Case suits site teams and meeting rooms. The label carries a logo.', 'Bottle: 1.5 litres PET
Pack: 12
Label: Custom
Source: Natural spring', '5.800', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-306', 'glass-bottle-water-case', 'Glass Bottle Water Case', 'custom-bottled-water', 'alder-and-co', 'Premium glass water bottles with a branded label.', 'The Glass Bottle Water Case is for fine dining and executive events. The label is printed in full colour.', 'Bottle: 330 ml glass
Pack: 24
Cap: Crown
Label: Custom', '14.500', '1', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-307', 'alkaline-water-case', 'Alkaline Water Case', 'custom-bottled-water', 'alder-and-co', 'A case of labelled alkaline water.', 'The Alkaline Water Case suits wellness events. The label is printed.', 'Bottle: 500 ml PET
pH: 8 or higher
Pack: 24
Label: Custom', '9.500', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-308', 'kids-water-case-200ml', 'Kids Water Case 200ml', 'custom-bottled-water', 'alder-and-co', 'A case of small bottles with a sports cap.', 'The Kids Water Case 200ml is for school events and family days. The label has a fun design.', 'Bottle: 200 ml
Pack: 24
Cap: Sports
Label: Custom', '5.200', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-309', 'sparkling-water-330ml-case', 'Sparkling Water 330ml Case', 'custom-bottled-water', 'alder-and-co', 'Sparkling water in small bottles with a custom label.', 'The Sparkling Water 330ml Case is a hospitality choice for meetings. The label carries a logo.', 'Bottle: 330 ml
Type: Sparkling
Pack: 24
Label: Custom', '7.500', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-310', 'flavoured-water-case-lemon', 'Flavoured Water Case Lemon', 'custom-bottled-water', 'alder-and-co', 'A case of lightly flavoured water with lemon.', 'The Flavoured Water Case Lemon is a refreshing event drink. The label is printed.', 'Bottle: 500 ml
Flavour: Lemon
Sugar: None
Pack: 12', '7.000', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-311', 'wedding-water-bottles', 'Wedding Water Bottles', 'custom-bottled-water', 'alder-and-co', 'Slim bottles with a custom wedding label.', 'The Wedding Water Bottles is a keepsake for wedding guests. The label carries names and the date.', 'Bottle: 330 ml
Pack: 24
Label: Wedding custom
Cap: Silver', '7.500', '0', 'assets/illustrations/bottle-d4a72c.svg'),
('ALG-312', 'water-dispenser-bottle-19l', 'Water Dispenser Bottle 19L', 'custom-bottled-water', 'alder-and-co', 'A refill bottle for water coolers with a branded label.', 'The Water Dispenser Bottle 19L serves offices and sites. The label carries the company logo.', 'Bottle: 19 litres
Pack: 1
Cap: Snap
Return: Refill programme', '2.800', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-313', 'cup-water-pack', 'Cup Water Pack', 'custom-bottled-water', 'alder-and-co', 'Small sealed water cups with a printed lid.', 'The Cup Water Pack suits sports days and queues. The lid carries a logo.', 'Cup: 200 ml
Pack: 48
Lid: Foil printed
Source: Natural spring', '6.500', '1', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-314', 'hospitality-water-tray', 'Hospitality Water Tray', 'custom-bottled-water', 'alder-and-co', 'A tray of labelled 250 ml bottles for rooms.', 'The Hospitality Water Tray suits hotel and meeting room use. The label is printed.', 'Bottle: 250 ml
Pack: 12 on tray
Label: Custom
Use: Meeting rooms', '5.000', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-315', 'corporate-gift-water-box', 'Corporate Gift Water Box', 'custom-bottled-water', 'alder-and-co', 'A gift box with four labelled bottles.', 'The Corporate Gift Water Box is a simple client gift. The box carries a printed sleeve.', 'Contents: 4 x 500 ml
Box: Printed
Label: Custom
Weight: 2.2 kg', '6.500', '0', 'assets/illustrations/gift-2f6fa0.svg'),
('ALG-316', 'mini-water-bottle-favour', 'Mini Water Bottle Favour', 'custom-bottled-water', 'alder-and-co', 'A tiny 100 ml water bottle with a custom label.', 'The Mini Water Bottle Favour is a party and wedding favour. The label is printed.', 'Bottle: 100 ml
Pack: 48
Cap: Screw
Label: Custom', '7.800', '0', 'assets/illustrations/gift-d4a72c.svg'),
('ALG-317', 'eid-water-gift-case', 'Eid Water Gift Case', 'custom-bottled-water', 'alder-and-co', 'A case of labelled water with an Eid design.', 'The Eid Water Gift Case suits Eid gifts and gatherings. The label has a custom message.', 'Bottle: 330 ml
Pack: 24
Label: Eid greeting
Season: Eid', '7.200', '0', 'assets/illustrations/gift-d4a72c.svg'),
('ALG-318', 'national-day-water-case', 'National Day Water Case', 'custom-bottled-water', 'alder-and-co', 'A case of labelled water with national colours.', 'The National Day Water Case marks National Day events. The label is printed in red and white.', 'Bottle: 330 ml
Pack: 24
Label: National colours
Season: National Day', '6.800', '0', 'assets/illustrations/bottle-c8372d.svg'),
('ALG-319', 'premium-water-with-cap-seal', 'Premium Water with Cap Seal', 'custom-bottled-water', 'alder-and-co', 'A premium bottle with a branded cap seal.', 'The Premium Water with Cap Seal suits VIP rooms and award nights. The label and seal are printed.', 'Bottle: 500 ml glass look
Pack: 12
Seal: Branded
Label: Custom', '12.000', '0', 'assets/illustrations/bottle-2f6fa0.svg'),
('ALG-320', 'sports-water-750ml-sport-cap', 'Sports Water 750ml Sport Cap', 'custom-bottled-water', 'alder-and-co', 'A case of 750 ml bottles with a sport cap.', 'The Sports Water 750ml Sport Cap is for gyms and marathons. The label is printed.', 'Bottle: 750 ml
Pack: 12
Cap: Sport
Label: Custom', '6.800', '1', 'assets/illustrations/bottle-2f6fa0.svg');

INSERT INTO products (sku,slug,name,category_id,brand_id,short_description,description,specifications,price,is_new,is_active)
SELECT i.sku,i.slug,i.name,c.id,b.id,i.summary,i.description,i.specifications,i.price,i.is_new,1
FROM incoming_products i
JOIN categories c ON c.slug=i.category_slug JOIN brands b ON b.slug=i.brand_slug
LEFT JOIN products p ON p.sku=i.sku
WHERE p.id IS NULL ORDER BY i.sku DESC;

INSERT INTO product_images(product_id,image_path,alt_text,sort_order,is_primary)
SELECT p.id,i.image_path,i.name,0,1 FROM incoming_products i
JOIN products p ON p.sku=i.sku AND p.slug=i.slug
WHERE NOT EXISTS (SELECT 1 FROM product_images m WHERE m.product_id=p.id);

DROP TEMPORARY TABLE IF EXISTS incoming_options;
CREATE TEMPORARY TABLE incoming_options (sku VARCHAR(64), label VARCHAR(80), value VARCHAR(80), position INT)
ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO incoming_options VALUES
('ALG-041', 'Colour', 'Natural', '0'),
('ALG-041', 'Colour', 'Charcoal', '1'),
('ALG-042', 'Colour', 'Black', '2'),
('ALG-042', 'Colour', 'Navy', '3'),
('ALG-042', 'Colour', 'Olive', '4'),
('ALG-043', 'Colour', 'Sand', '5'),
('ALG-043', 'Colour', 'Sage', '6'),
('ALG-043', 'Colour', 'Grey', '7'),
('ALG-044', 'Cover', 'Wildflower', '8'),
('ALG-044', 'Cover', 'Herb', '9'),
('ALG-045', 'Colour', 'Natural', '10'),
('ALG-045', 'Colour', 'Kraft', '11'),
('ALG-046', 'Colour', 'Green', '12'),
('ALG-046', 'Colour', 'Black', '13'),
('ALG-047', 'Colour', 'Natural', '14'),
('ALG-047', 'Colour', 'Navy', '15'),
('ALG-047', 'Colour', 'Terracotta', '16'),
('ALG-048', 'Finish', 'Natural', '17'),
('ALG-048', 'Finish', 'Dark', '18'),
('ALG-049', 'Colour', 'Cream', '19'),
('ALG-049', 'Colour', 'Sage', '20'),
('ALG-049', 'Colour', 'Charcoal', '21'),
('ALG-050', 'Colour', 'Silver', '22'),
('ALG-050', 'Colour', 'Forest', '23'),
('ALG-050', 'Colour', 'Navy', '24'),
('ALG-051', 'Finish', 'Natural', '25'),
('ALG-052', 'Colour', 'Natural', '26'),
('ALG-052', 'Colour', 'Black Trim', '27'),
('ALG-053', 'Seeds', 'Herbs', '28'),
('ALG-053', 'Seeds', 'Wildflowers', '29'),
('ALG-054', 'Theme', 'Plain', '30'),
('ALG-054', 'Theme', 'Botanical', '31'),
('ALG-055', 'Colour', 'Natural', '32'),
('ALG-055', 'Colour', 'Green', '33'),
('ALG-056', 'Colour', 'Black', '34'),
('ALG-056', 'Colour', 'Sand', '35'),
('ALG-056', 'Colour', 'Sage', '36'),
('ALG-057', 'Colour', 'Natural', '37'),
('ALG-057', 'Colour', 'Stone', '38'),
('ALG-058', 'Colour', 'Black', '39'),
('ALG-058', 'Colour', 'White', '40'),
('ALG-059', 'Colour', 'Black', '41'),
('ALG-059', 'Colour', 'Silver', '42'),
('ALG-060', 'Colour', 'Black', '43'),
('ALG-060', 'Colour', 'Silver', '44'),
('ALG-061', 'Colour', 'Black', '45'),
('ALG-061', 'Colour', 'Grey', '46'),
('ALG-062', 'Colour', 'White', '47'),
('ALG-062', 'Colour', 'Black', '48'),
('ALG-063', 'Colour', 'Black', '49'),
('ALG-063', 'Colour', 'Silver', '50'),
('ALG-064', 'Colour', 'Black', '51'),
('ALG-064', 'Colour', 'White', '52'),
('ALG-065', 'Colour', 'Silver', '53'),
('ALG-065', 'Colour', 'Space Grey', '54'),
('ALG-066', 'Colour', 'White', '55'),
('ALG-066', 'Colour', 'Black', '56'),
('ALG-067', 'Strap', 'Black', '57'),
('ALG-067', 'Strap', 'Blue', '58'),
('ALG-068', 'Colour', 'Black', '59'),
('ALG-069', 'Colour', 'Black', '60'),
('ALG-069', 'Colour', 'White', '61'),
('ALG-070', 'Colour', 'Black', '62'),
('ALG-070', 'Colour', 'Grey', '63'),
('ALG-071', 'Colour', 'Silver', '64'),
('ALG-071', 'Colour', 'Space Grey', '65'),
('ALG-072', 'Colour', 'Black', '66'),
('ALG-072', 'Colour', 'Blue', '67'),
('ALG-073', 'Colour', 'Black', '68'),
('ALG-073', 'Colour', 'White', '69'),
('ALG-074', 'Colour', 'Black', '70'),
('ALG-074', 'Colour', 'White', '71'),
('ALG-074', 'Colour', 'Navy', '72'),
('ALG-075', 'Colour', 'Clear', '73'),
('ALG-075', 'Colour', 'Green', '74'),
('ALG-076', 'Colour', 'White', '75'),
('ALG-076', 'Colour', 'Blue', '76'),
('ALG-076', 'Colour', 'Red', '77'),
('ALG-077', 'Colour', 'Silver', '78'),
('ALG-078', 'Colour', 'White', '79'),
('ALG-078', 'Colour', 'Black', '80'),
('ALG-079', 'Colour', 'White', '81'),
('ALG-079', 'Colour', 'Grey', '82'),
('ALG-079', 'Colour', 'Blue', '83'),
('ALG-080', 'Colour', 'Black', '84'),
('ALG-080', 'Colour', 'Blue', '85'),
('ALG-080', 'Colour', 'Green', '86'),
('ALG-081', 'Style', 'Clear', '87'),
('ALG-082', 'Colour', 'White', '88'),
('ALG-082', 'Colour', 'Sage', '89'),
('ALG-083', 'Colour', 'Clear', '90'),
('ALG-084', 'Colour', 'Black', '91'),
('ALG-084', 'Colour', 'Blue', '92'),
('ALG-084', 'Colour', 'Green', '93'),
('ALG-085', 'Colour', 'Silver', '94'),
('ALG-085', 'Colour', 'Black', '95'),
('ALG-086', 'Finish', 'Natural', '96'),
('ALG-086', 'Finish', 'Dark', '97'),
('ALG-087', 'Colour', 'Blue', '98'),
('ALG-087', 'Colour', 'Pink', '99'),
('ALG-087', 'Colour', 'Green', '100'),
('ALG-088', 'Colour', 'White', '101'),
('ALG-088', 'Colour', 'Black', '102'),
('ALG-089', 'Colour', 'Silver', '103'),
('ALG-089', 'Colour', 'Rose Gold', '104'),
('ALG-089', 'Colour', 'Black', '105'),
('ALG-090', 'Colour', 'Black', '106'),
('ALG-090', 'Colour', 'Navy', '107'),
('ALG-090', 'Colour', 'Burgundy', '108'),
('ALG-091', 'Colour', 'Silver', '109'),
('ALG-091', 'Colour', 'Black', '110'),
('ALG-091', 'Colour', 'Blue', '111'),
('ALG-092', 'Colour', 'Mixed', '112'),
('ALG-093', 'Colour', 'Black', '113'),
('ALG-093', 'Colour', 'White', '114'),
('ALG-094', 'Colour', 'Natural', '115'),
('ALG-094', 'Colour', 'Black', '116'),
('ALG-095', 'Colour', 'Black and Gold', '117'),
('ALG-095', 'Colour', 'Silver and Blue', '118'),
('ALG-096', 'Colour', 'Black', '119'),
('ALG-096', 'Colour', 'Brown', '120'),
('ALG-097', 'Colour', 'Black', '121'),
('ALG-097', 'Colour', 'Grey', '122'),
('ALG-098', 'Colour', 'Black', '123'),
('ALG-098', 'Colour', 'Blue', '124'),
('ALG-099', 'Colour', 'Silver', '125'),
('ALG-099', 'Colour', 'Black', '126'),
('ALG-099', 'Colour', 'Rose Gold', '127'),
('ALG-100', 'Colour', 'Black', '128'),
('ALG-100', 'Colour', 'Blue', '129'),
('ALG-100', 'Colour', 'Silver', '130'),
('ALG-101', 'Colour', 'Pastel', '131'),
('ALG-102', 'Colour', 'Black', '132'),
('ALG-102', 'Colour', 'Navy', '133'),
('ALG-102', 'Colour', 'Brown', '134'),
('ALG-103', 'Finish', 'Silver', '135'),
('ALG-103', 'Finish', 'Gold', '136'),
('ALG-104', 'Colour', 'Black', '137'),
('ALG-104', 'Colour', 'White', '138'),
('ALG-105', 'Colour', 'Silver', '139'),
('ALG-105', 'Colour', 'Black', '140'),
('ALG-106', 'Colour', 'Black', '141'),
('ALG-106', 'Colour', 'Brown', '142'),
('ALG-107', 'Layout', 'Weekly', '143'),
('ALG-107', 'Layout', 'Monthly', '144'),
('ALG-108', 'Colour', 'White', '145'),
('ALG-108', 'Colour', 'Navy', '146'),
('ALG-108', 'Colour', 'Black', '147'),
('ALG-108', 'Colour', 'Grey', '148'),
('ALG-108', 'Size', 'S', '149'),
('ALG-108', 'Size', 'M', '150'),
('ALG-108', 'Size', 'L', '151'),
('ALG-108', 'Size', 'XL', '152'),
('ALG-108', 'Size', 'XXL', '153'),
('ALG-109', 'Colour', 'White', '154'),
('ALG-109', 'Colour', 'Black', '155'),
('ALG-109', 'Colour', 'Navy', '156'),
('ALG-109', 'Colour', 'Red', '157'),
('ALG-109', 'Size', 'S', '158'),
('ALG-109', 'Size', 'M', '159'),
('ALG-109', 'Size', 'L', '160'),
('ALG-109', 'Size', 'XL', '161'),
('ALG-109', 'Size', 'XXL', '162'),
('ALG-110', 'Colour', 'Black', '163'),
('ALG-110', 'Colour', 'Grey', '164'),
('ALG-110', 'Colour', 'Navy', '165'),
('ALG-110', 'Size', 'S', '166'),
('ALG-110', 'Size', 'M', '167'),
('ALG-110', 'Size', 'L', '168'),
('ALG-110', 'Size', 'XL', '169'),
('ALG-110', 'Size', 'XXL', '170'),
('ALG-111', 'Colour', 'Navy', '171'),
('ALG-111', 'Colour', 'Black', '172'),
('ALG-111', 'Colour', 'Grey', '173'),
('ALG-111', 'Size', 'S', '174'),
('ALG-111', 'Size', 'M', '175'),
('ALG-111', 'Size', 'L', '176'),
('ALG-111', 'Size', 'XL', '177'),
('ALG-111', 'Size', 'XXL', '178'),
('ALG-112', 'Colour', 'White', '179'),
('ALG-112', 'Colour', 'Black', '180'),
('ALG-112', 'Colour', 'Navy', '181'),
('ALG-112', 'Colour', 'Red', '182'),
('ALG-113', 'Colour', 'Beige', '183'),
('ALG-113', 'Colour', 'Black', '184'),
('ALG-113', 'Colour', 'Navy', '185'),
('ALG-114', 'Colour', 'Black', '186'),
('ALG-114', 'Colour', 'Grey', '187'),
('ALG-114', 'Colour', 'Navy', '188'),
('ALG-115', 'Colour', 'Black', '189'),
('ALG-115', 'Colour', 'Navy', '190'),
('ALG-115', 'Size', 'S', '191'),
('ALG-115', 'Size', 'M', '192'),
('ALG-115', 'Size', 'L', '193'),
('ALG-115', 'Size', 'XL', '194'),
('ALG-115', 'Size', 'XXL', '195'),
('ALG-116', 'Colour', 'Black', '196'),
('ALG-116', 'Colour', 'Navy', '197'),
('ALG-116', 'Size', 'S', '198'),
('ALG-116', 'Size', 'M', '199'),
('ALG-116', 'Size', 'L', '200'),
('ALG-116', 'Size', 'XL', '201'),
('ALG-116', 'Size', 'XXL', '202'),
('ALG-117', 'Colour', 'White', '203'),
('ALG-117', 'Colour', 'Light Blue', '204'),
('ALG-117', 'Size', 'S', '205'),
('ALG-117', 'Size', 'M', '206'),
('ALG-117', 'Size', 'L', '207'),
('ALG-117', 'Size', 'XL', '208'),
('ALG-117', 'Size', 'XXL', '209'),
('ALG-118', 'Colour', 'Blue', '210'),
('ALG-118', 'Colour', 'Black', '211'),
('ALG-118', 'Colour', 'Red', '212'),
('ALG-118', 'Colour', 'White', '213'),
('ALG-118', 'Size', 'S', '214'),
('ALG-118', 'Size', 'M', '215'),
('ALG-118', 'Size', 'L', '216'),
('ALG-118', 'Size', 'XL', '217'),
('ALG-118', 'Size', 'XXL', '218'),
('ALG-119', 'Colour', 'White', '219'),
('ALG-119', 'Colour', 'Blue', '220'),
('ALG-119', 'Colour', 'Yellow', '221'),
('ALG-119', 'Size', '4Y', '222'),
('ALG-119', 'Size', '6Y', '223'),
('ALG-119', 'Size', '8Y', '224'),
('ALG-119', 'Size', '10Y', '225'),
('ALG-120', 'Colour', 'Black', '226'),
('ALG-120', 'Colour', 'Navy', '227'),
('ALG-120', 'Colour', 'Khaki', '228'),
('ALG-121', 'Colour', 'Grey', '229'),
('ALG-121', 'Colour', 'Navy', '230'),
('ALG-121', 'Colour', 'Burgundy', '231'),
('ALG-122', 'Colour', 'White', '232'),
('ALG-122', 'Colour', 'Black', '233'),
('ALG-122', 'Colour', 'Navy', '234'),
('ALG-123', 'Colour', 'Clear', '235'),
('ALG-123', 'Colour', 'Blue', '236'),
('ALG-123', 'Colour', 'Yellow', '237'),
('ALG-124', 'Colour', 'Yellow', '238'),
('ALG-124', 'Colour', 'Orange', '239'),
('ALG-124', 'Size', 'S', '240'),
('ALG-124', 'Size', 'M', '241'),
('ALG-124', 'Size', 'L', '242'),
('ALG-124', 'Size', 'XL', '243'),
('ALG-124', 'Size', 'XXL', '244'),
('ALG-125', 'Shape', 'Straight', '245'),
('ALG-125', 'Shape', 'Curved', '246'),
('ALG-126', 'Size', '85 x 200 cm', '247'),
('ALG-126', 'Size', '100 x 200 cm', '248'),
('ALG-127', 'Size', '2.8 m', '249'),
('ALG-127', 'Size', '3.4 m', '250'),
('ALG-127', 'Size', '4.5 m', '251'),
('ALG-128', 'Cover', 'Straight', '252'),
('ALG-128', 'Cover', 'Curved', '253'),
('ALG-129', 'Pockets', '4', '254'),
('ALG-129', 'Pockets', '6', '255'),
('ALG-130', 'Colour', 'Black', '256'),
('ALG-130', 'Colour', 'Blue', '257'),
('ALG-130', 'Colour', 'Red', '258'),
('ALG-131', 'Colour', 'Black', '259'),
('ALG-131', 'Colour', 'White', '260'),
('ALG-131', 'Colour', 'Blue', '261'),
('ALG-132', 'Colour', 'Navy', '262'),
('ALG-132', 'Colour', 'Red', '263'),
('ALG-132', 'Colour', 'Black', '264'),
('ALG-132', 'Colour', 'Green', '265'),
('ALG-133', 'Finish', 'Silver', '266'),
('ALG-133', 'Finish', 'Gold', '267'),
('ALG-134', 'Colour', 'Navy', '268'),
('ALG-134', 'Colour', 'White', '269'),
('ALG-135', 'Format', 'A4', '270'),
('ALG-135', 'Format', 'A5', '271'),
('ALG-136', 'Colour', 'Yellow', '272'),
('ALG-136', 'Colour', 'Blue', '273'),
('ALG-136', 'Colour', 'Red', '274'),
('ALG-136', 'Colour', 'Green', '275'),
('ALG-137', 'Size', 'A2', '276'),
('ALG-137', 'Size', 'A1', '277'),
('ALG-138', 'Size', '100 x 100 cm', '278'),
('ALG-138', 'Size', '150 x 100 cm', '279'),
('ALG-139', 'Colour', 'Black', '280'),
('ALG-139', 'Colour', 'White', '281'),
('ALG-139', 'Colour', 'Blue', '282'),
('ALG-140', 'Theme', 'Plain', '283'),
('ALG-140', 'Theme', 'Floral', '284'),
('ALG-141', 'Size', 'Standard', '285'),
('ALG-141', 'Size', 'Large', '286'),
('ALG-142', 'Size', '120 x 200 cm', '287'),
('ALG-142', 'Size', '150 x 200 cm', '288'),
('ALG-143', 'Theme', 'Classic', '289'),
('ALG-143', 'Theme', 'Eid', '290'),
('ALG-144', 'Theme', 'Active', '291'),
('ALG-144', 'Theme', 'Calm', '292'),
('ALG-145', 'Colour', 'Black', '293'),
('ALG-145', 'Colour', 'White', '294'),
('ALG-146', 'Colour', 'Black', '295'),
('ALG-146', 'Colour', 'Navy', '296'),
('ALG-147', 'Theme', 'Gold', '297'),
('ALG-147', 'Theme', 'Blue', '298'),
('ALG-148', 'Theme', 'Gold', '299'),
('ALG-148', 'Theme', 'Green', '300'),
('ALG-149', 'Colour', 'Navy', '301'),
('ALG-149', 'Colour', 'Grey', '302'),
('ALG-150', 'Colour', 'Black', '303'),
('ALG-150', 'Colour', 'Navy', '304'),
('ALG-150', 'Colour', 'Burgundy', '305'),
('ALG-151', 'Colour', 'White', '306'),
('ALG-151', 'Colour', 'Black', '307'),
('ALG-152', 'Theme', 'Classic', '308'),
('ALG-152', 'Theme', 'Floral', '309'),
('ALG-153', 'Colour', 'Blue', '310'),
('ALG-153', 'Colour', 'Pink', '311'),
('ALG-153', 'Colour', 'Neutral', '312'),
('ALG-154', 'Colour', 'Black', '313'),
('ALG-154', 'Colour', 'Navy', '314'),
('ALG-155', 'Colour', 'Navy', '315'),
('ALG-155', 'Colour', 'Green', '316'),
('ALG-156', 'Colour', 'Black', '317'),
('ALG-156', 'Colour', 'Blue', '318'),
('ALG-157', 'Colour', 'Black', '319'),
('ALG-157', 'Colour', 'Navy', '320'),
('ALG-158', 'Colour', 'Black', '321'),
('ALG-158', 'Colour', 'Silver', '322'),
('ALG-159', 'Colour', 'Black', '323'),
('ALG-159', 'Colour', 'Brown', '324'),
('ALG-160', 'Size', '20 cm', '325'),
('ALG-160', 'Size', '25 cm', '326'),
('ALG-161', 'Size', '25 cm', '327'),
('ALG-161', 'Size', '30 cm', '328'),
('ALG-162', 'Size', '20 x 25 cm', '329'),
('ALG-162', 'Size', '25 x 30 cm', '330'),
('ALG-163', 'Size', '6 cm', '331'),
('ALG-163', 'Size', '8 cm', '332'),
('ALG-163', 'Size', '10 cm', '333'),
('ALG-164', 'Finish', 'Gold', '334'),
('ALG-164', 'Finish', 'Silver', '335'),
('ALG-164', 'Finish', 'Bronze', '336'),
('ALG-165', 'Size', '20 cm', '337'),
('ALG-165', 'Size', '25 cm', '338'),
('ALG-165', 'Size', '30 cm', '339'),
('ALG-166', 'Finish', 'Walnut', '340'),
('ALG-166', 'Finish', 'Black', '341'),
('ALG-167', 'Size', '12 cm', '342'),
('ALG-167', 'Size', '16 cm', '343'),
('ALG-168', 'Size', '15 x 20 cm', '344'),
('ALG-168', 'Size', '20 x 25 cm', '345'),
('ALG-169', 'Finish', 'Gold', '346'),
('ALG-169', 'Finish', 'Silver and Bronze', '347'),
('ALG-170', 'Finish', 'Bamboo', '348'),
('ALG-170', 'Finish', 'Walnut', '349'),
('ALG-171', 'Size', '20 cm', '350'),
('ALG-171', 'Size', '25 cm', '351'),
('ALG-172', 'Years', '5', '352'),
('ALG-172', 'Years', '10', '353'),
('ALG-172', 'Years', '15', '354'),
('ALG-172', 'Years', '20', '355'),
('ALG-173', 'Size', '20 x 5 cm', '356'),
('ALG-173', 'Size', '25 x 6 cm', '357'),
('ALG-174', 'Colour', 'Black', '358'),
('ALG-174', 'Colour', 'Maroon', '359'),
('ALG-174', 'Colour', 'Navy', '360'),
('ALG-175', 'Size', 'Standard', '361'),
('ALG-176', 'Finish', 'Bronze', '362'),
('ALG-176', 'Finish', 'Gold', '363'),
('ALG-177', 'Size', '14 cm', '364'),
('ALG-177', 'Size', '18 cm', '365'),
('ALG-178', 'Colour', 'Black', '366'),
('ALG-178', 'Colour', 'Navy', '367'),
('ALG-178', 'Colour', 'Silver', '368'),
('ALG-179', 'Colour', 'Black', '369'),
('ALG-179', 'Colour', 'Grey', '370'),
('ALG-179', 'Colour', 'Navy', '371'),
('ALG-180', 'Colour', 'Black', '372'),
('ALG-180', 'Colour', 'Blue', '373'),
('ALG-180', 'Colour', 'Grey', '374'),
('ALG-181', 'Colour', 'Grey', '375'),
('ALG-181', 'Colour', 'Navy', '376'),
('ALG-181', 'Colour', 'Black', '377'),
('ALG-182', 'Colour', 'Black', '378'),
('ALG-182', 'Colour', 'Navy', '379'),
('ALG-182', 'Colour', 'Grey', '380'),
('ALG-183', 'Colour', 'Black', '381'),
('ALG-183', 'Colour', 'Brown', '382'),
('ALG-183', 'Colour', 'Red', '383'),
('ALG-184', 'Colour', 'Black', '384'),
('ALG-184', 'Colour', 'Navy', '385'),
('ALG-184', 'Colour', 'Green', '386'),
('ALG-185', 'Colour', 'Black', '387'),
('ALG-185', 'Colour', 'Navy', '388'),
('ALG-186', 'Colour', 'Khaki', '389'),
('ALG-186', 'Colour', 'Black', '390'),
('ALG-187', 'Colour', 'Black', '391'),
('ALG-187', 'Colour', 'Navy', '392'),
('ALG-187', 'Colour', 'Brown', '393'),
('ALG-188', 'Colour', 'White', '394'),
('ALG-188', 'Colour', 'Black', '395'),
('ALG-189', 'Colour', 'Black', '396'),
('ALG-189', 'Colour', 'Blue', '397'),
('ALG-189', 'Colour', 'Grey', '398'),
('ALG-190', 'Colour', 'Black', '399'),
('ALG-190', 'Colour', 'Blue', '400'),
('ALG-191', 'Colour', 'Black', '401'),
('ALG-191', 'Colour', 'Grey', '402'),
('ALG-192', 'Colour', 'Black', '403'),
('ALG-192', 'Colour', 'Navy', '404'),
('ALG-192', 'Colour', 'Red', '405'),
('ALG-193', 'Colour', 'Black', '406'),
('ALG-193', 'Colour', 'Beige', '407'),
('ALG-194', 'Size', 'S/M', '408'),
('ALG-194', 'Size', 'L/XL', '409'),
('ALG-195', 'Colour', 'Black', '410'),
('ALG-195', 'Colour', 'Navy', '411'),
('ALG-196', 'Colour', 'Black', '412'),
('ALG-196', 'Colour', 'Brown', '413'),
('ALG-196', 'Colour', 'Navy', '414'),
('ALG-197', 'Colour', 'Black', '415'),
('ALG-197', 'Colour', 'Brown', '416'),
('ALG-198', 'Finish', 'Silver', '417'),
('ALG-198', 'Finish', 'Black', '418'),
('ALG-199', 'Colour', 'Black', '419'),
('ALG-199', 'Colour', 'Tortoise', '420'),
('ALG-200', 'Colour', 'Pink', '421'),
('ALG-200', 'Colour', 'White', '422'),
('ALG-200', 'Colour', 'Black', '423'),
('ALG-201', 'Fragrance', 'Plain', '424'),
('ALG-201', 'Fragrance', 'Lemon', '425'),
('ALG-202', 'Flavour', 'Mint', '426'),
('ALG-202', 'Flavour', 'Plain', '427'),
('ALG-203', 'Colour', 'Black', '428'),
('ALG-203', 'Colour', 'Pink', '429'),
('ALG-203', 'Colour', 'White', '430'),
('ALG-204', 'Theme', 'Plain', '431'),
('ALG-204', 'Theme', 'Floral', '432'),
('ALG-205', 'Colour', 'Black', '433'),
('ALG-205', 'Colour', 'White', '434'),
('ALG-206', 'Colour', 'Black', '435'),
('ALG-206', 'Colour', 'Silver', '436'),
('ALG-206', 'Colour', 'Gold', '437'),
('ALG-207', 'Colour', 'Blue', '438'),
('ALG-207', 'Colour', 'Red', '439'),
('ALG-207', 'Colour', 'Black', '440'),
('ALG-207', 'Colour', 'Green', '441'),
('ALG-208', 'Colour', 'Black', '442'),
('ALG-208', 'Colour', 'Blue', '443'),
('ALG-209', 'Colour', 'White', '444'),
('ALG-209', 'Colour', 'Blue', '445'),
('ALG-210', 'Colour', 'Black', '446'),
('ALG-210', 'Colour', 'Navy', '447'),
('ALG-211', 'Colour', 'Black', '448'),
('ALG-211', 'Colour', 'Brown', '449'),
('ALG-212', 'Colour', 'Black', '450'),
('ALG-212', 'Colour', 'Navy', '451'),
('ALG-212', 'Colour', 'Grey', '452'),
('ALG-213', 'Colour', 'Black', '453'),
('ALG-213', 'Colour', 'Brown', '454'),
('ALG-214', 'Colour', 'Blue', '455'),
('ALG-214', 'Colour', 'Black', '456'),
('ALG-214', 'Colour', 'White', '457'),
('ALG-215', 'Colour', 'Silver', '458'),
('ALG-215', 'Colour', 'Black', '459'),
('ALG-216', 'Colour', 'Red', '460'),
('ALG-216', 'Colour', 'Blue', '461'),
('ALG-216', 'Colour', 'Yellow', '462'),
('ALG-217', 'Colour', 'Blue', '463'),
('ALG-217', 'Colour', 'Black', '464'),
('ALG-217', 'Colour', 'Red', '465'),
('ALG-218', 'Colour', 'Black', '466'),
('ALG-218', 'Colour', 'Blue', '467'),
('ALG-219', 'Shape', 'Square', '468'),
('ALG-219', 'Shape', 'Round', '469'),
('ALG-220', 'Colour', 'Blue', '470'),
('ALG-220', 'Colour', 'Clear', '471'),
('ALG-220', 'Colour', 'Green', '472'),
('ALG-221', 'Colour', 'Black', '473'),
('ALG-221', 'Colour', 'Blue', '474'),
('ALG-221', 'Colour', 'Red', '475'),
('ALG-222', 'Size', '8 oz', '476'),
('ALG-222', 'Size', '12 oz', '477'),
('ALG-222', 'Size', '16 oz', '478'),
('ALG-223', 'Colour', 'Black', '479'),
('ALG-223', 'Colour', 'White', '480'),
('ALG-224', 'Colour', 'Red', '481'),
('ALG-224', 'Colour', 'Blue', '482'),
('ALG-224', 'Colour', 'White', '483'),
('ALG-225', 'Theme', 'Plain', '484'),
('ALG-225', 'Theme', 'Floral', '485'),
('ALG-226', 'Colour', 'White', '486'),
('ALG-226', 'Colour', 'Black', '487'),
('ALG-226', 'Colour', 'Red', '488'),
('ALG-227', 'Colour', 'White', '489'),
('ALG-227', 'Colour', 'Yellow', '490'),
('ALG-228', 'Colour', 'Black', '491'),
('ALG-228', 'Colour', 'White', '492'),
('ALG-228', 'Colour', 'Blue', '493'),
('ALG-229', 'Colour', 'Natural', '494'),
('ALG-230', 'Colour', 'Black', '495'),
('ALG-230', 'Colour', 'Blue', '496'),
('ALG-230', 'Colour', 'Pink', '497'),
('ALG-231', 'Colour', 'Gold', '498'),
('ALG-231', 'Colour', 'Black', '499'),
('ALG-232', 'Theme', 'Gold', '500'),
('ALG-232', 'Theme', 'Green', '501'),
('ALG-233', 'Theme', 'Gold', '502'),
('ALG-233', 'Theme', 'Blue', '503'),
('ALG-234', 'Theme', 'Classic', '504'),
('ALG-235', 'Theme', 'Classic', '505'),
('ALG-235', 'Theme', 'Modern', '506'),
('ALG-236', 'Theme', 'Gold', '507'),
('ALG-236', 'Theme', 'Blue', '508'),
('ALG-237', 'Colour', 'Red', '509'),
('ALG-237', 'Colour', 'Pink', '510'),
('ALG-238', 'Theme', 'Floral', '511'),
('ALG-238', 'Theme', 'Pastel', '512'),
('ALG-239', 'Colour', 'Black', '513'),
('ALG-239', 'Colour', 'Brown', '514'),
('ALG-240', 'Theme', 'Classic', '515'),
('ALG-240', 'Theme', 'Colourful', '516'),
('ALG-241', 'Theme', 'Gold', '517'),
('ALG-241', 'Theme', 'Green', '518'),
('ALG-242', 'Colour', 'Black', '519'),
('ALG-242', 'Colour', 'Grey', '520'),
('ALG-243', 'Colour', 'Blue', '521'),
('ALG-243', 'Colour', 'Black', '522'),
('ALG-244', 'Scent', 'Amber', '523'),
('ALG-244', 'Scent', 'Cedar', '524'),
('ALG-245', 'Seeds', 'Basil', '525'),
('ALG-245', 'Seeds', 'Mint', '526'),
('ALG-245', 'Seeds', 'Mixed', '527'),
('ALG-246', 'Finish', 'Walnut', '528'),
('ALG-246', 'Finish', 'Black', '529'),
('ALG-247', 'Finish', 'Gold', '530'),
('ALG-247', 'Finish', 'Silver', '531'),
('ALG-248', 'Colour', 'Blue', '532'),
('ALG-248', 'Colour', 'Pink', '533'),
('ALG-248', 'Colour', 'Green', '534'),
('ALG-249', 'Colour', 'White', '535'),
('ALG-249', 'Colour', 'Yellow', '536'),
('ALG-249', 'Colour', 'Blue', '537'),
('ALG-249', 'Colour', 'Orange', '538'),
('ALG-250', 'Lens', 'Clear', '539'),
('ALG-250', 'Lens', 'Tinted', '540'),
('ALG-251', 'Size', 'M', '541'),
('ALG-251', 'Size', 'L', '542'),
('ALG-251', 'Size', 'XL', '543'),
('ALG-252', 'Colour', 'Yellow', '544'),
('ALG-252', 'Colour', 'Orange', '545'),
('ALG-252', 'Size', 'M', '546'),
('ALG-252', 'Size', 'L', '547'),
('ALG-252', 'Size', 'XL', '548'),
('ALG-252', 'Size', 'XXL', '549'),
('ALG-253', 'Colour', 'Black', '550'),
('ALG-253', 'Colour', 'Yellow', '551'),
('ALG-254', 'Pack', '20', '552'),
('ALG-254', 'Pack', '50', '553'),
('ALG-255', 'Colour', 'Black', '554'),
('ALG-255', 'Colour', 'Orange', '555'),
('ALG-256', 'Colour', 'Black', '556'),
('ALG-256', 'Colour', 'Yellow', '557'),
('ALG-257', 'Colour', 'Black', '558'),
('ALG-257', 'Colour', 'Silver', '559'),
('ALG-258', 'Size', '40', '560'),
('ALG-258', 'Size', '41', '561'),
('ALG-258', 'Size', '42', '562'),
('ALG-258', 'Size', '43', '563'),
('ALG-258', 'Size', '44', '564'),
('ALG-258', 'Size', '45', '565'),
('ALG-259', 'Size', 'Small', '566'),
('ALG-259', 'Size', 'Medium', '567'),
('ALG-260', 'Colour', 'Orange', '568'),
('ALG-260', 'Colour', 'Green', '569'),
('ALG-261', 'Colour', 'Black', '570'),
('ALG-261', 'Colour', 'Yellow', '571'),
('ALG-262', 'Size', 'M', '572'),
('ALG-262', 'Size', 'L', '573'),
('ALG-262', 'Size', 'XL', '574'),
('ALG-263', 'Colour', 'Blue', '575'),
('ALG-263', 'Colour', 'Grey', '576'),
('ALG-263', 'Colour', 'Orange', '577'),
('ALG-264', 'Colour', 'Orange', '578'),
('ALG-264', 'Colour', 'Green', '579'),
('ALG-265', 'Finish', 'Silver', '580'),
('ALG-265', 'Finish', 'Black', '581'),
('ALG-266', 'Size', '250 ml', '582'),
('ALG-266', 'Size', '500 ml', '583'),
('ALG-267', 'Colour', 'Black', '584'),
('ALG-267', 'Colour', 'Brown', '585'),
('ALG-267', 'Colour', 'Navy', '586'),
('ALG-268', 'Colour', 'Black', '587'),
('ALG-268', 'Colour', 'Silver', '588'),
('ALG-268', 'Colour', 'Gold', '589'),
('ALG-269', 'Colour', 'White', '590'),
('ALG-269', 'Colour', 'Black', '591'),
('ALG-270', 'Pieces', '120', '592'),
('ALG-270', 'Pieces', '252', '593'),
('ALG-270', 'Pieces', '500', '594'),
('ALG-271', 'Shape', 'Round', '595'),
('ALG-271', 'Shape', 'Rectangle', '596'),
('ALG-272', 'Size', '30 x 20 cm', '597'),
('ALG-272', 'Size', '40 x 25 cm', '598'),
('ALG-273', 'Year', '2027', '599'),
('ALG-274', 'Size', '6 cm', '600'),
('ALG-274', 'Size', '8 cm', '601'),
('ALG-274', 'Size', '10 cm', '602'),
('ALG-275', 'Finish', 'Glossy', '603'),
('ALG-275', 'Finish', 'Matte', '604'),
('ALG-276', 'Colour', 'White', '605'),
('ALG-276', 'Colour', 'Grey', '606'),
('ALG-276', 'Colour', 'Navy', '607'),
('ALG-277', 'Finish', 'Gold', '608'),
('ALG-277', 'Finish', 'Silver', '609'),
('ALG-278', 'Colour', 'Natural', '610'),
('ALG-278', 'Colour', 'Black', '611'),
('ALG-279', 'Box', 'Gold', '612'),
('ALG-279', 'Box', 'White', '613'),
('ALG-280', 'Style', 'Round', '614'),
('ALG-280', 'Style', 'Square', '615'),
('ALG-281', 'Colour', 'White', '616'),
('ALG-281', 'Colour', 'Grey', '617'),
('ALG-282', 'Style', 'Standard', '618'),
('ALG-282', 'Style', 'Gold edge', '619'),
('ALG-283', 'Finish', 'Silver', '620'),
('ALG-283', 'Finish', 'Gold', '621'),
('ALG-284', 'Colour', 'White', '622'),
('ALG-284', 'Colour', 'Blue', '623'),
('ALG-284', 'Colour', 'Pink', '624'),
('ALG-285', 'Colour', 'Purple', '625'),
('ALG-285', 'Colour', 'Blue', '626'),
('ALG-285', 'Colour', 'Black', '627'),
('ALG-286', 'Colour', 'Mixed', '628'),
('ALG-287', 'Colour', 'Black', '629'),
('ALG-287', 'Colour', 'Red', '630'),
('ALG-287', 'Colour', 'Blue', '631'),
('ALG-288', 'Colour', 'Black', '632'),
('ALG-288', 'Colour', 'Grey', '633'),
('ALG-288', 'Colour', 'Blue', '634'),
('ALG-289', 'Colour', 'Blue', '635'),
('ALG-289', 'Colour', 'Green', '636'),
('ALG-289', 'Colour', 'Black', '637'),
('ALG-290', 'Colour', 'Blue', '638'),
('ALG-290', 'Colour', 'Grey', '639'),
('ALG-290', 'Colour', 'Pink', '640'),
('ALG-291', 'Colour', 'Black', '641'),
('ALG-291', 'Colour', 'Blue', '642'),
('ALG-292', 'Colour', 'Black', '643'),
('ALG-292', 'Colour', 'Navy', '644'),
('ALG-293', 'Colour', 'Black', '645'),
('ALG-293', 'Colour', 'Blue', '646'),
('ALG-294', 'Colour', 'Grey', '647'),
('ALG-294', 'Colour', 'Navy', '648'),
('ALG-294', 'Colour', 'Black', '649'),
('ALG-295', 'Colour', 'Black', '650'),
('ALG-295', 'Colour', 'Blue', '651'),
('ALG-295', 'Colour', 'Red', '652'),
('ALG-296', 'Colour', 'Black', '653'),
('ALG-296', 'Colour', 'Blue', '654'),
('ALG-296', 'Colour', 'White', '655'),
('ALG-297', 'Colour', 'White', '656'),
('ALG-297', 'Colour', 'Black', '657'),
('ALG-298', 'Colour', 'Orange', '658'),
('ALG-298', 'Colour', 'Blue', '659'),
('ALG-299', 'Colour', 'White and Black', '660'),
('ALG-299', 'Colour', 'Yellow', '661'),
('ALG-300', 'Colour', 'Blue', '662'),
('ALG-300', 'Colour', 'Grey', '663'),
('ALG-301', 'Colour', 'Black', '664'),
('ALG-301', 'Colour', 'Green', '665'),
('ALG-301', 'Colour', 'Blue', '666'),
('ALG-302', 'Colour', 'Black', '667'),
('ALG-302', 'Colour', 'Blue', '668'),
('ALG-303', 'Pack', '24', '669'),
('ALG-303', 'Pack', '48', '670'),
('ALG-304', 'Pack', '12', '671'),
('ALG-304', 'Pack', '24', '672'),
('ALG-304', 'Pack', '48', '673'),
('ALG-305', 'Pack', '6', '674'),
('ALG-305', 'Pack', '12', '675'),
('ALG-306', 'Pack', '12', '676'),
('ALG-306', 'Pack', '24', '677'),
('ALG-307', 'Pack', '12', '678'),
('ALG-307', 'Pack', '24', '679'),
('ALG-308', 'Pack', '24', '680'),
('ALG-308', 'Pack', '48', '681'),
('ALG-309', 'Pack', '12', '682'),
('ALG-309', 'Pack', '24', '683'),
('ALG-310', 'Pack', '12', '684'),
('ALG-310', 'Pack', '24', '685'),
('ALG-311', 'Theme', 'Gold', '686'),
('ALG-311', 'Theme', 'Silver', '687'),
('ALG-311', 'Theme', 'White', '688'),
('ALG-312', 'Pack', '1', '689'),
('ALG-312', 'Pack', '5', '690'),
('ALG-313', 'Pack', '24', '691'),
('ALG-313', 'Pack', '48', '692'),
('ALG-314', 'Pack', '12', '693'),
('ALG-314', 'Pack', '24', '694'),
('ALG-315', 'Theme', 'Classic', '695'),
('ALG-315', 'Theme', 'Eid', '696'),
('ALG-316', 'Theme', 'Gold', '697'),
('ALG-316', 'Theme', 'White', '698'),
('ALG-317', 'Theme', 'Gold', '699'),
('ALG-317', 'Theme', 'Green', '700'),
('ALG-318', 'Theme', 'Red and White', '701'),
('ALG-319', 'Pack', '12', '702'),
('ALG-319', 'Pack', '24', '703'),
('ALG-320', 'Pack', '12', '704'),
('ALG-320', 'Pack', '24', '705');
INSERT INTO product_options(product_id,option_name,option_value,sort_order)
SELECT p.id,o.label,o.value,o.position FROM incoming_options o
JOIN incoming_products i ON i.sku=o.sku JOIN products p ON p.sku=i.sku AND p.slug=i.slug
WHERE NOT EXISTS (SELECT 1 FROM product_options v WHERE v.product_id=p.id AND v.option_name=o.label AND v.option_value=o.value);
COMMIT;
DROP TEMPORARY TABLE incoming_options;
DROP TEMPORARY TABLE incoming_products;

-- Update only the shop's bundled product images. Custom paths are preserved.
USE shop;
START TRANSACTION;

UPDATE product_images AS photo
JOIN products AS p ON p.id = photo.product_id
SET photo.image_path = CONCAT('assets/retail/', LOWER(p.sku), '.webp')
WHERE photo.is_primary = 1
  AND photo.image_path LIKE 'assets/illustrations/%.svg'
  AND p.sku REGEXP '^ALG-[0-9]{3}$'
  AND p.sku BETWEEN 'ALG-041' AND 'ALG-320';

-- Give catalogue variants that shared another model's image their own photo.
CREATE TEMPORARY TABLE catalogue_photo_updates (
  slug VARCHAR(191) PRIMARY KEY,
  previous_path VARCHAR(255) NOT NULL,
  new_path VARCHAR(255) NOT NULL
);
INSERT INTO catalogue_photo_updates (slug, previous_path, new_path) VALUES
  ('qf-wpb-l10k-sadu', 'assets/supplier/p027-1792.webp', 'assets/supplier/p027-1792901.webp'),
  ('qf-266', 'assets/supplier/p032-2127.webp', 'assets/supplier/p032-2127901.webp'),
  ('qf-ju-oc-l2', 'assets/supplier/p037-2681.webp', 'assets/supplier/p037-2681901.webp'),
  ('qf-usb-17', 'assets/supplier/p045-3119.webp', 'assets/supplier/p045-3119901.webp'),
  ('qf-usb-34', 'assets/supplier/p045-3137.webp', 'assets/supplier/p045-3137901.webp'),
  ('qf-pn50-w', 'assets/supplier/p067-5670.webp', 'assets/supplier/p067-5670901.webp'),
  ('qf-pn51-w', 'assets/supplier/p067-5676.webp', 'assets/supplier/p067-5676901.webp'),
  ('qf-pn22-w', 'assets/supplier/p068-5710.webp', 'assets/supplier/p068-5710901.webp'),
  ('qf-pn23-w', 'assets/supplier/p068-5704.webp', 'assets/supplier/p068-5704901.webp'),
  ('qf-pn60-bm', 'assets/supplier/p079-6724.webp', 'assets/supplier/p079-6724901.webp'),
  ('qf-gfk-03', 'assets/supplier/p084-7109.webp', 'assets/supplier/p084-7109901.webp'),
  ('qf-sb-02', 'assets/supplier/p114-9808.webp', 'assets/supplier/p114-9808901.webp'),
  ('qf-sb-07', 'assets/supplier/p116-100530.webp', 'assets/supplier/p116-100530901.webp'),
  ('qf-nw-a5-bk', 'assets/supplier/p119-10310.webp', 'assets/supplier/p119-10310901.webp'),
  ('qf-tm-021', 'assets/supplier/p135-12019.webp', 'assets/supplier/p135-12019901.webp'),
  ('qf-154', 'assets/supplier/p140-12283.webp', 'assets/supplier/p140-12283901.webp'),
  ('qf-629-p', 'assets/supplier/p160-13552.webp', 'assets/supplier/p160-13552901.webp'),
  ('qf-157-m', 'assets/supplier/p161-13683.webp', 'assets/supplier/p161-13683901.webp'),
  ('qf-np-01-gy', 'assets/supplier/p164-13860.webp', 'assets/supplier/p164-13860901.webp'),
  ('qf-016-wn', 'assets/supplier/p166-13965.webp', 'assets/supplier/p166-13965901.webp'),
  ('qf-ju-wcp-clk', 'assets/supplier/p169-14107.webp', 'assets/supplier/p169-14107901.webp'),
  ('qf-dsh-03', 'assets/supplier/p182-15189.webp', 'assets/supplier/p182-15189901.webp'),
  ('qf-wsh-03', 'assets/supplier/p182-15219.webp', 'assets/supplier/p182-15219901.webp'),
  ('qf-wsh-01', 'assets/supplier/p182-15219.webp', 'assets/supplier/p182-15219902.webp'),
  ('qf-wsh-02', 'assets/supplier/p182-15207.webp', 'assets/supplier/p182-15207901.webp'),
  ('qf-2030-18n', 'assets/supplier/p188-15751.webp', 'assets/supplier/p188-15751901.webp'),
  ('qf-2065r-bh', 'assets/supplier/p193-16394.webp', 'assets/supplier/p193-16394901.webp'),
  ('qf-2063-n', 'assets/supplier/p197-16791.webp', 'assets/supplier/p197-16791901.webp'),
  ('qf-ln-002-hw', 'assets/supplier/p209-17952.webp', 'assets/supplier/p209-17952901.webp'),
  ('qf-268-h', 'assets/supplier/p214-18419.webp', 'assets/supplier/p214-18419901.webp'),
  ('qf-cr-25', 'assets/supplier/p229-19168.webp', 'assets/supplier/p229-19168901.webp'),
  ('qf-221-f', 'assets/supplier/p230-19235.webp', 'assets/supplier/p230-19235901.webp'),
  ('qf-205', 'assets/supplier/p231-19319.webp', 'assets/supplier/p231-19319901.webp'),
  ('qf-gb-166', 'assets/supplier/p253-20743.webp', 'assets/supplier/p253-20743901.webp'),
  ('qf-gb-162', 'assets/supplier/p253-20725.webp', 'assets/supplier/p253-20725901.webp'),
  ('qf-gb-r-tm2', 'assets/supplier/p255-20838.webp', 'assets/supplier/p255-20838901.webp'),
  ('qf-267-mb', 'assets/supplier/p256-20891.webp', 'assets/supplier/p256-20891901.webp'),
  ('qf-706', 'assets/supplier/p257-20954.webp', 'assets/supplier/p257-20954901.webp'),
  ('qf-p265-custom-made-coated-aluminum-name-badge-for', 'assets/supplier/p265-2157001.webp', 'assets/supplier/p265-2157001901.webp');

UPDATE product_images AS photo
JOIN products AS p ON p.id = photo.product_id
JOIN catalogue_photo_updates AS replacement ON replacement.slug = p.slug
SET photo.image_path = replacement.new_path
WHERE photo.is_primary = 1 AND photo.image_path = replacement.previous_path;

DROP TEMPORARY TABLE catalogue_photo_updates;
COMMIT;

-- BHD per catalogue unit at the shop's 50-unit minimum. These are proposed
-- selling prices based on comparable gifts, materials, size and set contents.
-- Apply only to the original supplier SKUs that still lack a merchant price.
USE shop;
CREATE TEMPORARY TABLE catalogue_unit_prices (
  sku VARCHAR(100) PRIMARY KEY,
  unit_price DECIMAL(10,3) NOT NULL
);
INSERT INTO catalogue_unit_prices (sku, unit_price) VALUES
  ('QF-JU-WCP-BR', 5.500),
  ('QF-JU-WCP-1', 4.000),
  ('QF-WCP-BM6-WHT', 5.000),
  ('QF-WCP-03', 6.500),
  ('QF-JU-WCP-2-BK', 6.000),
  ('QF-WCP-L7', 13.500),
  ('QF-JU-WDS2-BM', 9.500),
  ('QF-WDS4', 9.000),
  ('QF-WDS3-BK', 8.500),
  ('QF-JU-WDS-B', 12.000),
  ('QF-WCP-BM8', 9.000),
  ('QF-SPK-005-BLK', 6.500),
  ('QF-MS-05', 9.500),
  ('QF-SPK-WC4-BLK', 10.500),
  ('QF-MS-11', 9.500),
  ('QF-MS-CW2', 10.500),
  ('QF-MS-C3', 6.000),
  ('QF-MS-CW1', 9.500),
  ('QF-MS-09', 9.500),
  ('QF-SPK-BM4-WHT', 5.500),
  ('QF-MS-10', 10.000),
  ('QF-MS-08', 7.500),
  ('QF-MS-07', 8.000),
  ('QF-MS-06', 5.000),
  ('QF-EAR-01', 11.500),
  ('QF-EAR-04', 13.000),
  ('QF-EAR-B5-WHT', 16.000),
  ('QF-EAR-03', 13.500),
  ('QF-WPB-CO-8K', 10.500),
  ('QF-JU-WPB-B8000', 11.500),
  ('QF-PB-30K-WHT', 21.000),
  ('QF-JU-WPB-M10000-BK', 14.000),
  ('QF-PB-8000-BK', 10.000),
  ('QF-WPB-L10K-GRY', 14.000),
  ('QF-WPB-L10K-SADU', 14.000),
  ('QF-JU-WPB-4000', 7.500),
  ('QF-JU-WPB-10000-W', 12.000),
  ('QF-JU-PB-5000', 7.000),
  ('QF-WCM3-BLK', 9.500),
  ('QF-WCM4-BLK', 9.000),
  ('QF-MPD-260-CO', 15.000),
  ('QF-JU-WCM1-GY', 7.000),
  ('QF-261', 0.950),
  ('QF-JU-WCM1-CO', 8.000),
  ('QF-266-A', 1.500),
  ('QF-266-B', 1.250),
  ('QF-266-D', 0.850),
  ('QF-266', 1.000),
  ('QF-262', 1.000),
  ('QF-WM3-BLK', 4.500),
  ('QF-MPS-08', 4.000),
  ('QF-MPS-07-BM', 3.750),
  ('QF-MPS-05', 1.750),
  ('QF-MPS-06', 1.300),
  ('QF-MPS-09-BM', 1.800),
  ('QF-KH-14-BM', 1.100),
  ('QF-PR-02', 0.650),
  ('QF-PR-03', 0.900),
  ('QF-PR', 0.750),
  ('QF-MPP-01', 0.550),
  ('QF-WC-BK', 0.350),
  ('QF-CARC', 2.000),
  ('QF-WCC-BM3-WHT', 7.000),
  ('QF-CARC-S2', 2.500),
  ('QF-JU-TA-001-W', 6.000),
  ('QF-JU-TA-004', 7.000),
  ('QF-JU-OC-L', 3.500),
  ('QF-JU-OC-L2', 4.250),
  ('QF-OC-BL3', 4.000),
  ('QF-OC-BL4', 4.500),
  ('QF-USB-69', 4.500),
  ('QF-USB-72', 4.000),
  ('QF-USB-71', 3.750),
  ('QF-USB-73', 3.750),
  ('QF-USB-68', 4.500),
  ('QF-USB-70', 4.500),
  ('QF-USB-76-BK', 3.750),
  ('QF-USB-75', 4.500),
  ('QF-USB-2', 3.250),
  ('QF-USB-66', 4.500),
  ('QF-USB-65', 3.750),
  ('QF-USB-3', 3.500),
  ('QF-USB-22', 3.500),
  ('QF-USB-23', 3.750),
  ('QF-USB-54', 4.000),
  ('QF-USB-29', 3.500),
  ('QF-USB-67', 4.000),
  ('QF-USB-LN-003-W-H', 4.000),
  ('QF-USB-62', 3.800),
  ('QF-USB-18', 4.500),
  ('QF-USB-64', 4.000),
  ('QF-USB-26', 3.500),
  ('QF-USB-35-WS', 3.500),
  ('QF-USB-38', 3.800),
  ('QF-USB-13', 3.800),
  ('QF-USB-25', 4.500),
  ('QF-USB-24', 4.000),
  ('QF-USB-09', 3.500),
  ('QF-USB-14', 3.100),
  ('QF-USB-007', 3.400),
  ('QF-USB-28', 3.200),
  ('QF-USB-47', 4.200),
  ('QF-USB-20', 3.200),
  ('QF-USB-58', 4.500),
  ('QF-USB-59', 4.500),
  ('QF-USB-17', 3.600),
  ('QF-USB-44', 4.000),
  ('QF-USB-34', 3.300),
  ('QF-USB-11', 3.200),
  ('QF-USB-11-TR', 3.500),
  ('QF-USB-11-M', 3.800),
  ('QF-USB-36', 3.250),
  ('QF-USB-57', 3.250),
  ('QF-USB-56', 3.350),
  ('QF-USB-35-SS', 3.500),
  ('QF-USB-35-SG', 3.500),
  ('QF-USB-35-BL-M', 3.500),
  ('QF-USB-35-BK-M', 3.500),
  ('QF-USB-35-W', 3.500),
  ('QF-USB-35-S', 3.500),
  ('QF-USB-35-S-1L', 3.500),
  ('QF-USB-35-S-2L', 3.500),
  ('QF-USB-15', 4.500),
  ('QF-USB-42', 4.500),
  ('QF-USB-74-BM', 4.750),
  ('QF-USB-12', 4.500),
  ('QF-USB-61', 6.500),
  ('QF-USB-32-W', 5.000),
  ('QF-MAX-MD1-MM1', 3.500),
  ('QF-MAX-MD1-MM4', 3.500),
  ('QF-MAX-MD1-MM2', 3.500),
  ('QF-MAX-MD1-CM2', 2.500),
  ('QF-MAX-MD1-CM3', 2.500),
  ('QF-MAX-D1-BCR', 1.800),
  ('QF-MAX-TA2-C-AB-RE', 1.250),
  ('QF-MAX-F2P-C-AB-01', 1.200),
  ('QF-MAX-Z1-C-AB-01', 1.200),
  ('QF-MAX-B500-C-AB-01', 1.200),
  ('QF-MAX-D1-MATT-CB-AB-01', 1.200),
  ('QF-MAX-IC8-MATT-RE', 1.350),
  ('QF-MAX-F2P-MATT-CB-RE', 1.350),
  ('QF-MAX-D1-MATT-RE', 1.350),
  ('QF-MAX-B500-MATT-RE', 1.350),
  ('QF-MAX-F2P-MATT', 1.150),
  ('QF-MAX-F2P-MATT-CB', 1.150),
  ('QF-MAX-Z1-C', 1.200),
  ('QF-MAX-BM', 1.200),
  ('QF-MAX-D1-GOM-W', 1.400),
  ('QF-MAX-ET-B', 1.650),
  ('QF-MAX-ET-BC', 1.750),
  ('QF-MAX-ET-CCR', 1.750),
  ('QF-MAX-ET-FLAG', 1.800),
  ('QF-065-W', 0.550),
  ('QF-063', 0.350),
  ('QF-062', 0.350),
  ('QF-060', 0.400),
  ('QF-061', 0.400),
  ('QF-097', 0.400),
  ('QF-PN15-R', 6.500),
  ('QF-PN12', 8.000),
  ('QF-PN50-BK', 4.500),
  ('QF-PN50-W', 4.500),
  ('QF-PN52', 5.500),
  ('QF-PN51-BK', 5.500),
  ('QF-PN51-W', 5.500),
  ('QF-PN22-BK', 6.000),
  ('QF-PN22-W', 6.000),
  ('QF-PN23-BK', 6.500),
  ('QF-PN23-W', 6.500),
  ('QF-PN33', 9.500),
  ('QF-PN47', 2.250),
  ('QF-PN42', 1.800),
  ('QF-PN43', 1.800),
  ('QF-PN44', 2.000),
  ('QF-PN45', 1.600),
  ('QF-PN40', 2.100),
  ('QF-PN20', 1.650),
  ('QF-PN27', 1.850),
  ('QF-PN35', 2.250),
  ('QF-072', 1.550),
  ('QF-PN24-W', 2.750),
  ('QF-PN19', 3.000),
  ('QF-PN08-B', 3.250),
  ('QF-PN09', 2.800),
  ('QF-PN37', 1.900),
  ('QF-PN30', 2.550),
  ('QF-PN26', 3.000),
  ('QF-073', 2.800),
  ('QF-PN03', 2.800),
  ('QF-PN04', 2.800),
  ('QF-PN70-CO', 3.800),
  ('QF-071', 0.850),
  ('QF-081', 1.150),
  ('QF-PN58-RSS', 2.800),
  ('QF-PN59-GRY', 1.650),
  ('QF-PN-S10', 4.750),
  ('QF-082', 0.950),
  ('QF-PN46', 1.500),
  ('QF-068', 0.850),
  ('QF-PN61-BM', 3.500),
  ('QF-EFP-B2-BLK', 0.800),
  ('QF-069-S', 1.150),
  ('QF-PN60-BM', 1.550),
  ('QF-EFP-100', 1.350),
  ('QF-070', 0.750),
  ('QF-074', 0.600),
  ('QF-078', 0.850),
  ('QF-EFP-101', 1.250),
  ('QF-GFK-04', 2.100),
  ('QF-GFK-05', 1.800),
  ('QF-SPS-03', 0.750),
  ('QF-SPS-02', 2.500),
  ('QF-SPS-04', 1.250),
  ('QF-SPS-01', 0.650),
  ('QF-GFK-02', 0.950),
  ('QF-GFK-03', 1.150),
  ('QF-MBD-SF-BLK-A5', 4.500),
  ('QF-MBD-02', 4.250),
  ('QF-MBD-04', 3.950),
  ('QF-MBD-01', 4.250),
  ('QF-MBBM-BLK-A5', 4.800),
  ('QF-MB-D-BM', 4.250),
  ('QF-MBRPET', 4.100),
  ('QF-RNP-15', 3.250),
  ('QF-RNP-14', 1.950),
  ('QF-RNP-13', 2.500),
  ('QF-MBCOF-BRW-A5', 3.800),
  ('QF-MBD-03', 4.000),
  ('QF-MB-05-C', 3.800),
  ('QF-RNP-01', 2.600),
  ('QF-RNP-05', 2.400),
  ('QF-MB-05-CC', 3.250),
  ('QF-MBA5PU', 3.250),
  ('QF-USB-MB', 8.000),
  ('QF-MB-05-AB-W', 3.800),
  ('QF-MB-05-BKK', 3.250),
  ('QF-MB-05', 3.250),
  ('QF-MB-05-WW', 3.250),
  ('QF-MB-06', 2.500),
  ('QF-RNP-06', 1.500),
  ('QF-RNP-12', 3.500),
  ('QF-RNP-10', 1.750),
  ('QF-RNP-08', 2.100),
  ('QF-RNP-04', 1.500),
  ('QF-RNP-02', 1.800),
  ('QF-RNP-07', 2.400),
  ('QF-RNP-11', 1.750),
  ('QF-RNP-09', 3.000),
  ('QF-GFK-10', 2.500),
  ('QF-MB-02', 3.250),
  ('QF-RNP-03', 2.250),
  ('QF-MB-03', 7.500),
  ('QF-JU-FL-6000', 15.000),
  ('QF-MB-08', 6.000),
  ('QF-MB-07', 6.500),
  ('QF-MB-07-8000', 17.000),
  ('QF-CSB-08-RE', 2.300),
  ('QF-CSB-01-RE', 1.800),
  ('QF-CSB-01', 1.650),
  ('QF-CSB-05', 2.600),
  ('QF-CSB-11', 3.000),
  ('QF-CSB-13-RE-NAT', 2.850),
  ('QF-JSB-01', 3.000),
  ('QF-JSB-06', 3.250),
  ('QF-JSB-17', 2.950),
  ('QF-JSB-07', 2.850),
  ('QF-JSB-13', 2.800),
  ('QF-JSB-12-W', 3.100),
  ('QF-JSB-13-NAT', 2.650),
  ('QF-JSB-08', 3.600),
  ('QF-JSB-09', 3.450),
  ('QF-JSB-11', 4.000),
  ('QF-JSB-15', 5.250),
  ('QF-JSB-14', 4.800),
  ('QF-CSB-20', 6.500),
  ('QF-SB-14', 12.000),
  ('QF-SB-20', 16.500),
  ('QF-SB-04-GY', 8.000),
  ('QF-SB-03', 13.500),
  ('QF-SB-05', 14.000),
  ('QF-SB-16', 9.500),
  ('QF-SB-13', 9.000),
  ('QF-SB-12', 9.500),
  ('QF-SB-10', 7.000),
  ('QF-SB-02', 6.500),
  ('QF-SB-09', 9.000),
  ('QF-CSB-10', 2.500),
  ('QF-SB-01', 1.250),
  ('QF-CSB-09', 2.200),
  ('QF-DB', 3.000),
  ('QF-SB-06', 5.500),
  ('QF-SB-07', 7.500),
  ('QF-CB-BK', 6.500),
  ('QF-SB-11', 9.500),
  ('QF-CB-02-BK', 11.000),
  ('QF-NW-1H', 0.850),
  ('QF-NW-3H', 0.850),
  ('QF-NW-4H', 0.850),
  ('QF-NW-2H', 0.850),
  ('QF-NW-5H', 0.850),
  ('QF-NW-11H', 0.850),
  ('QF-NW-12H', 0.850),
  ('QF-NW-13H', 0.850),
  ('QF-NW-15H', 0.850),
  ('QF-NW-7H', 0.850),
  ('QF-NW-6H', 0.850),
  ('QF-NW-10H', 0.850),
  ('QF-NW-9H', 0.850),
  ('QF-NW-8H', 0.850),
  ('QF-NW-1V', 0.850),
  ('QF-NW-3V', 0.850),
  ('QF-NW-4V', 0.850),
  ('QF-NW-6V', 0.850),
  ('QF-NW-2V', 0.850),
  ('QF-NW-7V', 0.850),
  ('QF-NW-5V', 0.850),
  ('QF-NW-15V', 0.850),
  ('QF-NW-SUB-6V', 1.100),
  ('QF-NW-SUB', 1.200),
  ('QF-NW-SUB-A5H', 0.550),
  ('QF-NW-A5-BK', 0.550),
  ('QF-NW-SUB-A4H', 0.700),
  ('QF-NW-A4-BK', 0.700),
  ('QF-PCH-03', 0.750),
  ('QF-PCH-04', 0.950),
  ('QF-PCH-006-NAT', 2.400),
  ('QF-PCH-007', 1.900),
  ('QF-PCH-005', 1.750),
  ('QF-PCH-008', 2.250),
  ('QF-PCH-01', 2.000),
  ('QF-HYG-28', 1.250),
  ('QF-GFK-01', 1.350),
  ('QF-TM-040', 6.500),
  ('QF-TM-041', 6.500),
  ('QF-TM-015-BK', 6.000),
  ('QF-TM-013', 6.250),
  ('QF-TM-017-BK', 6.750),
  ('QF-TM-011-BK', 7.000),
  ('QF-TM-012', 7.000),
  ('QF-TM-018', 8.500),
  ('QF-TM-011', 7.000),
  ('QF-TM-034-NAT', 3.750),
  ('QF-TM-036', 4.500),
  ('QF-TM-014', 5.000),
  ('QF-TM-009', 4.000),
  ('QF-144', 4.000),
  ('QF-TM-004-CL', 2.250),
  ('QF-141-W', 2.750),
  ('QF-140', 2.750),
  ('QF-TM-032-BM', 4.500),
  ('QF-TM-008', 4.000),
  ('QF-TM-033-CL', 2.850),
  ('QF-TM-003', 3.250),
  ('QF-TM-007', 2.900),
  ('QF-TM-002', 3.500),
  ('QF-TM-005', 3.500),
  ('QF-TM-001', 3.000),
  ('QF-TM-006', 4.500),
  ('QF-TM-042', 6.000),
  ('QF-151', 4.000),
  ('QF-TM-016', 5.750),
  ('QF-TM-010', 5.250),
  ('QF-TM-024-BM', 4.500),
  ('QF-TM-030', 4.750),
  ('QF-TM-031', 5.000),
  ('QF-TM-020', 2.950),
  ('QF-TM-021', 3.100),
  ('QF-TM-035-FRS', 3.600),
  ('QF-TM-023-BM', 3.250),
  ('QF-167-BK-M', 3.400),
  ('QF-147-D', 2.000),
  ('QF-MU-CE147B-WHT', 1.950),
  ('QF-148', 2.100),
  ('QF-175-S', 2.800),
  ('QF-175-G', 2.800),
  ('QF-172', 2.650),
  ('QF-191', 2.600),
  ('QF-170', 2.750),
  ('QF-168', 2.500),
  ('QF-146N', 2.750),
  ('QF-180', 3.000),
  ('QF-154', 2.250),
  ('QF-MU-CE187-WHT', 3.250),
  ('QF-MU-CE188-WHT', 3.250),
  ('QF-TM-050-BK', 4.500),
  ('QF-182', 2.150),
  ('QF-149', 3.500),
  ('QF-155', 2.250),
  ('QF-169', 2.250),
  ('QF-COA-01', 0.950),
  ('QF-COA-02', 0.650),
  ('QF-COA-03', 4.250),
  ('QF-224', 1.150),
  ('QF-219-F', 0.950),
  ('QF-220-F', 0.950),
  ('QF-LUN-GLB', 5.500),
  ('QF-LUN-SSB', 7.500),
  ('QF-LUN-WS', 4.500),
  ('QF-KFS-WS', 2.500),
  ('QF-LUN-WSB', 5.250),
  ('QF-KH-9-BM', 1.100),
  ('QF-KH-10-BM', 1.100),
  ('QF-KH-11-BM', 1.100),
  ('QF-KH-12-CO', 1.100),
  ('QF-KH-13-BM', 1.100),
  ('QF-KH-2', 1.150),
  ('QF-KH-3', 1.150),
  ('QF-KH-3-BK', 1.150),
  ('QF-22-BK', 1.150),
  ('QF-23-BK', 1.150),
  ('QF-25-BK', 1.150),
  ('QF-KH-7-BM', 1.150),
  ('QF-KH-8-BM', 1.150),
  ('QF-KH-6', 1.150),
  ('QF-20', 1.000),
  ('QF-24', 1.000),
  ('QF-26', 1.000),
  ('QF-22', 1.000),
  ('QF-23', 1.000),
  ('QF-25', 1.000),
  ('QF-27', 1.000),
  ('QF-28', 1.000),
  ('QF-29', 1.000),
  ('QF-HYG-23', 0.950),
  ('QF-35', 1.250),
  ('QF-KH-1', 1.000),
  ('QF-KH-4', 1.150),
  ('QF-PILL-B1', 0.850),
  ('QF-LTR-W', 0.900),
  ('QF-AF-001', 2.000),
  ('QF-LO-01-RE', 1.100),
  ('QF-CAND-01', 3.500),
  ('QF-GFK-12', 1.350),
  ('QF-PP-02', 2.500),
  ('QF-PP-03', 1.950),
  ('QF-PP-04', 2.800),
  ('QF-PP-05', 2.850),
  ('QF-PP-06', 3.500),
  ('QF-PP-09', 2.250),
  ('QF-PP-10', 4.500),
  ('QF-PP-08', 2.000),
  ('QF-GFK-11', 1.750),
  ('QF-PP-01', 2.000),
  ('QF-TB-02', 4.000),
  ('QF-TB-03', 5.000),
  ('QF-TB-02-C', 4.000),
  ('QF-TB-02-B', 4.000),
  ('QF-TB-02-A', 4.000),
  ('QF-TB-03-BRW-35', 6.500),
  ('QF-TB-03-BRW-25', 5.000),
  ('QF-707', 4.500),
  ('QF-242', 1.600),
  ('QF-244', 1.600),
  ('QF-247', 1.750),
  ('QF-250', 1.750),
  ('QF-245', 1.650),
  ('QF-248', 1.650),
  ('QF-142', 3.500),
  ('QF-HYG-15', 0.800),
  ('QF-HYG-09', 0.600),
  ('QF-HYG-09-C', 0.850),
  ('QF-HYG-32', 0.750),
  ('QF-HYG-13-60', 0.850),
  ('QF-HYG-24', 0.750),
  ('QF-409', 0.600),
  ('QF-629-M', 0.650),
  ('QF-629-P', 0.450),
  ('QF-406', 0.700),
  ('QF-630', 1.250),
  ('QF-405-N', 1.250),
  ('QF-644', 1.250),
  ('QF-642', 2.500),
  ('QF-643', 0.550),
  ('QF-157-F', 0.950),
  ('QF-157-M', 1.250),
  ('QF-BCH-01', 3.000),
  ('QF-BCH-02', 3.750),
  ('QF-BCH-03', 4.000),
  ('QF-BCH-04-GRY', 4.000),
  ('QF-HSW-01', 6.500),
  ('QF-HSW-02', 6.000),
  ('QF-TLS-01', 6.500),
  ('QF-NP-01-GY', 3.000),
  ('QF-DB-03', 5.000),
  ('QF-DB-02', 4.000),
  ('QF-018', 4.500),
  ('QF-LUG-02', 1.250),
  ('QF-016', 0.900),
  ('QF-017', 0.900),
  ('QF-016-WN', 0.900),
  ('QF-016-H', 0.900),
  ('QF-016-YS', 0.900),
  ('QF-014', 0.450),
  ('QF-TWB', 0.150),
  ('QF-SWW', 2.000),
  ('QF-WCP-C5', 12.000),
  ('QF-CLK-16-BM', 7.000),
  ('QF-CLK-15-BM', 7.000),
  ('QF-JU-WCP-CLK', 12.500),
  ('QF-CLK-13-BM', 8.000),
  ('QF-CLK-14-BM', 8.500),
  ('QF-CLK-12', 5.000),
  ('QF-WA-07LS', 12.000),
  ('QF-WA-07LG', 12.000),
  ('QF-WA-09G', 14.000),
  ('QF-WA-11G', 15.000),
  ('QF-WA-08G', 13.000),
  ('QF-WA-25', 14.000),
  ('QF-WA-12G', 15.000),
  ('QF-WA-13', 14.000),
  ('QF-WA-01', 12.500),
  ('QF-WA-02', 12.500),
  ('QF-WA-03', 12.500),
  ('QF-WA-04', 12.500),
  ('QF-WA-05', 12.500),
  ('QF-WA-06G', 12.500),
  ('QF-WA-10', 12.500),
  ('QF-WA-15G', 14.000),
  ('QF-WA-14G', 14.000),
  ('QF-WA-16', 14.000),
  ('QF-WA-17', 14.000),
  ('QF-WA-18G', 14.000),
  ('QF-WA-19G', 14.000),
  ('QF-WA-22G', 14.000),
  ('QF-WA-21G', 14.000),
  ('QF-WA-23G', 14.000),
  ('QF-WA-24G', 15.000),
  ('QF-WA-10G', 12.500),
  ('QF-WA-25GP', 15.000),
  ('QF-WA-25LP', 14.000),
  ('QF-WA-26G', 15.000),
  ('QF-WA-20', 6.000),
  ('QF-P176-BASIC-COLORED-T-SHIRT', 3.500),
  ('QF-P176-BASIC-COLORED-POLO-SHIRT', 6.500),
  ('QF-P177-NEXTT-LEVEL-POLO-SHIRTS', 8.000),
  ('QF-SV-01', 3.250),
  ('QF-183', 3.500),
  ('QF-SC-03', 3.000),
  ('QF-SG', 2.250),
  ('QF-CAP-KC-01', 2.500),
  ('QF-CAP-M', 2.750),
  ('QF-AP-C', 4.500),
  ('QF-FLS-GL', 4.250),
  ('QF-FLS-MTL', 4.500),
  ('QF-DSH-09', 4.500),
  ('QF-DSH-11', 3.500),
  ('QF-DSH-12', 4.000),
  ('QF-DSH-13', 4.000),
  ('QF-DSH-07', 3.250),
  ('QF-DSH-10', 4.000),
  ('QF-DSH-01', 3.500),
  ('QF-DSH-02', 3.000),
  ('QF-DSH-03', 4.000),
  ('QF-WSH-03', 3.000),
  ('QF-WSH-01', 2.500),
  ('QF-WSH-04', 3.750),
  ('QF-WSH-02', 3.250),
  ('QF-WSH-06-BK', 4.500),
  ('QF-WSH-05-SL', 4.500),
  ('QF-2044-G', 1.250),
  ('QF-2045-G', 1.250),
  ('QF-2046-G', 1.250),
  ('QF-2047-G', 1.250),
  ('QF-2048-G', 1.250),
  ('QF-2044-S', 1.250),
  ('QF-2045-S', 1.250),
  ('QF-2046-S', 1.250),
  ('QF-2047-S', 1.250),
  ('QF-2048-S', 1.250),
  ('QF-2044-B', 1.250),
  ('QF-2046-B', 1.250),
  ('QF-2047-B', 1.250),
  ('QF-2040-G', 1.150),
  ('QF-2041-G', 1.150),
  ('QF-2042-G', 1.150),
  ('QF-2043-G', 1.150),
  ('QF-2040-N', 1.150),
  ('QF-2041-N', 1.150),
  ('QF-2042-N', 1.150),
  ('QF-2043-N', 1.150),
  ('QF-2040-B', 1.150),
  ('QF-2041-B', 1.150),
  ('QF-2042-B', 1.150),
  ('QF-2043-B', 1.150),
  ('QF-2037-G', 1.300),
  ('QF-2038-G', 1.300),
  ('QF-2039-G', 1.300),
  ('QF-2037-N', 1.300),
  ('QF-2038-N', 1.300),
  ('QF-2039-N', 1.300),
  ('QF-2037-B', 1.300),
  ('QF-2038-B', 1.300),
  ('QF-2039-B', 1.300),
  ('QF-2029', 0.850),
  ('QF-2028', 0.850),
  ('QF-2027', 0.850),
  ('QF-2033', 0.850),
  ('QF-2026-G', 0.850),
  ('QF-2083-G', 0.850),
  ('QF-2025-G', 0.850),
  ('QF-2024-G', 0.850),
  ('QF-2034-G', 0.850),
  ('QF-2026-SS', 0.850),
  ('QF-2083-SS', 0.850),
  ('QF-2025-N', 0.850),
  ('QF-2024-N', 0.850),
  ('QF-2034-N', 0.850),
  ('QF-2030-22G', 1.050),
  ('QF-2030-22N', 1.050),
  ('QF-2030-18G', 1.050),
  ('QF-2030-18N', 1.050),
  ('QF-LP-101N30', 1.050),
  ('QF-2115', 1.050),
  ('QF-2106', 1.050),
  ('QF-2082', 1.050),
  ('QF-2094-G-UAE', 1.200),
  ('QF-2094', 1.200),
  ('QF-2049', 1.200),
  ('QF-2053-N', 1.200),
  ('QF-2092', 1.200),
  ('QF-2091', 1.200),
  ('QF-2031', 1.200),
  ('QF-2081', 1.200),
  ('QF-NDB-21', 1.250),
  ('QF-NDB-19-W', 1.250),
  ('QF-2101', 1.250),
  ('QF-2115-GR', 1.250),
  ('QF-LP-FLN40-KSA', 1.250),
  ('QF-LP-FWM10-KSA', 1.250),
  ('QF-NDB-16', 1.150),
  ('QF-NDB-17', 1.150),
  ('QF-NDB-18', 1.150),
  ('QF-2102', 1.150),
  ('QF-2014-N', 1.150),
  ('QF-2010-N', 1.150),
  ('QF-2013-N', 1.150),
  ('QF-2011-N', 1.150),
  ('QF-2010-G', 1.150),
  ('QF-2012-N', 1.150),
  ('QF-2065', 2.500),
  ('QF-2065-G', 2.500),
  ('QF-2065-N', 2.500),
  ('QF-2065-B', 2.500),
  ('QF-2064', 2.500),
  ('QF-2065R-UAE', 0.550),
  ('QF-2065R-KSA', 0.550),
  ('QF-2065R-OM', 0.550),
  ('QF-2065R-QT', 0.550),
  ('QF-2065R-BH', 0.550),
  ('QF-2067', 3.500),
  ('QF-2080', 2.750),
  ('QF-2084-N', 2.500),
  ('QF-2055', 0.500),
  ('QF-P194-CUSTOM-MADE-MEDALS', 3.250),
  ('QF-INB-12', 1.250),
  ('QF-INB-7000', 1.500),
  ('QF-INB-7001', 1.500),
  ('QF-INB-05', 1.350),
  ('QF-2032', 1.650),
  ('QF-2063-N', 1.500),
  ('QF-INB-08', 1.350),
  ('QF-INB-09', 1.350),
  ('QF-INB-03', 1.350),
  ('QF-2087', 1.250),
  ('QF-2062', 0.850),
  ('QF-2059-G', 0.850),
  ('QF-2060-G', 0.850),
  ('QF-2061-G', 0.850),
  ('QF-2059-N', 0.850),
  ('QF-2060-N', 0.850),
  ('QF-2061-N', 0.850),
  ('QF-2056-G', 0.850),
  ('QF-2058-G', 0.850),
  ('QF-2023', 1.150),
  ('QF-2076', 1.150),
  ('QF-2019', 1.250),
  ('QF-LP-EA001', 1.350),
  ('QF-INB-04', 1.150),
  ('QF-INB-07', 1.150),
  ('QF-INB-02', 1.150),
  ('QF-INB-06', 1.150),
  ('QF-2021BMG-BK', 1.250),
  ('QF-2021SMG-BK', 1.250),
  ('QF-2021BSG-BK', 1.250),
  ('QF-2021SSG-BK', 1.250),
  ('QF-2021BMS-BK', 1.250),
  ('QF-2021SMS-BK', 1.250),
  ('QF-2021BSS-BK', 1.250),
  ('QF-2021SSS-BK', 1.250),
  ('QF-2021BBL-W', 1.250),
  ('QF-2021SBL-W', 1.250),
  ('QF-2021BR-W', 1.250),
  ('QF-2021SR-W', 1.250),
  ('QF-2021BGR-W', 1.250),
  ('QF-2021SGR-W', 1.250),
  ('QF-2021BBK-W', 1.250),
  ('QF-2021SBK-W', 1.250),
  ('QF-2021BW-R', 1.250),
  ('QF-2021SW-R', 1.250),
  ('QF-2021BW-GR', 1.250),
  ('QF-2021SW-GR', 1.250),
  ('QF-2021BW-BK', 1.250),
  ('QF-2021SW-BK', 1.250),
  ('QF-2021BY-BK', 1.250),
  ('QF-2021SY-BK', 1.250),
  ('QF-P203-CUSTOM-MADE-BAMBOO-NAME-BADGES', 1.600),
  ('QF-2016-A', 0.500),
  ('QF-2016-J', 0.450),
  ('QF-2016-C', 0.450),
  ('QF-2016-D', 0.350),
  ('QF-2016-M', 0.450),
  ('QF-2016-O', 0.350),
  ('QF-2016-N', 0.300),
  ('QF-2016-B', 0.250),
  ('QF-2016-B-G', 0.300),
  ('QF-2016-K', 0.200),
  ('QF-2015-A', 0.200),
  ('QF-2015-D', 0.200),
  ('QF-2015-G', 0.150),
  ('QF-2015-B', 0.200),
  ('QF-2015-P', 0.250),
  ('QF-2015-S', 0.200),
  ('QF-2015-M', 0.200),
  ('QF-2015-32', 0.150),
  ('QF-2015-38', 0.180),
  ('QF-2015-50', 0.200),
  ('QF-2015-K', 0.200),
  ('QF-2015-Q', 0.250),
  ('QF-2016-H', 0.300),
  ('QF-P206-CUSTOM-RPET-LANYARDS', 1.000),
  ('QF-P207-CUSTOM-MADE-LANYARDS', 0.800),
  ('QF-P208-DOUBLE-HOOK-LANYARDS', 1.250),
  ('QF-LN-002-CW', 0.850),
  ('QF-LN-002-HW', 0.850),
  ('QF-LN-005-CW', 0.700),
  ('QF-LN-004-CW', 0.800),
  ('QF-LN-004-HW', 0.800),
  ('QF-LN-009', 1.000),
  ('QF-LN-010', 0.950),
  ('QF-LN-008', 1.000),
  ('QF-LN-011', 0.650),
  ('QF-LN-013', 0.750),
  ('QF-LN-003', 0.750),
  ('QF-123', 1.150),
  ('QF-127', 1.350),
  ('QF-124', 1.150),
  ('QF-128', 1.350),
  ('QF-126', 1.200),
  ('QF-125', 1.200),
  ('QF-272', 0.500),
  ('QF-271-H', 0.500),
  ('QF-268-V', 0.800),
  ('QF-268-H', 0.800),
  ('QF-CH-004H', 1.500),
  ('QF-CH-004V', 1.500),
  ('QF-CH-002', 0.750),
  ('QF-CH-003', 0.850),
  ('QF-CH-006-BK', 2.000),
  ('QF-CR-15', 16.000),
  ('QF-CR-07', 14.000),
  ('QF-CR-27', 18.000),
  ('QF-CR-60', 24.000),
  ('QF-CR-12', 26.000),
  ('QF-CR-01', 20.000),
  ('QF-CR-13', 22.000),
  ('QF-CR-40', 17.000),
  ('QF-CR-42', 18.000),
  ('QF-CR-41', 17.500),
  ('QF-CR-43', 18.000),
  ('QF-CR-44', 18.000),
  ('QF-CR-46', 18.500),
  ('QF-CR-45', 18.500),
  ('QF-CR-47', 17.500),
  ('QF-CR-48', 21.000),
  ('QF-CR-05', 18.000),
  ('QF-CR-04', 18.500),
  ('QF-CR-09', 18.500),
  ('QF-CR-200', 8.500),
  ('QF-CR-62', 19.000),
  ('QF-CR-63', 24.000),
  ('QF-CR-61', 19.000),
  ('QF-CR-59', 21.000),
  ('QF-CR-57', 23.000),
  ('QF-CR-58', 22.000),
  ('QF-CR-56', 21.000),
  ('QF-CR-55', 22.000),
  ('QF-CR-53', 19.000),
  ('QF-CR-54', 21.000),
  ('QF-CR-52', 23.000),
  ('QF-CR-51', 24.000),
  ('QF-CR-49', 22.000),
  ('QF-CR-50', 23.000),
  ('QF-CR-38', 21.000),
  ('QF-CR-35', 22.000),
  ('QF-CR-37', 23.000),
  ('QF-CR-36', 24.000),
  ('QF-CR-34', 22.000),
  ('QF-CR-39', 24.000),
  ('QF-CR-10', 28.000),
  ('QF-TR-01', 32.000),
  ('QF-CR-23', 11.000),
  ('QF-CR-24', 12.000),
  ('QF-CR-25', 14.000),
  ('QF-CR-26', 16.000),
  ('QF-207', 8.000),
  ('QF-211', 8.500),
  ('QF-212', 9.000),
  ('QF-206-F', 8.000),
  ('QF-209-F', 8.000),
  ('QF-210-F', 8.500),
  ('QF-217-F', 10.000),
  ('QF-226-F', 9.500),
  ('QF-222-F', 10.000),
  ('QF-221-F', 8.500),
  ('QF-214-F', 9.000),
  ('QF-215-F', 9.500),
  ('QF-216-F', 9.500),
  ('QF-203', 6.500),
  ('QF-204', 8.000),
  ('QF-201', 6.000),
  ('QF-202', 7.000),
  ('QF-205', 6.500),
  ('QF-WPL-06-V', 14.000),
  ('QF-WPL-06-H', 14.000),
  ('QF-WPL-01', 12.000),
  ('QF-WPL-02', 14.000),
  ('QF-WPL-03-H', 11.000),
  ('QF-WPL-04-H', 13.000),
  ('QF-WPL-05-H', 15.000),
  ('QF-WPL-03-V', 11.000),
  ('QF-WPL-04-V', 13.000),
  ('QF-WPL-05-V', 15.000),
  ('QF-GS-AB-01', 12.000),
  ('QF-GS-AB-02', 9.000),
  ('QF-GS-COF-01', 14.000),
  ('QF-GS-COF-02', 10.000),
  ('QF-GS-1', 14.000),
  ('QF-GS-2', 12.000),
  ('QF-GS-3', 15.000),
  ('QF-GS-4', 11.000),
  ('QF-GS-05', 13.000),
  ('QF-GS-06', 14.000),
  ('QF-GS-07', 13.000),
  ('QF-GS-08', 10.000),
  ('QF-GS-09', 12.000),
  ('QF-GS-11', 15.000),
  ('QF-GS-10', 16.000),
  ('QF-GS-12', 13.000),
  ('QF-GS-17', 12.000),
  ('QF-GS-13', 15.000),
  ('QF-GS-14', 13.000),
  ('QF-GS-15', 12.000),
  ('QF-GS-21', 16.000),
  ('QF-GS-22', 13.000),
  ('QF-GS-18', 18.000),
  ('QF-GS-19', 12.000),
  ('QF-GS-25', 15.000),
  ('QF-GS-26', 17.000),
  ('QF-GS-23', 14.000),
  ('QF-GS-24', 16.000),
  ('QF-GS-29', 18.000),
  ('QF-GS-30', 16.000),
  ('QF-GS-28', 17.000),
  ('QF-GS-27', 15.000),
  ('QF-GS-32', 14.000),
  ('QF-GS-34', 18.000),
  ('QF-GS-35', 16.000),
  ('QF-GS-37', 17.000),
  ('QF-GS-41', 17.000),
  ('QF-GS-39', 20.000),
  ('QF-GS-40', 19.000),
  ('QF-GS-38', 16.000),
  ('QF-GS-044', 14.000),
  ('QF-GS-42', 15.000),
  ('QF-GS-43', 16.000),
  ('QF-GS-045', 18.000),
  ('QF-GS-047', 9.500),
  ('QF-GS-046', 13.500),
  ('QF-GS-049', 17.000),
  ('QF-GS-048', 14.000),
  ('QF-GS-050', 18.000),
  ('QF-GS-051', 17.000),
  ('QF-GS-053', 19.000),
  ('QF-GS-052', 18.000),
  ('QF-GS-055', 18.000),
  ('QF-GS-054', 18.000),
  ('QF-GS-056', 20.000),
  ('QF-GS-057', 22.000),
  ('QF-GB-164', 1.500),
  ('QF-GB-166', 2.000),
  ('QF-GB-161', 1.400),
  ('QF-GB-162', 1.800),
  ('QF-GB-R', 1.150),
  ('QF-GB-W', 1.250),
  ('QF-GB-BK-XXL', 3.500),
  ('QF-GB-BK-XL-P', 4.500),
  ('QF-GB-R-L', 1.750),
  ('QF-GB-BK-XL', 3.000),
  ('QF-GB-GE01KR', 1.350),
  ('QF-GB-BK-L', 2.500),
  ('QF-GB-BK-S', 1.500),
  ('QF-GB-R-TM1', 1.400),
  ('QF-GB-R-TM2', 1.700),
  ('QF-MB-GS', 1.600),
  ('QF-HYG-25', 0.650),
  ('QF-267-PS', 0.850),
  ('QF-267-PPB', 0.550),
  ('QF-267-PPB-XL', 0.750),
  ('QF-267-PPB-B', 0.550),
  ('QF-267-PPB-S', 0.500),
  ('QF-267-MB', 0.450),
  ('QF-USB-PB', 0.750),
  ('QF-565-8', 0.600),
  ('QF-706', 1.000),
  ('QF-USB-B-CL', 0.950),
  ('QF-264', 1.500),
  ('QF-GB-PNUSB', 1.750),
  ('QF-565-9-S', 0.850),
  ('QF-565-9', 0.700),
  ('QF-LPB-04', 2.000),
  ('QF-GB-PNWD02', 2.300),
  ('QF-LPB-05', 1.250),
  ('QF-PPB-10', 2.000),
  ('QF-LPB-01', 1.400),
  ('QF-LPB-02', 1.350),
  ('QF-GB-PNWD01', 2.250),
  ('QF-PPB-02', 1.150),
  ('QF-PPB-03', 1.250),
  ('QF-PPB-05', 0.950),
  ('QF-095', 0.350),
  ('QF-279', 0.550),
  ('QF-PNC', 0.400),
  ('QF-PNC-100-GRY', 0.450),
  ('QF-P262-CUSTOMIZED-SILICONE-USB-FLASH-DRIVE', 4.500),
  ('QF-P262-CUSTOMIZED-SILICONE-WRISTBANDS', 0.650),
  ('QF-P262-CUSTOMIZED-SILICONE-KEYCHAINS', 1.000),
  ('QF-P263-CUSTOMIZED-BAMBOO-KEYCHAINS', 1.250),
  ('QF-P263-CUSTOMIZED-PVC-KEY-RINGS-MAGNET', 1.000),
  ('QF-P263-CUSTOMIZED-PVC-PLASTIC-CARDS', 0.650),
  ('QF-P264-CUSTOMIZED-PINS-BADGES', 1.250),
  ('QF-P264-CUSTOMIZED-COINS', 2.500),
  ('QF-P264-CUSTOM-MADE-METAL-TAGS', 1.400),
  ('QF-P265-CUSTOMIZED-RIBBON-WRISTBANDS', 0.650),
  ('QF-P265-CUSTOMIZED-EMBROIDERY-PATCH', 1.500),
  ('QF-P265-CUSTOM-MADE-COATED-ALUMINUM-NAME-BADGE-FOR', 1.350),
  ('QF-P266-CUSTOMIZED-MAGNETS', 0.850),
  ('QF-P266-CUSTOMIZED-SCARF', 3.500),
  ('QF-P266-CUSTOMIZED-PAPER-SHOPPING-BAG', 1.100),
  ('QF-P267-CUSTOMIZED-ACRYLIC-AWARDS', 12.000),
  ('QF-P267-CUSTOMIZED-ACRYLIC-PUZZLE-WITH-UV-PRINTING', 5.000),
  ('QF-P267-CUSTOM-MADE-CUTTED-ACRYLICS', 3.000),
  ('QF-P268-CUSTOMIZED-TABLE-CALENDARS', 2.500),
  ('QF-P268-CUSTOMIZED-QR-CODE-MENU', 2.000),
  ('QF-P268-CUSTOMIZED-TISSUE-BOX', 2.750),
  ('QF-P269-CUSTOM-MADE-INSTAGRAM-FRAME', 12.000),
  ('QF-P269-CUSTOMIZED-CANVAS-PRINTING', 8.000),
  ('QF-P269-CUSTOMIZED-CANVAS-PRINTING-WITH-FRAME', 14.000),
  ('QF-P270-CUSTOM-MADE-BOXES', 2.500),
  ('QF-P270-CUSTOMIZED-ROLL-UPS', 21.000),
  ('QF-P271-CERTIFICATE-HOLDER', 6.500),
  ('QF-P271-OFFICE-DESK-ORGANIZER', 7.500),
  ('QF-P271-PEN-PENCIL-HOLDER', 3.500),
  ('QF-P271-MENU-COVER-WITH-SCREW', 5.500),
  ('QF-P271-RESTAURANT-BILL-FOLDER', 4.500),
  ('QF-P271-LEATHER-TEA-COASTER', 1.250),
  ('QF-P272-CUSTOMIZED-STICKY-NOTES', 0.900),
  ('QF-P272-CUSTOMIZED-NOTEBOOKS', 3.000),
  ('QF-P273-B4-BROCHURE', 0.650),
  ('QF-P273-A4-BROCHURE', 0.450),
  ('QF-P273-DL-2UPS-BROCHURE', 0.280),
  ('QF-P273-DL-4UPS-BROCHURE', 0.400),
  ('QF-P274-TABLE-MAT', 0.300),
  ('QF-P274-A4-SIZE-FLYER-BROCHURE', 0.200),
  ('QF-P274-A5-SIZE-FLYER', 0.120),
  ('QF-P274-A3-SIZE-FLYER-BROCHURE', 0.350),
  ('QF-P275-B2-POSTERS', 1.800),
  ('QF-P275-B3-POSTER', 1.150),
  ('QF-P275-A2-POSTERS', 1.500),
  ('QF-P275-A3-POSTER', 0.850),
  ('QF-SB-104/1', 0.150),
  ('QF-SB-203/1', 0.180),
  ('QF-PB-202-P276', 0.160),
  ('QF-PB-201', 0.280),
  ('QF-PB-205', 0.450),
  ('QF-PB-204', 0.420),
  ('QF-PB-206', 0.380),
  ('QF-SB-102', 0.150),
  ('QF-PB-207', 0.550),
  ('QF-PB-208', 0.450),
  ('QF-SB-101', 0.080),
  ('QF-SB-103', 0.100),
  ('QF-PB-202-P278', 0.130),
  ('QF-SB-104', 0.110),
  ('QF-PB-203', 0.140);

UPDATE products AS p
JOIN catalogue_unit_prices AS rate ON rate.sku = p.sku
SET p.price = rate.unit_price
WHERE p.price IS NULL;
DROP TEMPORARY TABLE catalogue_unit_prices;

-- AlQoud house catalogue. Each SKU represents one individually priced item, set or pack.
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
('ALG-504', 'palm-court-glass-still-water-case', 'custom-bottled-water', 'Palm Court Glass Still Water Case', 'Palm Court label design for a dining room, supplied as a case of 12 × 500 ml.', 'Palm Court label design for a dining room, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Palm Court
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-504.webp', '0', '0'),
('ALG-505', 'tide-line-sparkling-water-case', 'custom-bottled-water', 'Tide Line Sparkling Water Case', 'Tide Line label design for a coastal reception, supplied as a case of 12 × 330 ml.', 'Tide Line label design for a coastal reception, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Tide Line
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-505.webp', '0', '0'),
('ALG-506', 'workshop-grid-still-water-case', 'custom-bottled-water', 'Workshop Grid Still Water Case', 'Workshop Grid label design for a team workshop, supplied as a case of 24 × 330 ml.', 'Workshop Grid label design for a team workshop, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Workshop Grid
Water: 330 ml still water', '6.000', 'assets/retail/alg-506.webp', '0', '0'),
('ALG-507', 'sandstone-arch-glass-still-water-case', 'custom-bottled-water', 'Sandstone Arch Glass Still Water Case', 'Sandstone Arch label design for a gallery opening, supplied as a case of 12 × 500 ml.', 'Sandstone Arch label design for a gallery opening, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Sandstone Arch
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-507.webp', '0', '0'),
('ALG-508', 'night-garden-sparkling-water-case', 'custom-bottled-water', 'Night Garden Sparkling Water Case', 'Night Garden label design for a evening reception, supplied as a case of 12 × 330 ml.', 'Night Garden label design for a evening reception, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Night Garden
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-508.webp', '0', '0'),
('ALG-509', 'track-day-still-water-case', 'custom-bottled-water', 'Track Day Still Water Case', 'Track Day label design for a sports day, supplied as a case of 24 × 330 ml.', 'Track Day label design for a sports day, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Track Day
Water: 330 ml still water', '6.000', 'assets/retail/alg-509.webp', '0', '0'),
('ALG-510', 'pearl-dot-glass-still-water-case', 'custom-bottled-water', 'Pearl Dot Glass Still Water Case', 'Pearl Dot label design for a guest suite, supplied as a case of 12 × 500 ml.', 'Pearl Dot label design for a guest suite, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Pearl Dot
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-510.webp', '0', '0'),
('ALG-511', 'olive-branch-glass-still-water-case', 'custom-bottled-water', 'Olive Branch Glass Still Water Case', 'Olive Branch label design for a wedding table, supplied as a case of 12 × 500 ml.', 'Olive Branch label design for a wedding table, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Olive Branch
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-511.webp', '0', '0'),
('ALG-512', 'lantern-light-still-water-case', 'custom-bottled-water', 'Lantern Light Still Water Case', 'Lantern Light label design for a iftar table, supplied as a case of 24 × 330 ml.', 'Lantern Light label design for a iftar table, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Lantern Light
Water: 330 ml still water', '6.000', 'assets/retail/alg-512.webp', '0', '0'),
('ALG-513', 'courtyard-tile-still-water-case', 'custom-bottled-water', 'Courtyard Tile Still Water Case', 'Courtyard Tile label design for a conference lunch, supplied as a case of 24 × 330 ml.', 'Courtyard Tile label design for a conference lunch, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Courtyard Tile
Water: 330 ml still water', '6.000', 'assets/retail/alg-513.webp', '0', '0'),
('ALG-514', 'soft-horizon-still-water-case', 'custom-bottled-water', 'Soft Horizon Still Water Case', 'Soft Horizon label design for a morning briefing, supplied as a case of 24 × 330 ml.', 'Soft Horizon label design for a morning briefing, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Soft Horizon
Water: 330 ml still water', '6.000', 'assets/retail/alg-514.webp', '0', '0'),
('ALG-515', 'copper-arc-sparkling-water-case', 'custom-bottled-water', 'Copper Arc Sparkling Water Case', 'Copper Arc label design for a awards dinner, supplied as a case of 12 × 330 ml.', 'Copper Arc label design for a awards dinner, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Copper Arc
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-515.webp', '0', '0'),
('ALG-516', 'field-notes-still-water-case', 'custom-bottled-water', 'Field Notes Still Water Case', 'Field Notes label design for a outdoor workshop, supplied as a case of 24 × 330 ml.', 'Field Notes label design for a outdoor workshop, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Field Notes
Water: 330 ml still water', '6.000', 'assets/retail/alg-516.webp', '0', '0'),
('ALG-517', 'ribbon-run-still-water-case', 'custom-bottled-water', 'Ribbon Run Still Water Case', 'Ribbon Run label design for a race finish, supplied as a case of 24 × 330 ml.', 'Ribbon Run label design for a race finish, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Ribbon Run
Water: 330 ml still water', '6.000', 'assets/retail/alg-517.webp', '0', '0'),
('ALG-518', 'open-studio-glass-still-water-case', 'custom-bottled-water', 'Open Studio Glass Still Water Case', 'Open Studio label design for a design showcase, supplied as a case of 12 × 500 ml.', 'Open Studio label design for a design showcase, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Open Studio
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-518.webp', '0', '0'),
('ALG-519', 'citrus-grove-sparkling-water-case', 'custom-bottled-water', 'Citrus Grove Sparkling Water Case', 'Citrus Grove label design for a summer lunch, supplied as a case of 12 × 330 ml.', 'Citrus Grove label design for a summer lunch, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Citrus Grove
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-519.webp', '0', '0'),
('ALG-520', 'indigo-night-sparkling-water-case', 'custom-bottled-water', 'Indigo Night Sparkling Water Case', 'Indigo Night label design for a evening gala, supplied as a case of 12 × 330 ml.', 'Indigo Night label design for a evening gala, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Indigo Night
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-520.webp', '0', '0'),
('ALG-521', 'welcome-wave-still-water-case', 'custom-bottled-water', 'Welcome Wave Still Water Case', 'Welcome Wave label design for a visitor welcome, supplied as a case of 24 × 330 ml.', 'Welcome Wave label design for a visitor welcome, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Welcome Wave
Water: 330 ml still water', '6.000', 'assets/retail/alg-521.webp', '0', '0'),
('ALG-522', 'stone-steps-glass-still-water-case', 'custom-bottled-water', 'Stone Steps Glass Still Water Case', 'Stone Steps label design for a architecture tour, supplied as a case of 12 × 500 ml.', 'Stone Steps label design for a architecture tour, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Stone Steps
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-522.webp', '0', '0'),
('ALG-523', 'island-sail-sparkling-water-case', 'custom-bottled-water', 'Island Sail Sparkling Water Case', 'Island Sail label design for a marina reception, supplied as a case of 12 × 330 ml.', 'Island Sail label design for a marina reception, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Island Sail
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-523.webp', '0', '0'),
('ALG-524', 'petal-fold-glass-still-water-case', 'custom-bottled-water', 'Petal Fold Glass Still Water Case', 'Petal Fold label design for a spring celebration, supplied as a case of 12 × 500 ml.', 'Petal Fold label design for a spring celebration, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Petal Fold
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-524.webp', '0', '0'),
('ALG-525', 'sand-dune-still-water-case', 'custom-bottled-water', 'Sand Dune Still Water Case', 'Sand Dune label design for a desert retreat, supplied as a case of 24 × 330 ml.', 'Sand Dune label design for a desert retreat, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Sand Dune
Water: 330 ml still water', '6.000', 'assets/retail/alg-525.webp', '0', '0'),
('ALG-526', 'finish-line-still-water-case', 'custom-bottled-water', 'Finish Line Still Water Case', 'Finish Line label design for a team relay, supplied as a case of 24 × 330 ml.', 'Finish Line label design for a team relay, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Finish Line
Water: 330 ml still water', '6.000', 'assets/retail/alg-526.webp', '0', '0'),
('ALG-527', 'winter-pines-sparkling-water-case', 'custom-bottled-water', 'Winter Pines Sparkling Water Case', 'Winter Pines label design for a year-end lunch, supplied as a case of 12 × 330 ml.', 'Winter Pines label design for a year-end lunch, supplied as a case of 12 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 330 ml
Label design: Winter Pines
Water: 330 ml sparkling water', '7.800', 'assets/retail/alg-527.webp', '0', '0'),
('ALG-528', 'woven-line-glass-still-water-case', 'custom-bottled-water', 'Woven Line Glass Still Water Case', 'Woven Line label design for a craft market, supplied as a case of 12 × 500 ml.', 'Woven Line label design for a craft market, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
Label design: Woven Line
Water: 500 ml glass still water', '8.400', 'assets/retail/alg-528.webp', '0', '0'),
('ALG-529', 'sunrise-band-still-water-case', 'custom-bottled-water', 'Sunrise Band Still Water Case', 'Sunrise Band label design for a breakfast meeting, supplied as a case of 24 × 330 ml.', 'Sunrise Band label design for a breakfast meeting, supplied as a case of 24 × 330 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 24 × 330 ml
Label design: Sunrise Band
Water: 330 ml still water', '6.000', 'assets/retail/alg-529.webp', '0', '0'),
('ALG-530', 'harbour-blue-glass-still-water-case', 'custom-bottled-water', 'Harbour Blue Glass Still Water Case', 'Harbour Blue label design for a client dinner, supplied as a case of 12 × 500 ml.', 'Harbour Blue label design for a client dinner, supplied as a case of 12 × 500 ml. The product image shows the sample bottle and the flat label artwork. Select the number of cases you need.', 'Case: 12 × 500 ml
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

-- Replace the parts bowl and its four sets. Distinct products get distinct SKUs so
-- existing orders retain the item actually purchased. Apply after migration 007.
USE shop;
SET NAMES utf8mb4;

DROP TEMPORARY TABLE IF EXISTS light_replacements;
CREATE TEMPORARY TABLE light_replacements (
  old_sku VARCHAR(64) PRIMARY KEY,
  sku VARCHAR(64) NOT NULL UNIQUE,
  slug VARCHAR(180) NOT NULL UNIQUE,
  name VARCHAR(200) NOT NULL,
  summary VARCHAR(500) NOT NULL,
  description TEXT NOT NULL,
  price DECIMAL(10,3) NOT NULL,
  companion_sku VARCHAR(64)
);

INSERT INTO light_replacements VALUES
('ALG-441', 'ALG-562', 'rechargeable-clip-on-work-light', 'Rechargeable Clip-On Work Light',
 'Clip this pocket-sized LED light to a shelf or workbench to keep both hands free.',
 'The broad front panel lights the area directly in front of you. A spring clip holds the light in place, and the side button is easy to reach while it is clipped on.', 3.200, NULL),
('ALG-445', 'ALG-563', 'work-gloves-and-clip-light-set', 'Work Gloves and Clip Light Set',
 'A rechargeable clip-on light and a pair of leather work gloves for event setup crews.',
 'Clip the light above your work area while you keep both hands free. Choose the glove size for your set.', 6.350, 'ALG-262'),
('ALG-453', 'ALG-564', 'desk-organiser-and-task-light-set', 'Desk Organiser and Task Light Set',
 'Keep small desk supplies in a tray and clip the rechargeable light to a nearby shelf.',
 'The desk organiser gives pens, clips and other small supplies a place of their own. The separate task light can move between desks or shelves.', 11.100, 'ALG-096'),
('ALG-458', 'ALG-565', 'workbench-light-and-goggles-set', 'Workbench Light and Goggles Set',
 'A rechargeable clip-on light paired with clear safety goggles for the workbench.',
 'Attach the light to the bench or a shelf to illuminate close-up work. The clear goggles come separately in the same set.', 4.750, 'ALG-250'),
('ALG-463', 'ALG-566', 'canvas-tool-roll-and-clip-light-set', 'Canvas Tool Roll and Clip Light Set',
 'A canvas tool roll and a rechargeable clip-on light for working away from your desk.',
 'Unroll the pockets to lay out your tools, then clip the light nearby. The set includes the roll and light. Supply your own tools.', 9.500, 'ALG-443');

START TRANSACTION;

INSERT INTO products (category_id, brand_id, name, slug, sku, short_description, description, specifications, price, is_new, is_active, created_at)
SELECT old.category_id, old.brand_id, r.name, r.slug, r.sku, r.summary, r.description,
       CASE WHEN r.companion_sku IS NULL THEN CONCAT_WS(CHAR(10), 'Light source: LED panel', 'Mount: Spring clip', 'Power: Rechargeable battery')
            ELSE CONCAT_WS(CHAR(10), 'Sold as: One set', CONCAT('Contents: Rechargeable Clip-On Work Light; ', companion.name)) END,
       r.price, old.is_new, 1, old.created_at
FROM light_replacements r
JOIN products old ON old.sku = r.old_sku
LEFT JOIN products companion ON companion.sku = r.companion_sku
WHERE NOT EXISTS (SELECT 1 FROM products p WHERE p.sku = r.sku)
ORDER BY r.sku;

INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary)
SELECT p.id, CONCAT('assets/retail/', LOWER(r.sku), '.webp'), r.name, 0, 1
FROM light_replacements r JOIN products p ON p.sku = r.sku
WHERE NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id = p.id AND i.is_primary = 1);

-- Each set shows both of its actual components after the main packshot.
INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary)
SELECT kit.id, photo.image_path, component.name, pos.n, 0
FROM light_replacements r JOIN products kit ON kit.sku = r.sku
CROSS JOIN (SELECT 1 AS n UNION ALL SELECT 2) pos
JOIN products component ON component.sku = IF(pos.n = 1, 'ALG-562', r.companion_sku)
JOIN product_images photo ON photo.product_id = component.id AND photo.is_primary = 1
WHERE r.companion_sku IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id = kit.id AND i.sort_order = pos.n);

INSERT INTO product_options (product_id, option_name, option_value, sort_order)
SELECT kit.id, opt.option_name, opt.option_value, opt.sort_order
FROM light_replacements r JOIN products kit ON kit.sku = r.sku
JOIN products old ON old.sku = r.old_sku JOIN product_options opt ON opt.product_id = old.id
WHERE NOT EXISTS (SELECT 1 FROM product_options o WHERE o.product_id = kit.id AND o.option_name = opt.option_name AND o.option_value = opt.option_value);

UPDATE products old JOIN light_replacements r ON old.sku = r.old_sku
JOIN products replacement ON replacement.sku = r.sku
SET old.is_active = 0 WHERE old.is_active = 1;

COMMIT;
DROP TEMPORARY TABLE light_replacements;
