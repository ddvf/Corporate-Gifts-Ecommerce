"""One-off generator for seed.sql. Not part of the site."""
from datetime import datetime, timedelta
from pathlib import Path

def sql_str(value: str) -> str:
    return "'" + value.replace("\\", "\\\\").replace("'", "''") + "'"

categories = [
    ("Eco-friendly and Sustainable Gifts", "eco-friendly-and-sustainable-gifts",
     "Reusable and lower-waste gifts for teams that want practical merchandise."),
    ("Technology", "technology",
     "Chargers, audio and small electronics chosen for everyday desk and travel use."),
    ("Drinkware and Tableware", "drinkware-and-tableware",
     "Bottles, mugs and table pieces that carry a logo cleanly."),
    ("Office Essentials and Writing Instruments", "office-essentials-and-writing-instruments",
     "Pens, journals and desk tools for meetings and welcome kits."),
    ("Apparel and Headwear", "apparel-and-headwear",
     "Shirts, layers and caps for staff uniforms and event teams."),
    ("Exhibition and Conference", "exhibition-and-conference",
     "Booth essentials and visitor giveaways for shows and forums."),
    ("Combination Gift Sets", "combination-gift-sets",
     "Ready-made sets that group a few useful items into one gift."),
    ("Awards", "awards",
     "Plaques and crystal pieces for service milestones and competitions."),
    ("Travel Gear and Bags", "travel-gear-and-bags",
     "Bags and travel accessories for trips, offsites and client visits."),
    ("Personal Accessories", "personal-accessories",
     "Small everyday items people keep in a pocket or bag."),
    ("Promotional Giveaways", "promotional-giveaways",
     "Low-cost pieces for large campaigns, fairs and registration desks."),
    ("Thematic and Seasonal Gifts", "thematic-and-seasonal-gifts",
     "Seasonal boxes and pins for end-of-year and celebration moments."),
    ("Safety Gear and Utility Tools", "safety-gear-and-utility-tools",
     "High-visibility wear and compact tools for site and event crews."),
    ("Customized Gifts", "customized-gifts",
     "Pieces planned around engraving, plates and personal messages."),
    ("Active Lifestyle and Sports Gear", "active-lifestyle-and-sports-gear",
     "Light sports kit for wellness days and active teams."),
    ("Custom Bottled Water", "custom-bottled-water",
     "Labelled still and sparkling water for meetings and hospitality."),
]

brands = [
    ("Alder & Co", "alder-and-co",
     "Fictional house brand for desk, drinkware and gift sets used in this sample shop."),
    ("Vantage Mark", "vantage-mark",
     "Fictional brand for technology, travel and event merchandise in the sample catalogue."),
    ("Pebble & Pine", "pebble-and-pine",
     "Fictional brand for lower-impact materials and active-lifestyle products."),
]

