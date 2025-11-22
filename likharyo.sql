CREATE DATABASE likharyo_db;


CREATE TABLE shops (
    shop_id SERIAL PRIMARY KEY,
    shop_name VARCHAR(255) UNIQUE,
    shop_category VARCHAR(255),
    shop_description TEXT
);


CREATE TABLE artisans (
    artisan_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    username VARCHAR(255),
    email VARCHAR(255),
    shop_id INT REFERENCES shops(shop_id)
);


CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    shop_id INT REFERENCES shops(shop_id),
    product_code VARCHAR(50),
    product_name VARCHAR(255),
    product_description TEXT,
    product_price VARCHAR(50),
    product_photo_link TEXT
);

INSERT INTO shops (shop_name, shop_category, shop_description) VALUES
('The Zia Clay Studio', 'Home & Functional Ceramics', 
  'Preserving the legacy of Pampanga in modern form. We fuse age-old Kapampangan hand-building techniques with contemporary design. Every piece carries the intentional mark of human hands, ensuring that our heritage and the warmth of tradition enrich your modern home.'),
('Althea''s Knit & Knot', 'Sustainable Textiles & Fiber Art', 
  'Knitting therapy into every stitch. Our throws and accessories are created with mindfulness, offering comfort and peace (Kapayapaan). Choosing our fiber art supports mothers who turn anxiety into beautiful, therapeutic, handcrafted textile works.'),
('Kai''s Minimalist Wood', 'Leather & Wood Goods', 
  'Sustainable elegance from salvaged history. We refuse waste, creating minimalist designs solely from reclaimed Philippine hardwoods. Our commitment is to honesty, integrity, and building heirloom pieces that respect the material and last a lifetime.'),
('Maëlys Fabric & Thread', 'Sustainable Textiles & Fiber Art', 
  'Where patience is the medium. We specialize in intricate embroidery, dedicating over a hundred hours to capturing the detail of local flora and fauna. Buy the passage of time—a tangible tribute to Filipino nature and slow, devotional craftsmanship.'),
('Ethan''s Leather Works', 'Leather & Wood Goods', 
  'Heirlooms built to defy fast fashion. Hand-stitched in Marikina using only honest, vegetable-tanned leather. We offer a lifetime repair guarantee because we believe true quality is a promise of enduring companionship, not disposable trends.'),
('Zoey''s Resin Gems', 'Personal Accessories & Jewelry', 
  'Immortality for nature''s most delicate moments. I collect and preserve tiny elements of the Philippine wilderness—petals, moss, sand—in crystal-clear resin. Wear a micro-museum, a timeless piece of our islands’ fleeting beauty.'),
('Liam Letterpress Studio', 'Fine Art & Stationery', 
  'Reviving the luxurious, tactile art of communication. We use antique presses to create stationery with a deep, physical impression. Choose the deliberate, soulful elegance of letterpress over the flatness of digital speed.'),
('Luna & Stars Jewelry', 'Personal Accessories & Jewelry', 
  'Jewelry as a personal celestial map. We hand-set precious stones to replicate your birth constellation or a significant moon phase. Our pieces are more than adornment; they are deeply personal talismans that track your unique cosmic history.'),
('Cielo Aromatic Crafts', 'Aromatics & Wellness', 
  'The authentic scent of the Philippines, bottled. We reject synthetics, using natural waxes and local oils to capture the real aromas of Sampaguita, sea air, and earth. Light a true olfactory journey back to your favorite Filipino memory.'),
('Nico''s Wheel & Glaze', 'Home & Functional Ceramics', 
  'Embracing Wabi-Sabi: The beauty of the human touch. I hand-throw every ceramic piece, celebrating the slight wobble and unique glaze crackle that a machine would reject. Choose character and honest form over cold, factory perfection.'),
('Skye and Stitch', 'Sustainable Textiles & Fiber Art', 
  'Giving history a second life. We meticulously deconstruct and reassemble damaged Barongs and vintage textiles into modern accessories. Our craft is a beautiful stand against textile waste and a celebration of rebirth.'),
