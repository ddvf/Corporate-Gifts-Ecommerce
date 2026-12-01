-- Sample catalogue for the Alqoud Gifts shop.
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
(1, 1, 3, 'Recycled Cotton Tote', 'recycled-cotton-tote', 'ALG-001', 'A roomy everyday tote in recycled cotton for events and retail handouts.', 'The Recycled Cotton Tote is built for Alqoud Gifts welcome kits and exhibition bags. It has long handles, a flat base and a large front panel for a one-colour or full-colour logo.', 'Material: Recycled cotton canvas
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
(18, 6, 2, 'Lanyard and Badge Set', 'lanyard-and-badge-set', 'ALG-018', 'A dyed lanyard with a badge holder for delegates and staff.', 'The Lanyard and Badge Set is priced for large conference runs. The strap can be printed on one or both sides, and the holder fits a standard insert.', 'Width: 20 mm
Safety: Breakaway clip
Holder: Clear portrait
Print: One or both sides', 2.000, 0, 1, '2026-11-03 09:00:00'),
(19, 7, 1, 'Welcome Desk Set', 'welcome-desk-set', 'ALG-019', 'A notebook, pen and mug packed together for a first-week welcome.', 'The Welcome Desk Set groups three everyday pieces in one box. Alqoud Gifts sample copy on the belly band can be replaced with the client name.', 'Includes: Journal, pen and mug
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

Then check three things: will the person use it in a normal week, is there a clear place for the logo, and can you deliver the quantity on time? Alqoud Gifts uses those three questions before a quote is built.

Useful beats novel. Bottles, notebooks and chargers win because they already have a job. A gift with no job is the one most likely to be left behind.

Finally, match the gift to the relationship. Staff kits can be consistent. Leadership gifts can be fewer and more carefully finished. The same catalogue can serve both if the sets are planned that way.', 'images/blog/choose-gifts.jpg', 'Alqoud Gifts', 1, '2026-11-02 09:00:00'),
('Planning branded merchandise for a conference', 'planning-branded-merchandise-for-a-conference', 'What to order, when to order it, and what to leave out of a conference merchandise plan.', 'Count the people first. Delegates, speakers, staff and a small spare pile are four different numbers. Ordering one round quantity for all of them usually wastes the expensive items.

Lanyards, badges and a simple giveaway cover almost everyone. Save bottles, notebooks and tech gifts for speakers, sponsors and the staff who are on site all week.

Artwork should be locked before production, not during it. A late logo file is the most common reason a stand opens with plain lanyards.

Pack a small repair kit for the booth: extra badges, spare lanyards and a few unmarked items. Alqoud Gifts recommends that spare pile in every conference quote.', 'images/blog/conference-merchandise.jpg', 'Alqoud Gifts', 1, '2026-11-08 09:00:00'),
('Sustainable gifting for modern teams', 'sustainable-gifting-for-modern-teams', 'Lower-waste gifting is mostly about choosing items people already need.', 'A recycled tote only helps if someone carries it. A bamboo organiser only helps if it replaces a plastic cup of pens. The material is the second decision, after use.

Ask suppliers what the item is made from, whether a part can be refilled, and how it should be packed. A glass carafe in a huge foam carton can undo the point of the gift.

Alqoud Gifts groups lower-impact products under Eco-friendly and Sustainable Gifts so teams can browse them together. They are still normal catalogue items, with normal logo areas.

Be honest on the product page. Say recycled cotton if that is the cloth. Do not stretch a single material claim across a whole gift set.', 'images/blog/sustainable-gifting.jpg', 'Alqoud Gifts', 1, '2026-11-12 09:00:00'),
('A simple guide to logo placement', 'a-simple-guide-to-logo-placement', 'Where a mark should sit on bottles, shirts, notebooks and small giveaways.', 'One clear mark is better than four faint ones. Pick the surface people actually see: the chest of a polo, the front of a notebook, the centre of a bottle.

Leave a margin. Embroidery that runs into a seam, and print that touches a lid thread, both look unfinished. The product page options do not replace a quick mockup.

Small metal items such as pens and keyrings should be laser-marked or debossed. A full-colour print on a tiny barrel usually turns to a blur.

Send the logo as a vector, with the colour values written down. Alqoud Gifts can then keep the same mark consistent across a shirt, a bottle and a box.', 'images/blog/logo-placement.jpg', 'Alqoud Gifts', 1, '2026-11-18 09:00:00'),
('Welcome kits for new employees', 'welcome-kits-for-new-employees', 'A practical first-week kit is more welcome than a single novelty item.', 'A new colleague needs something for the desk, something to write with, and something to drink from. That is why the sample Welcome Desk Set pairs a journal, a pen and a mug.

Add the person by name on a card or a band. The products can stay standard while the note makes the kit feel individual.

Order against confirmed start dates, with a small buffer for last-minute joiners. Kits that arrive a week late miss the point.

Keep a stored list of sizes if the kit later grows to include a polo or a jacket. Apparel without a size check is the fastest way to create returns.', 'images/blog/welcome-kits.jpg', 'Alqoud Gifts', 1, '2026-11-22 09:00:00');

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