products = [
    (1, 1, 3, "Recycled Cotton Tote", "recycled-cotton-tote", "ALG-001",
     "A roomy everyday tote in recycled cotton for events and retail handouts.",
     "The Recycled Cotton Tote is built for Alqoud Gifts welcome kits and exhibition bags. It has long handles, a flat base and a large front panel for a one-colour or full-colour logo.",
     "Material: Recycled cotton canvas\nCapacity: 18 litres\nHandle drop: 28 cm\nPrint area: 25 x 25 cm",
     "3.000", 1, [("Colour", ["Natural", "Forest", "Charcoal"])]),
    (2, 1, 3, "Bamboo Desk Organiser", "bamboo-desk-organiser", "ALG-002",
     "A compact bamboo caddy that keeps pens, cards and clips in one place.",
     "The Bamboo Desk Organiser suits new-joiner desks and client gifts. The grain is left visible so a small engraved mark sits cleanly on the front rail.",
     "Material: Bamboo\nCompartments: 3\nFootprint: 20 x 10 cm\nFinish: Natural oil",
     "5.000", 0, [("Finish", ["Natural bamboo"])]),
    (3, 1, 3, "Cork Notebook Set", "cork-notebook-set", "ALG-003",
     "A cork-cover notebook paired with a matching recycled-paper insert.",
     "The Cork Notebook Set is a simple writing gift with a soft cover that debosses well. The insert is refillable, so the cover stays in use after the first meeting.",
     "Cover: Cork\nSize: A5\nPages: 96 lined\nClosure: Elastic band",
     "4.500", 0, [("Colour", ["Sand", "Olive"])]),
    (4, 2, 2, "Wireless Charging Pad", "wireless-charging-pad", "ALG-004",
     "A slim pad for phones that charge without a cable on the desk.",
     "The Wireless Charging Pad is a practical technology gift for client meetings and staff kits. A logo can sit in the centre ring without covering the coil.",
     "Input: USB-C\nOutput: 10 W\nIndicator: Soft LED\nCable: 1 m included",
     "9.000", 1, [("Colour", ["Black", "White"])]),
    (5, 2, 2, "Metal USB Flash Drive", "metal-usb-flash-drive", "ALG-005",
     "A metal flash drive for press kits, proposals and event files.",
     "The Metal USB Flash Drive is small enough for a lanyard and solid enough to engrave. It is sold in three capacities so a campaign can match the file size.",
     "Interface: USB-A\nBody: Aluminium\nCap: Swivel\nEngraving: One side",
     "3.000", 0, [("Capacity", ["16GB", "32GB", "64GB"])]),
    (6, 2, 2, "Mini Bluetooth Speaker", "mini-bluetooth-speaker", "ALG-006",
     "A pocket speaker for offsites, showrooms and outdoor team days.",
     "The Mini Bluetooth Speaker pairs quickly and has a fabric grille that takes a small woven label or print. It is intended as a higher-value technology gift.",
     "Playback: Up to 8 hours\nRange: 10 metres\nWater resistance: Light splash\nCharging: USB-C",
     "12.500", 0, [("Colour", ["Slate", "Sand"])]),
    (7, 2, 2, "14 Inch Laptop Sleeve", "14-inch-laptop-sleeve", "ALG-007",
     "A padded sleeve that protects a 14 inch laptop in a commuter bag.",
     "The 14 Inch Laptop Sleeve uses a felt lining and a zip closure. The front panel is kept plain so a centred logo stays readable.",
     "Fits: 14 inch laptops\nPadding: 8 mm\nClosure: Zip\nLining: Felt",
     "7.500", 0, [("Colour", ["Navy", "Grey"])]),
    (8, 3, 1, "Matte Steel Bottle", "matte-steel-bottle", "ALG-008",
     "A double-wall steel bottle for daily use in the office or on the move.",
     "The Matte Steel Bottle is the core drinkware piece in the sample shop. The powder coat hides fingerprints and gives print and laser marks a clean edge.",
     "Material: Stainless steel\nWall: Double wall\nLid: Screw cap with carry loop\nCare: Hand wash",
     "5.500", 1, [("Colour", ["Matte Black", "Steel", "Sage"]), ("Capacity", ["500ml", "750ml"])]),
    (9, 3, 1, "Ceramic Mug", "ceramic-mug", "ALG-009",
     "A 350 ml ceramic mug for meeting rooms and staff kitchens.",
     "The Ceramic Mug has a glossy glaze and a C-handle. It is planned for a wrap print or a single logo opposite the handle.",
     "Material: Stoneware\nCapacity: 350 ml\nCare: Dishwasher safe\nPrint: Front or wrap",
     "3.000", 0, [("Colour", ["White", "Ink"])]),
    (10, 3, 1, "Double Wall Tumbler", "double-wall-tumbler", "ALG-010",
     "A tumbler with a sip lid for desks, site visits and car cup holders.",
     "The Double Wall Tumbler keeps a hot or cold drink separated from the outer wall. The sleeve area is left clear for a name or logo.",
     "Capacity: 400 ml\nLid: Slide sip lid\nWall: Double wall\nBase: Non-slip ring",
     "4.500", 0, [("Colour", ["Copper", "Black"])]),
    (11, 3, 1, "Glass Carafe Set", "glass-carafe-set", "ALG-011",
     "A one litre carafe with two tasting glasses for hospitality suites.",
     "The Glass Carafe Set is a tabletop gift for boardrooms and partner visits. A small etched mark on the carafe replaces a large printed logo.",
     "Carafe: 1 litre glass\nGlasses: 2 x 250 ml\nStopper: Solid wood\nMarking: Etch on carafe",
     "10.000", 0, [("Size", ["1 litre"])]),
    (12, 4, 1, "Brass Ballpoint Pen", "brass-ballpoint-pen", "ALG-012",
     "A weighted brass pen for signing folders and executive kits.",
     "The Brass Ballpoint Pen writes with a smooth click action and can be laser-marked on the clip or barrel. It is refillable after the first insert runs out.",
     "Material: Brass\nAction: Click\nRefill: Standard ballpoint\nMarking: Barrel or clip",
     "3.500", 0, [("Ink", ["Blue", "Black"])]),
    (13, 4, 1, "Hardcover Journal", "hardcover-journal", "ALG-013",
     "An A5 hardcover journal with a ribbon and an elastic closure.",
     "The Hardcover Journal is a quiet gift for workshops and planning days. The cover cloth takes foil stamping, and the first page can carry a short welcome line.",
     "Size: A5\nPages: 192 lined\nPaper: 100 gsm\nExtras: Ribbon and elastic",
     "3.500", 1, [("Colour", ["Navy", "Burgundy"])]),
    (14, 5, 1, "Classic Polo Shirt", "classic-polo-shirt", "ALG-014",
     "A cotton pique polo for staff uniforms, volunteers and client events.",
     "The Classic Polo Shirt uses a rib collar and a three-button placket. Embroidery sits on the left chest, with an optional mark on the sleeve.",
     "Fabric: Cotton pique\nFit: Regular\nPlacket: 3 button\nDecoration: Embroidery",
     "8.000", 0, [("Colour", ["White", "Navy", "Black"]), ("Size", ["S", "M", "L", "XL"])]),
    (15, 5, 1, "Cotton Cap", "cotton-cap", "ALG-015",
     "A six-panel cotton cap with a pre-curved brim.",
     "The Cotton Cap is an easy headwear add-on for outdoor events. The front panel is structured so embroidery stays flat.",
     "Panels: 6\nClosure: Fabric strap\nBrim: Pre-curved\nDecoration: Front embroidery",
     "3.000", 0, [("Colour", ["Black", "Khaki"])]),
    (16, 5, 1, "Fleece Zip Jacket", "fleece-zip-jacket", "ALG-016",
     "A mid-layer fleece for cooler event days and site walkthroughs.",
     "The Fleece Zip Jacket has a full zip, two zip pockets and a stand collar. A small chest mark is enough; large prints are better on the back.",
     "Fabric: Polyester fleece\nPockets: 2 zip pockets\nCuffs: Elastic\nDecoration: Chest or back",
     "15.000", 0, [("Colour", ["Charcoal", "Navy"]), ("Size", ["S", "M", "L", "XL"])]),
    (17, 6, 2, "Retractable Banner Stand", "retractable-banner-stand", "ALG-017",
     "A single-sided banner stand for reception desks and small booths.",
     "The Retractable Banner Stand packs into the included bag and sets up without tools. The graphic is a separate print, so the hardware can be reused.",
     "Graphic size: 85 x 200 cm\nBase: Aluminium cassette\nPole: Telescopic\nBag: Included",
     "18.500", 0, [("Size", ["85 x 200 cm"])]),
    (18, 6, 2, "Lanyard and Badge Set", "lanyard-and-badge-set", "ALG-018",
     "A dyed lanyard with a badge holder for delegates and staff.",
     "The Lanyard and Badge Set is priced for large conference runs. The strap can be printed on one or both sides, and the holder fits a standard insert.",
     "Width: 20 mm\nSafety: Breakaway clip\nHolder: Clear portrait\nPrint: One or both sides",
     "2.000", 0, [("Colour", ["Black", "Royal Blue", "Red"])]),
    (19, 7, 1, "Welcome Desk Set", "welcome-desk-set", "ALG-019",
     "A notebook, pen and mug packed together for a first-week welcome.",
     "The Welcome Desk Set groups three everyday pieces in one box. Alqoud Gifts sample copy on the belly band can be replaced with the client name.",
     "Includes: Journal, pen and mug\nBox: Rigid mailer\nBand: Printed belly band\nLead time note: Allow time for marking",
     "11.500", 1, [("Theme", ["Neutral", "Forest"])]),
    (20, 7, 2, "Traveller Gift Box", "traveller-gift-box", "ALG-020",
     "A sleeve, passport wallet and tumbler packed for people who travel for work.",
     "The Traveller Gift Box is a higher-value set for offsites and partner trips. Each item can share one logo treatment so the set feels consistent.",
     "Includes: Sleeve, wallet and tumbler\nBox: Magnetic lid\nInsert: Recycled paper\nBranding: Shared logo mark",
     "16.500", 0, [("Theme", ["City", "Coast"])]),
    (21, 7, 1, "Executive Stationery Set", "executive-stationery-set", "ALG-021",
     "A pen, card holder and journal in a presentation box.",
     "The Executive Stationery Set is aimed at leadership gifts and contract signings. The box lid has space for a short foil line.",
     "Includes: Pen, card holder and journal\nBox: Hinged lid\nLining: Suede-feel\nMarking: Foil on lid",
     "14.000", 0, [("Colour", ["Black", "Navy"])]),
    (22, 8, 1, "Crystal Rectangle Award", "crystal-rectangle-award", "ALG-022",
     "A clear optical crystal block for annual awards and retirements.",
     "The Crystal Rectangle Award is polished on the faces and frosted on the engraving panel. Names and a short citation are engraved, not printed.",
     "Material: Optical crystal\nEngraving: Front panel\nBase: Integrated\nPacking: Gift carton",
     "9.500", 0, [("Size", ["15 cm", "20 cm"])]),
    (23, 8, 1, "Walnut Plaque", "walnut-plaque", "ALG-023",
     "A walnut plaque with a metal plate for service awards.",
     "The Walnut Plaque hangs or stands. The plate is printed or engraved with the recipient, the date and a one-line reason for the award.",
     "Body: Walnut\nPlate: Brushed metal\nDisplay: Wall or easel\nPlate colour: Silver tone",
     "7.500", 0, [("Size", ["A5", "A4"])]),
    (24, 9, 2, "Cabin Duffel", "cabin-duffel", "ALG-024",
     "A cabin-sized duffel with a shoe pocket for short work trips.",
     "The Cabin Duffel has carry handles and a detachable shoulder strap. A woven label or embroidery works better than a large screen print on this fabric.",
     "Volume: 35 litres\nPocket: Shoe pocket\nStrap: Detachable\nFabric: Recycled polyester",
     "17.000", 0, [("Colour", ["Black", "Olive"])]),
    (25, 9, 2, "RFID Passport Wallet", "rfid-passport-wallet", "ALG-025",
     "A slim wallet that holds a passport, cards and a boarding pass.",
     "The RFID Passport Wallet blocks casual card skimming and closes with a snap. Debossed initials or a small logo fit the front cover.",
     "Holds: Passport and 4 cards\nClosure: Snap\nLining: RFID blocking\nMarking: Deboss",
     "4.500", 1, [("Colour", ["Tan", "Black"])]),
    (26, 10, 1, "Leather Card Holder", "leather-card-holder", "ALG-026",
     "A four-card holder that slips into a jacket pocket.",
     "The Leather Card Holder is a small personal gift with a smooth front for foil or blind deboss. It is not a full wallet, so the gift stays light.",
     "Capacity: 4 cards\nMaterial: PU leather\nClosure: Open sides\nMarking: Front cover",
     "4.000", 0, [("Colour", ["Black", "Cognac"])]),
    (27, 10, 1, "Compact Umbrella", "compact-umbrella", "ALG-027",
     "A folding umbrella with a sleeve for conference bags.",
     "The Compact Umbrella opens to a standard canopy and folds into a matching sleeve. A logo can be printed on a canopy panel and on the sleeve.",
     "Fold: 3 stage\nCanopy: Pongee\nHandle: Soft grip\nSleeve: Included",
     "3.500", 0, [("Colour", ["Navy", "Black"])]),
    (28, 11, 2, "Round Button Badge", "round-button-badge", "ALG-028",
     "A pin-back button for campaigns that need a high quantity.",
     "The Round Button Badge is a classic giveaway for registrations and school or community days. Artwork should stay simple so it reads at arm's length.",
     "Back: Metal pin\nFace: Mylar coated\nPacking: Bulk bag\nArtwork: Full colour",
     "0.950", 0, [("Size", ["25 mm", "38 mm", "58 mm"])]),
    (29, 11, 2, "Round Stress Ball", "round-stress-ball", "ALG-029",
     "A soft round stress ball for desks and exhibition bowls.",
     "The Round Stress Ball is inexpensive, light to ship and easy to print in one colour. It works best as a high-volume promotional giveaway.",
     "Material: Polyurethane foam\nShape: Round\nPrint: One colour\nPacking: Bulk",
     "1.000", 0, [("Colour", ["Blue", "Green", "Yellow"])]),
    (30, 11, 2, "Stylus Keyring", "stylus-keyring", "ALG-030",
     "A metal keyring with a soft stylus tip for touch screens.",
     "The Stylus Keyring is a small add-on for lanyards and conference wallets. Laser marking on the barrel stays readable at this size.",
     "Tip: Soft stylus\nRing: Split ring\nBody: Metal\nMarking: Laser",
     "1.500", 0, [("Colour", ["Black", "Silver"])]),
    (31, 12, 1, "Year-End Celebration Box", "year-end-celebration-box", "ALG-031",
     "A seasonal box with a tumbler, notebook and wrapped sweets.",
     "The Year-End Celebration Box is a sample seasonal gift for December client drops. The outer sleeve can carry the year and a short thank-you line.",
     "Includes: Tumbler, notebook and sweets\nSleeve: Seasonal print\nSweets: Individually wrapped\nBox: Rigid",
     "12.500", 0, [("Theme", ["Gold", "Forest green"])]),
    (32, 12, 1, "Celebration Lapel Pin Set", "celebration-lapel-pin-set", "ALG-032",
     "A pair of lapel pins for staff to wear during a celebration week.",
     "The Celebration Lapel Pin Set ships as two pins on a card. The shape in this sample is a simple circle so a monogram stays clear.",
     "Quantity: 2 pins\nBacking: Butterfly clutch\nCard: Printed\nFinish: Plated",
     "2.500", 0, [("Finish", ["Gold tone", "Silver tone"])]),
    (33, 13, 2, "Reflective Safety Vest", "reflective-safety-vest", "ALG-033",
     "A lightweight vest with reflective bands for site tours and road events.",
     "The Reflective Safety Vest is for visitors and crews who need to be seen. A logo can be printed on the chest if it does not cover the reflective bands.",
     "Fabric: Polyester mesh\nClosure: Front zip\nBands: Reflective\nStandard note: Confirm local site rules before use",
     "3.500", 0, [("Colour", ["Yellow", "Orange"]), ("Size", ["M", "L", "XL"])]),
    (34, 13, 2, "Multi-tool Keychain", "multi-tool-keychain", "ALG-034",
     "A pocket multi-tool with a knife-free bit set for everyday fixes.",
     "The Multi-tool Keychain includes a small set of bits and a carabiner. It avoids a blade so it is easier to hand out at events. The body can be laser-marked.",
     "Tools: Screw bits and opener\nBlade: None\nClip: Carabiner\nMarking: Laser on body",
     "4.000", 0, [("Finish", ["Steel", "Black"])]),
    (35, 14, 1, "Engraved Metal Card", "engraved-metal-card", "ALG-035",
     "A metal contact card engraved with a name, role and phone number.",
     "The Engraved Metal Card is a customized alternative to a paper business card. Each card is marked to order, so the sample shop treats the line as a made-to-brief gift.",
     "Material: Stainless steel\nSize: Card size\nEngraving: Front face\nEdge: Brushed",
     "5.000", 1, [("Finish", ["Silver", "Black"])]),
    (36, 14, 1, "Photo Frame with Plate", "photo-frame-with-plate", "ALG-036",
     "A desk frame with a metal plate for a name, date or short message.",
     "The Photo Frame with Plate is for retirements, project completions and team photos. The plate is separate from the image so the message can be set without reprinting the photo.",
     "Opening: Glass\nStand: Desk strut\nPlate: Engraved metal\nBacking: Easy open",
     "7.000", 0, [("Size", ["5 x 7 inch", "8 x 10 inch"])]),
    (37, 15, 3, "Gym Drawstring Bag", "gym-drawstring-bag", "ALG-037",
     "A light drawstring bag for kits, towels and event fitness days.",
     "The Gym Drawstring Bag is easy to pack flat and print in one or two colours. It is part of the active-lifestyle range rather than a heavy travel bag.",
     "Fabric: Polyester\nClosure: Drawcord\nPocket: Front slip\nPrint: One or two colours",
     "2.500", 0, [("Colour", ["Black", "Green"])]),
    (38, 15, 3, "Stainless Sports Bottle", "stainless-sports-bottle", "ALG-038",
     "A sports bottle with a flip spout for training and wellness events.",
     "The Stainless Sports Bottle is lighter in the hand than the desk bottle and uses a sports lid. A wrap print works around the centre band.",
     "Lid: Flip spout\nBody: Stainless steel\nCarry: None\nCare: Hand wash",
     "4.000", 0, [("Colour", ["Blue", "Silver"]), ("Capacity", ["600ml", "800ml"])]),
    (39, 16, 1, "Still Water Labelled Case", "still-water-labelled-case", "ALG-039",
     "A case of still water with a custom label for meetings and receptions.",
     "The Still Water Labelled Case uses a plain bottle so the label does the branding. Labels in this sample are full colour and wrap most of the bottle.",
     "Water: Still\nBottle: 330 ml\nLabel: Full colour wrap\nStorage: Cool and dry",
     "4.500", 0, [("Pack", ["12 x 330 ml", "24 x 330 ml"])]),
    (40, 16, 1, "Sparkling Water Labelled Case", "sparkling-water-labelled-case", "ALG-040",
     "A case of sparkling water with the same label system as the still water.",
     "The Sparkling Water Labelled Case gives hospitality teams a second option without a second label design. Bottle size and case counts match the still water line.",
     "Water: Sparkling\nBottle: 330 ml\nLabel: Full colour wrap\nStorage: Cool and dry",
     "5.500", 1, [("Pack", ["12 x 330 ml", "24 x 330 ml"])]),
]