('Amari Fine Filigree', 'Personal Accessories & Jewelry', 
  'Funding the survival of a national treasure. My jewelry uses centuries-old Filigree techniques, meticulously twisting metal threads by hand. You are investing in the survival of a beautiful, vanishing Filipino heritage craft.'),
('Chloe''s Comfort Quilt', 'Heirloom & Custom Gifts', 
  'Stitching family memories into lasting comfort. Our quilts are designed as heavy, comforting heirlooms, combining fabric scraps that represent shared history. We offer a generational embrace, built to gather memories for decades.'),
('Javi Custom Furniture', 'Leather & Wood Goods', 
  'Heirloom quality built with necessary patience. I refuse to compromise on the time required for perfection. We hand-sand and join every piece to create resilient, soulful furniture—a quiet stand against disposable consumerism.'),
('Ava’s Painted Stones', 'Fine Art & Stationery', 
  'Finding art in the unexpected, natural canvas. I use perfectly shaped river stones as my medium for detailed miniature landscapes. My work reminds you that profound beauty can be found anywhere, even in a simple rock underfoot.'),
('Xander''s Modern Macrame', 'Sustainable Textiles & Fiber Art', 
  'Translating rhythm and feeling into geometric form. I specialize in complex macrame patterns, creating texture and structure that appeal to all the senses. Experience the quiet strength and sophistication of the knotted human hand.'),
('Freya''s Earthy Trinkets', 'Home & Functional Ceramics', 
  'Honest forms, perfectly imperfect. Using natural clay, my pieces bear the clear, unpolished marks of my fingertips. I invite you to embrace the authenticity and slight irregularity that makes handmade items feel truly warm and personal.'),
('Zen Paper Art', 'Fine Art & Stationery', 
  'Where focused patience meets extraordinary detail. My complex 3D art is created by meticulously folding thousands of paper strips. Choose this art as a visual journey toward mindfulness and appreciation for astonishing, dedicated craft.'),
('Elio''s Light & Resin', 'Heirloom & Custom Gifts', 
  'Illuminating your personal history. I create bespoke lamps by embedding your most sentimental mementos (keys, flowers, trinkets) in clear resin. Turn your most cherished memories into the brightest, most beautiful source of light in your home.'),
('Mila Handmade Soaps', 'Aromatics & Wellness', 
  'Mother''s love and purity in every bar. My cold-process soaps grew from a necessity to provide safe, natural care for my family. We use pure, local ingredients to offer you relief, nourishing care, and absolute peace of mind.');