posts = [
    ("How to choose corporate gifts people keep",
     "how-to-choose-corporate-gifts-people-keep",
     "A short guide to picking gifts that get used after the event, instead of gifts that sit in a drawer.",
     "Start with the moment. A conference badge needs to be cheap and light. A client thank-you can cost more and should feel specific.\n\n"
     "Then check three things: will the person use it in a normal week, is there a clear place for the logo, and can you deliver the quantity on time? Alqoud Gifts uses those three questions before a quote is built.\n\n"
     "Useful beats novel. Bottles, notebooks and chargers win because they already have a job. A gift with no job is the one most likely to be left behind.\n\n"
     "Finally, match the gift to the relationship. Staff kits can be consistent. Leadership gifts can be fewer and more carefully finished. The same catalogue can serve both if the sets are planned that way.",
     "images/blog/choose-gifts.jpg", "2026-11-02 09:00:00"),
    ("Planning branded merchandise for a conference",
     "planning-branded-merchandise-for-a-conference",
     "What to order, when to order it, and what to leave out of a conference merchandise plan.",
     "Count the people first. Delegates, speakers, staff and a small spare pile are four different numbers. Ordering one round quantity for all of them usually wastes the expensive items.\n\n"
     "Lanyards, badges and a simple giveaway cover almost everyone. Save bottles, notebooks and tech gifts for speakers, sponsors and the staff who are on site all week.\n\n"
     "Artwork should be locked before production, not during it. A late logo file is the most common reason a stand opens with plain lanyards.\n\n"
     "Pack a small repair kit for the booth: extra badges, spare lanyards and a few unmarked items. Alqoud Gifts recommends that spare pile in every conference quote.",
     "images/blog/conference-merchandise.jpg", "2026-11-08 09:00:00"),
    ("Sustainable gifting for modern teams",
     "sustainable-gifting-for-modern-teams",
     "Lower-waste gifting is mostly about choosing items people already need.",
     "A recycled tote only helps if someone carries it. A bamboo organiser only helps if it replaces a plastic cup of pens. The material is the second decision, after use.\n\n"
     "Ask suppliers what the item is made from, whether a part can be refilled, and how it should be packed. A glass carafe in a huge foam carton can undo the point of the gift.\n\n"
     "Alqoud Gifts groups lower-impact products under Eco-friendly and Sustainable Gifts so teams can browse them together. They are still normal catalogue items, with normal logo areas.\n\n"
     "Be honest on the product page. Say recycled cotton if that is the cloth. Do not stretch a single material claim across a whole gift set.",
     "images/blog/sustainable-gifting.jpg", "2026-11-12 09:00:00"),
    ("A simple guide to logo placement",
     "a-simple-guide-to-logo-placement",
     "Where a mark should sit on bottles, shirts, notebooks and small giveaways.",
     "One clear mark is better than four faint ones. Pick the surface people actually see: the chest of a polo, the front of a notebook, the centre of a bottle.\n\n"
     "Leave a margin. Embroidery that runs into a seam, and print that touches a lid thread, both look unfinished. The product page options do not replace a quick mockup.\n\n"
     "Small metal items such as pens and keyrings should be laser-marked or debossed. A full-colour print on a tiny barrel usually turns to a blur.\n\n"
     "Send the logo as a vector, with the colour values written down. Alqoud Gifts can then keep the same mark consistent across a shirt, a bottle and a box.",
     "images/blog/logo-placement.jpg", "2026-11-18 09:00:00"),
    ("Welcome kits for new employees",
     "welcome-kits-for-new-employees",
     "A practical first-week kit is more welcome than a single novelty item.",
     "A new colleague needs something for the desk, something to write with, and something to drink from. That is why the sample Welcome Desk Set pairs a journal, a pen and a mug.\n\n"
     "Add the person by name on a card or a band. The products can stay standard while the note makes the kit feel individual.\n\n"
     "Order against confirmed start dates, with a small buffer for last-minute joiners. Kits that arrive a week late miss the point.\n\n"
     "Keep a stored list of sizes if the kit later grows to include a polo or a jacket. Apparel without a size check is the fastest way to create returns.",
     "images/blog/welcome-kits.jpg", "2026-11-22 09:00:00"),
]

start = datetime(2026, 10, 17, 9, 0, 0)
lines = []
lines.append("-- Sample catalogue for the Alqoud Gifts shop.")
lines.append("-- 16 categories, 3 fictional brands, 40 products, 5 published blog posts.")
lines.append("-- Image paths are placeholders. The design team supplies the real files.")
lines.append("-- Safe to re-run on a database that only contains this catalogue.")
lines.append("")
lines.append("USE shop;")
lines.append("SET NAMES utf8mb4;")
lines.append("SET FOREIGN_KEY_CHECKS = 0;")
lines.append("TRUNCATE TABLE reviews;")
lines.append("TRUNCATE TABLE product_options;")
lines.append("TRUNCATE TABLE product_images;")
lines.append("TRUNCATE TABLE products;")
lines.append("TRUNCATE TABLE blog_posts;")
lines.append("TRUNCATE TABLE brands;")
lines.append("TRUNCATE TABLE categories;")
lines.append("SET FOREIGN_KEY_CHECKS = 1;")
lines.append("")
lines.append("INSERT INTO categories (id, name, slug, description, image_path, sort_order) VALUES")
cat_rows = []
for i, (name, slug, description) in enumerate(categories, start=1):
    cat_rows.append(
        f"({i}, {sql_str(name)}, {sql_str(slug)}, {sql_str(description)}, {sql_str('images/categories/' + slug + '.jpg')}, {i})"
    )