INSERT INTO artisans (name, username, email, shop_id) VALUES
('Zia Gonzales', 'ZiaMadePH', 'Zia.Designs.Co@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'The Zia Clay Studio')),
('Althea Ramos', 'AltheaCreates', 'Althea.Artisan@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Althea''s Knit & Knot')),
('Kai Tan', 'KaiGoods', 'Kai.Handcrafted@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Kai''s Minimalist Wood')),
('Maelys santos', 'MaelysWeave', 'Maelys.Home@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Maëlys Fabric & Thread')),
('Ethan Lopez', 'EthanLeather', 'Ethan.Made.PH@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Ethan''s Leather Works')),
('Zoey Villanueva', 'ZoeyAtbp', 'Zoey.Designs.PH@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Zoey''s Resin Gems')),
('Liam De La Cruz', 'LiamPrint', 'Liam.Press.Co@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Liam Letterpress Studio')),
('Luna Reyes', 'LunaCrafted', 'Luna.Reyes.Goods@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Luna & Stars Jewelry')),
('Cielo Mendoza', 'CieloScents', 'Cielo.Candle.Co@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Cielo Aromatic Crafts')),
('Nico Lim', 'NicoCeramics', 'Nico.Pottery@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Nico''s Wheel & Glaze')),
('Skye Garcia', 'SkyeTextile', 'Skye.Handloom@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Skye and Stitch')),
('Amari Dela Rosa', 'AmariMetals', 'Amari.Jewelry@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Amari Fine Filigree')),
('Chloe Aquino', 'ChloeQuilts', 'Chloe.Stitches@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Chloe''s Comfort Quilt')),
('Javi Torres', 'JaviBuilds', 'Javi.Woodworks@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Javi Custom Furniture')),
('Ava Salazar', 'AvaPaints', 'Ava.Watercolor.Art@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Ava’s Painted Stones')),
('Xander Bautista', 'XanderWares', 'Xander.Artisan@email.email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Xander''s Modern Macrame')),
('Freya Castro', 'FreyaClay', 'Freya.Handmade.Co@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Freya''s Earthy Trinkets')),
('Zen Ramos', 'ZenCraftsMNL', 'Zen.Studio.Ramos@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Zen Paper Art')),
('Elio Fernandez', 'ElioLighting', 'Elio.Lamp.Design@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Elio''s Light & Resin')),
('Mila Corpuz', 'MilaKape', 'Mila.Esstials@email.com', (SELECT shop_id FROM shops WHERE shop_name = 'Mila Handmade Soaps'));


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(1, '1.1', 'Lola''s Legacy Coffee Mug', 'Hand-coiled mug using Kapampangan technique, finished in a smooth, modern white glaze. Perfectly weighted for comfort.', '₱850', NULL),
(1, '1.2', 'Pampanga Sunrise Pinch Bowl', 'Set of three small, earthy bowls, ideal for condiments or spices. Features exposed terracotta clay along the base.', '₱1,200', NULL),
(1, '1.3', 'Heritage Coil-Built Vase', 'Tall, structural vase built entirely by hand-coiling. A statement piece that bridges ancient craft and modern interior design.', '₱4,500', NULL),
(1, '1.4', 'The Zia Signature Dinner Plate', 'Large, flat plate with a subtle, intentional irregularity in the rim, glazed in deep, matte forest green.', '₱1,500', NULL),
(1, '1.5', 'Earth''s Embrace Incense Holder', 'A small, organic piece designed to hold burning incense, inspired by the curvature of clay as it dries.', '₱650', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(2, '2.1', '''Kapayapaan'' Weighted Throw', 'A large, densely knit throw blanket designed for comfort and anxiety relief. Crafted with therapeutic, repetitive stitches.', '₱7,800', NULL),
(2, '2.2', '''Hinga'' Meditation Mat', 'A circular, crocheted mat made from recycled cotton rope, offering a soft, textured space for breathing and mindfulness.', '₱3,200', NULL),
(2, '2.3', 'Resilience Texture Pillow Cover', 'A decorative cushion cover with intricate cable-knit patterns symbolizing strength and recovery.', '₱1,800', NULL),
(2, '2.4', 'Therapy Yarn Keychain Set', 'Small, woven keychains made from yarn scraps. A pocket-sized reminder to pause and breathe.', '₱750', NULL),
(2, '2.5', 'Moms'' Collaborative Shawl', 'A lightweight shawl featuring panels knit by three different mothers, symbolizing community and shared purpose.', '₱4,500', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(3, '3.1', 'The Architect''s Desk Organizer', 'Minimalist organizer made from reclaimed Narra wood. Features clean lines and multiple slots for essentials.', '₱2,900', NULL),
(3, '3.2', 'Honest Scrap Coaster Set', 'Set of four coasters made entirely from wood offcuts and construction waste.', '₱1,100', NULL),
(3, '3.3', 'Enduring Elegance Cutting Board', 'Solid block cutting board made from a single piece of reclaimed Philippine hardwood.', '₱3,500', NULL),
(3, '3.4', 'Recycled Timber Catchall Tray', 'A simple, wide, low-profile tray for keys, phones, or wallet.', '₱2,100', NULL),
(3, '3.5', 'Zero-Waste Planter Stand', 'Small, sturdy platform made from construction scrap, designed to elevate a ceramic planter.', '₱1,600', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(4, '4.1', '100-Hour Waling-Waling Art', 'Intricate museum-quality embroidery capturing the vibrant life of the Philippine orchid. Certificate guarantees 100+ working hours.', '₱9,500', NULL),
(4, '4.2', 'Patient Stitch Bird Brooch', 'A tiny, highly detailed, hand-stitched brooch featuring a native Philippine bird.', '₱1,900', NULL),
(4, '4.3', 'Fauna Tapestry Wall Hanging', 'A medium-sized textile piece depicting a lush forest scene, created using hundreds of thousands of individual stitches.', '₱14,000', NULL),
(4, '4.4', 'The Devotional Bookmark', 'A thin fabric bookmark featuring a miniature, precise floral embroidery.', '₱650', NULL),
(4, '4.5', 'Monochrome Insect Study', 'A small, black and white embroidery piece studying the geometry of a local insect.', '₱3,800', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(5, '5.1', 'Marikina Heirloom Bifold Wallet', 'Hand saddle-stitched wallet made from vegetable-tanned cowhide. Designed to last decades, guaranteed for life.', '₱3,400', NULL),
(5, '5.2', 'The Traveler''s Sentinel Pouch', 'A rugged, compact zippered pouch ideal for cables, passports, or small tools. Ages beautifully with use.', '₱4,100', NULL),
(5, '5.3', 'Legacy Full-Grain Belt', 'A simple, durable leather belt cut from a single, high-quality hide, finished with a solid brass buckle.', '₱3,800', NULL),
(5, '5.4', 'Desk Mat of Durability', 'A large, thick leather mat for the desktop, providing a smooth workspace and protecting the desk underneath.', '₱6,200', NULL),
(5, '5.5', 'Personalized Cable Keeper Set', 'Set of three small leather snaps to manage wires and cables. Monogramming available.', '₱1,050', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(6, '6.1', 'Immortality Petal Pendant', 'A single, vibrant petal from a Philippine orchid, perfectly suspended in a clear, round resin necklace.', '₱2,200', NULL),
(6, '6.2', 'Palawan Sand Micro-Landscape Ring', 'A ring featuring tiny layers of sand, moss, and shells, creating a miniature world sealed within the resin dome.', '₱1,950', NULL),
(6, '6.3', 'Ephemeral Beauty Stud Earrings', 'Tiny stud earrings featuring preserved moss and gold leaf, capturing the fleeting greenness of the wilderness.', '₱1,400', NULL),
(6, '6.4', 'Botanical Micro-Museum Coasters', 'Set of four clear resin coasters embedded with dried ferns and flowers.', '₱3,800', NULL),
(6, '6.5', 'Oceanic Flow Hair Pin', 'A long hair pin with blue-tinted resin embedded with seafoam and beach-combed elements.', '₱1,650', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(7, '7.1', 'The Tactile Thank You Card Set', 'A set of 10 thank you cards printed on thick cotton paper, featuring a deep, satisfying impression.', '₱1,800', NULL),
(7, '7.2', '''Slower is Soulful'' Art Print', 'A small, black and white quote print affirming the value of slow craft.', '₱1,500', NULL),
(7, '7.3', 'Hand-Fed Custom Stationery', 'Personalized letterhead and envelopes, individually hand-fed through the antique press for unmatched quality.', 'Starting at ₱4,500', NULL),
(7, '7.4', 'The Legacy Coaster Set', 'Set of four thick-stock coasters featuring classic Filipino script and deep debossing.', '₱1,100', NULL),
(7, '7.5', 'Vintage Manila Map Print', 'A historical map of Manila printed using a two-color letterpress technique on textured archival paper.', '₱2,800', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(8, '8.1', 'Custom Birth Constellation Necklace', 'A pendant featuring hand-set stones arranged to mirror the wearer''s birth star pattern.', '₱3,900', NULL),
(8, '8.2', 'Solstice Moon Phase Ring', 'A sterling silver ring engraved with the exact moon phase from a significant date.', '₱3,200', NULL),
(8, '8.3', 'Celestial Map Studs', 'Simple, geometric studs representing the major stars of the Philippine sky.', '₱2,100', NULL),
(8, '8.4', 'Andromeda Stacking Bracelet', 'A delicate silver chain bracelet with tiny, spaced celestial charms.', '₱2,500', NULL),
(8, '8.5', 'Cosmic Connection Locket', 'A locket with a high-polish finish, designed to hold a small photo and engraved with the wearer''s zodiac sign.', '₱4,800', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(9, '9.1', 'Sampaguita Dawn Soy Candle', 'Natural soy wax candle with a pure essential oil blend that perfectly captures the scent of morning.', '₱1,400', NULL),
(9, '9.2', 'Bicol Sea Salt Air Reed Diffuser', 'A non-toxic, slow-release diffuser using local oils to bring the crisp, clean scent of the Bicol coast.', '₱1,800', NULL),
(9, '9.3', 'Post-Rain Earth Musk Wax Melts', 'Small wax melts that evoke the deep, comforting, earthy smell of petrichor.', '₱850', NULL),
(9, '9.4', 'Gumamela & Honey Hand Balm', 'A rich, natural hand balm made with local beeswax and a hint of Gumamela floral essence.', '₱950', NULL),
(9, '9.5', 'Aromatherapy Travel Tin Set', 'Set of three small, portable candles: Dawn, Noon, and Dusk, each with a distinct Philippine scent profile.', '₱2,500', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(10, '10.1', 'Wabi-Sabi Daily Coffee Mug', 'Hand-thrown mug with a deliberate, natural wobble and a unique crackle glaze. No two are exactly alike.', '₱950', NULL),
(10, '10.2', 'Honest Form Serving Platter', 'A wide, low serving platter with an intentionally asymmetrical shape, showcasing the marks of throwing.', '₱3,600', NULL),
(10, '10.3', 'Proof of Hand Dinner Bowl Set', 'Set of two rustic, durable bowls designed for daily use. Their imperfection is proof of soulful creation.', '₱1,800', NULL),
(10, '10.4', 'Artisan''s Thumbprint Sake Cups', 'A set of four tiny cups featuring the clear indentations of Nico''s thumb where the cup was pinched during throwing.', '₱1,400', NULL),
(10, '10.5', 'Glaze Study Decorative Tile', 'A small, square tile used to test a new homemade glaze. A collector''s piece celebrating the unpredictability of fire.', '₱1,200', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(11, '11.1', 'Reborn Barong Tagalog Clutch', 'A stylish clutch bag crafted from disassembled vintage Barong fabrics. Each piece carries a unique slice of history.', '₱2,600', NULL),
(11, '11.2', 'Filipiniana Scrap Patchwork Pouch', 'A small zippered pouch made from a colorful, curated mosaic of old Filipiniana dress scraps.', '₱1,500', NULL),
(11, '11.3', 'The Second Life Upcycled Scarf', 'A long scarf created by carefully piecing together undamaged sections of discarded luxury fabrics and silk.', '₱3,100', NULL),
(11, '11.4', 'Textile History Wall Banner', 'A decorative hanging banner featuring layered, stitched sections of various Filipino textile remnants.', '₱4,200', NULL),
(11, '11.5', 'Zero-Waste Cord Wraps', 'Set of small fabric wraps made from the smallest fabric scraps.', '₱800', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(12, '12.1', 'Ancestral Filigree Drop Earrings', 'Delicate sterling silver drop earrings featuring intricate, lacelike metalwork.', '₱5,500', NULL),
(12, '12.2', 'Survival of the Craft Ring', 'A substantial ring symbolizing the dedication required to keep filigree alive.', '₱4,800', NULL),
(12, '12.3', 'Heirloom-Quality Filigree Brooch', 'A statement brooch crafted entirely from fine, hand-twisted silver wire.', '₱6,200', NULL),
(12, '12.4', 'The Ilocos Bloom Pendant', 'A small, floral pendant designed using traditional filigree techniques learned from Ilocano masters.', '₱3,500', NULL),
(12, '12.5', 'Metal Thread Dainty Bracelet', 'A delicate thin bracelet made of fine silver thread, perfect for stacking.', '₱2,900', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(13, '13.1', 'The Generational Memory Quilt', 'Large, custom-commissioned quilt made from your loved ones'' significant fabric scraps and old clothing. Price varies.', 'Starting at ₱18,000', NULL),
(13, '13.2', 'Heavy Comfort Lap Throw', 'A smaller, weighted quilt designed to provide a sense of security and comforting embrace while reading or resting.', '₱8,500', NULL),
(13, '13.3', 'Family History Stitched Pillow', 'A large, decorative pillow made from patchwork blocks, ideal for displaying and cherishing small fabric memories.', '₱3,500', NULL),
(13, '13.4', 'The Endurance Baby Quilt', 'A small, durable quilt made from high-quality cottons designed to be washed, loved, and passed down.', '₱4,900', NULL),
(13, '13.5', 'Patchwork Table Runner', 'A colorful, narrow runner made from carefully selected fabric remnants, adding warmth and history to your dining table.', '₱2,800', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(14, '14.1', 'The Patient-Crafted Console Table', 'Slim entry table made from Philippine hardwood, featuring impeccable joinery and a hand-oiled finish.', '₱16,000', NULL),
(14, '14.2', 'Legacy Wood Hand-Sanded Stool', 'A sturdy, compact stool built to last a century. The smooth finish is the result of hours of hand-sanding.', '₱7,500', NULL),
(14, '14.3', 'Anti-Disposable Investment Shelf', 'A minimalist floating shelf designed with traditional, durable joinery. Requires weeks of intentional creation.', '₱9,800', NULL),
(14, '14.4', 'The Heirloom Cutting Board', 'An extra-thick, heavy-duty cutting board designed for professional use, meant to gather character and last forever.', '₱4,500', NULL),
(14, '14.5', 'Woodworker''s Signature Pen Holder', 'A small, elegant desk accessory showcasing a flawless, hand-oiled finish on a block of Philippine mahogany.', '₱2,100', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(15, '15.1', 'River Stone Miniature Landscape', 'A smooth, natural river stone painted with a detailed, miniature scene of a Filipino rice terrace or beach.', '₱1,500', NULL),
(15, '15.2', 'Found Beauty Hand-Painted Wildlife Rock', 'A naturally-shaped stone featuring a lifelike painting of a Philippine Eagle or local butterfly.', '₱1,800', NULL),
(15, '15.3', 'Underfoot Canvas Custom Pet Portrait', 'Commission a detailed miniature portrait of a beloved pet, painted on a smooth, naturally-formed stone. Price varies.', 'Starting at ₱2,500', NULL),
(15, '15.4', 'Flora & Fauna Stone Garden Markers', 'Set of three flat stones painted with local herbs and flowers, perfect for marking plants or decorating windowsills.', '₱1,900', NULL),
(15, '15.5', 'Painted Pebble Paperweight', 'A simple, elegant painted stone used to anchor papers, adding a touch of natural art to the workspace.', '₱1,100', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(16, '16.1', 'Rhythmic Form Wall Hanging', 'A large, complex macrame piece focusing on deep geometry and structure, translating musical rhythm into knots.', '₱6,800', NULL),
(16, '16.2', 'Geometry of Emotion Planter Hanger', 'A sturdy macrame plant hanger featuring complex knot patterns.', '₱2,900', NULL),
(16, '16.3', 'The Quiet Strength Room Divider', 'A large, semi-transparent macrame panel used to define space without fully blocking light.', '₱12,000', NULL),
(16, '16.4', 'Sensory Texture Trivet Set', 'A set of three thick, durable knotted trivets for hot items.', '₱1,500', NULL),
(16, '16.5', 'Minimalist Knot Keychain', 'A small keychain demonstrating a single, complex knot pattern.', '₱750', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(17, '17.1', 'Perfectly Imperfect Jewelry Dish', 'A small, organic jewelry dish featuring clear fingertip marks and a slightly uneven rim.', '₱750', NULL),
(17, '17.2', 'Honest Form Hand-Shaped Soap Tray', 'A natural clay tray for bar soap, intentionally irregular and uncoated to embrace its earthy texture.', '₱650', NULL),
(17, '17.3', 'The Authentic Bowl', 'A medium-sized decorative bowl with a heavy base and an intentionally asymmetrical shape.', '₱1,800', NULL),
(17, '17.4', 'Organic Clay Planter', 'A small, porous planter designed to mimic the raw, rough texture of earth, perfect for small succulents.', '₱900', NULL),
(17, '17.5', 'Earthy Texture Candle Vessel', 'A simple, unglazed clay vessel for small candles, designed to be reused and touched.', '₱1,100', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(18, '18.1', 'Mindfulness Folded Paper Wall Panel', 'A large, three-dimensional geometric art piece created from thousands of meticulously folded paper units.', '₱7,500', NULL),
(18, '18.2', 'Focused Patience Quilled Art Piece', 'A small, detailed piece made entirely of tiny, rolled paper strips, requiring hours of intense concentration.', '₱2,900', NULL),
(18, '18.3', 'Extraordinary Detail Paper Frame', 'A small photo frame decorated with hundreds of precise, hand-rolled paper flowers and designs.', '₱2,200', NULL),
(18, '18.4', 'The Calming Grid Art Print', 'A limited edition print of a complex paper grid pattern, representing discipline and mental clarity.', '₱1,500', NULL),
(18, '18.5', 'Geometric Paper Sculpture', 'A small, freestanding paper sculpture made of interlocking, folded modules. A desk ornament for focus.', '₱1,800', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(19, '19.1', 'Commission: Illuminated Memory Lamp', 'Bespoke large lamp where the client’s sentimental objects are embedded and lit from within. Price varies (commission).', 'Starting at ₱15,000', NULL),
(19, '19.2', 'Bespoke History Cube Nightlight', 'A small, personalized nightlight cube embedding small objects provided by the client.', '₱5,800', NULL),
(19, '19.3', 'The Personal Talisman Desk Light', 'A small resin table lamp embedding personalized text or a small, symbolic plant, illuminating a daily ritual.', '₱7,500', NULL),
(19, '19.4', 'Floral Keepsake Resin Pendant', 'A necklace pendant made by sealing the client’s own dried flowers in resin.', '₱3,200', NULL),
(19, '19.5', 'Glow of Memory Coaster Set', 'Set of four resin coasters where the client provides small, flat paper mementos to be embedded.', '₱4,100', NULL);


INSERT INTO products (shop_id, product_code, product_name, product_description, product_price, product_photo_link) VALUES
(20, '20.1', 'Mother''s Purity Coconut Milk Bar', 'A pure, unscented cold-process soap made with extra coconut milk. Ideal for sensitive skin and babies.', '₱350', NULL),
(20, '20.2', 'Gentle Care Local Herb Soap Bar', 'A soap bar infused with locally sourced chamomile and oatmeal, providing soothing relief for allergic or irritated skin.', '₱380', NULL),
(20, '20.3', 'Peace of Mind Calming Bath Soak', 'A blend of natural salts and pure lavender oil, designed to promote relaxation.', '₱750', NULL),
(20, '20.4', 'Nourishing Shea Butter Lip Balm', 'A small tin of balm made with high-quality shea butter and a touch of local beeswax for intense moisture.', '₱450', NULL),
(20, '20.5', 'Tropical Citrus Kitchen Bar', 'A large, dense soap bar with a strong citrus scent and exfoliating grit, designed to remove cooking odors and grime.', '₱400', NULL);