lines.append(",\n".join(cat_rows) + ";")
lines.append("")
lines.append("INSERT INTO brands (id, name, slug, description, logo_path, sort_order) VALUES")
brand_rows = []
for i, (name, slug, description) in enumerate(brands, start=1):
    brand_rows.append(
        f"({i}, {sql_str(name)}, {sql_str(slug)}, {sql_str(description)}, {sql_str('images/brands/' + slug + '.png')}, {i})"
    )
lines.append(",\n".join(brand_rows) + ";")
lines.append("")
lines.append("INSERT INTO products (id, category_id, brand_id, name, slug, sku, short_description, description, specifications, price, is_new, is_active, created_at) VALUES")
product_rows = []
for product in products:
    pid, cat, brand, name, slug, sku, short, description, specs, price, is_new, options = product
    created = (start + timedelta(days=pid - 1)).strftime("%Y-%m-%d %H:%M:%S")
    product_rows.append(
        "(" + ", ".join([
            str(pid), str(cat), str(brand), sql_str(name), sql_str(slug), sql_str(sku),
            sql_str(short), sql_str(description), sql_str(specs), price, str(is_new), "1",
            sql_str(created),
        ]) + ")"
    )
lines.append(",\n".join(product_rows) + ";")
lines.append("")
lines.append("INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary) VALUES")
image_rows = []
for product in products:
    pid, _, _, name, slug, *_rest = product
    image_rows.append(
        f"({pid}, {sql_str('images/products/' + slug + '-1.jpg')}, {sql_str(name + ', main view')}, 0, 1)"
    )
    image_rows.append(
        f"({pid}, {sql_str('images/products/' + slug + '-2.jpg')}, {sql_str(name + ', detail view')}, 1, 0)"
    )
lines.append(",\n".join(image_rows) + ";")
lines.append("")
lines.append("INSERT INTO product_options (product_id, option_name, option_value, sort_order) VALUES")
option_rows = []
for product in products:
    pid = product[0]
    options = product[11]
    order = 0
    for option_name, values in options:
        for value in values:
            option_rows.append(
                f"({pid}, {sql_str(option_name)}, {sql_str(value)}, {order})"
            )
            order += 1
lines.append(",\n".join(option_rows) + ";")
lines.append("")
lines.append("INSERT INTO blog_posts (title, slug, excerpt, content, image_path, author, is_published, published_at) VALUES")
post_rows = []
for title, slug, excerpt, content, image, published in posts:
    post_rows.append(
        "(" + ", ".join([
            sql_str(title), sql_str(slug), sql_str(excerpt), sql_str(content),
            sql_str(image), sql_str("Alqoud Gifts"), "1", sql_str(published),
        ]) + ")"
    )
lines.append(",\n".join(post_rows) + ";")
lines.append("")

lines.append("""INSERT INTO reviews (product_id, name, rating, comment, created_at)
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
WHERE p.is_active = 1;""")
lines.append("")
text = "\n".join(lines)
seed_path = Path(__file__).resolve().parents[1] / "seed.sql"
text += "\n" + (seed_path.parent / "migrations/003_catalogue.sql").read_text(encoding="utf-8")
text += "\n" + (seed_path.parent / "migrations/004_catalogue_photos.sql").read_text(encoding="utf-8")
text += "\n" + (seed_path.parent / "migrations/005_catalogue_prices.sql").read_text(encoding="utf-8")
text += "\n" + (seed_path.parent / "migrations/007_house_catalogue.sql").read_text(encoding="utf-8")
text += "\n" + (seed_path.parent / "migrations/008_clip_on_work_light.sql").read_text(encoding="utf-8")
seed_path.write_text(text, encoding="utf-8")
print(f"products={len(products)} categories={len(categories)} brands={len(brands)} posts={len(posts)} bytes={len(text.encode('utf-8'))}")
from collections import Counter
print(Counter(p[1] for p in products))
