CREATE DATABASE e_commerce;
USE e_commerce;

-- 1. Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Addresses
CREATE TABLE Addresses (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    address_line VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    pincode VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 3. Categories
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Suppliers
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    contact_no VARCHAR(15),
    email VARCHAR(100) UNIQUE
);

-- 5. Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

-- 6. Inventory
CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    available_stock INT NOT NULL,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 7. Cart
CREATE TABLE Cart (
    cart_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 8. Cart_Items
CREATE TABLE Cart_Items (
    cart_item_id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (cart_id) REFERENCES Cart(cart_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 9. Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 10. Order_Items
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 11. Payments
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- 12. Shipping
CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    shipment_date DATETIME,
    delivery_date DATETIME,
    shipping_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- 13. Reviews
CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    customer_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 14. Wishlist
CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    added_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 15. Coupons
CREATE TABLE Coupons (
    coupon_id INT PRIMARY KEY AUTO_INCREMENT,
    coupon_code VARCHAR(20) UNIQUE NOT NULL,
    discount_percent INT NOT NULL,
    expiry_date DATE NOT NULL
);
INSERT INTO Customers (first_name, last_name, email, phone) VALUES
('John','Smith','john.smith1@gmail.com','9876500001'),
('Emma','Johnson','emma.johnson2@gmail.com','9876500002'),
('Liam','Williams','liam.williams3@gmail.com','9876500003'),
('Olivia','Brown','olivia.brown4@gmail.com','9876500004'),
('Noah','Jones','noah.jones5@gmail.com','9876500005'),
('Ava','Garcia','ava.garcia6@gmail.com','9876500006'),
('William','Miller','william.miller7@gmail.com','9876500007'),
('Sophia','Davis','sophia.davis8@gmail.com','9876500008'),
('James','Rodriguez','james.rodriguez9@gmail.com','9876500009'),
('Isabella','Martinez','isabella.martinez10@gmail.com','9876500010'),
('Benjamin','Hernandez','benjamin.hernandez11@gmail.com','9876500011'),
('Mia','Lopez','mia.lopez12@gmail.com','9876500012'),
('Lucas','Gonzalez','lucas.gonzalez13@gmail.com','9876500013'),
('Charlotte','Wilson','charlotte.wilson14@gmail.com','9876500014'),
('Henry','Anderson','henry.anderson15@gmail.com','9876500015'),
('Amelia','Thomas','amelia.thomas16@gmail.com','9876500016'),
('Alexander','Taylor','alexander.taylor17@gmail.com','9876500017'),
('Harper','Moore','harper.moore18@gmail.com','9876500018'),
('Michael','Jackson','michael.jackson19@gmail.com','9876500019'),
('Evelyn','Martin','evelyn.martin20@gmail.com','9876500020'),
('Daniel','Lee','daniel.lee21@gmail.com','9876500021'),
('Abigail','Perez','abigail.perez22@gmail.com','9876500022'),
('Matthew','Thompson','matthew.thompson23@gmail.com','9876500023'),
('Emily','White','emily.white24@gmail.com','9876500024'),
('Joseph','Harris','joseph.harris25@gmail.com','9876500025'),
('Elizabeth','Sanchez','elizabeth.sanchez26@gmail.com','9876500026'),
('David','Clark','david.clark27@gmail.com','9876500027'),
('Sofia','Ramirez','sofia.ramirez28@gmail.com','9876500028'),
('Samuel','Lewis','samuel.lewis29@gmail.com','9876500029'),
('Avery','Robinson','avery.robinson30@gmail.com','9876500030'),
('Carter','Walker','carter.walker31@gmail.com','9876500031'),
('Ella','Young','ella.young32@gmail.com','9876500032'),
('Owen','Allen','owen.allen33@gmail.com','9876500033'),
('Scarlett','King','scarlett.king34@gmail.com','9876500034'),
('Wyatt','Wright','wyatt.wright35@gmail.com','9876500035'),
('Grace','Scott','grace.scott36@gmail.com','9876500036'),
('Jack','Green','jack.green37@gmail.com','9876500037'),
('Chloe','Baker','chloe.baker38@gmail.com','9876500038'),
('Luke','Adams','luke.adams39@gmail.com','9876500039'),
('Victoria','Nelson','victoria.nelson40@gmail.com','9876500040'),
('Jayden','Hill','jayden.hill41@gmail.com','9876500041'),
('Riley','Campbell','riley.campbell42@gmail.com','9876500042'),
('Gabriel','Mitchell','gabriel.mitchell43@gmail.com','9876500043'),
('Lily','Roberts','lily.roberts44@gmail.com','9876500044'),
('Anthony','Carter','anthony.carter45@gmail.com','9876500045'),
('Hannah','Phillips','hannah.phillips46@gmail.com','9876500046'),
('Isaac','Evans','isaac.evans47@gmail.com','9876500047'),
('Aria','Turner','aria.turner48@gmail.com','9876500048'),
('Andrew','Torres','andrew.torres49@gmail.com','9876500049'),
('Zoey','Parker','zoey.parker50@gmail.com','9876500050'),
('Customer51','User','customer51@gmail.com','9876500051'),
('Customer52','User','customer52@gmail.com','9876500052'),
('Customer53','User','customer53@gmail.com','9876500053'),
('Customer54','User','customer54@gmail.com','9876500054'),
('Customer55','User','customer55@gmail.com','9876500055'),
('Customer56','User','customer56@gmail.com','9876500056'),
('Customer57','User','customer57@gmail.com','9876500057'),
('Customer58','User','customer58@gmail.com','9876500058'),
('Customer59','User','customer59@gmail.com','9876500059'),
('Customer60','User','customer60@gmail.com','9876500060'),
('Customer61','User','customer61@gmail.com','9876500061'),
('Customer62','User','customer62@gmail.com','9876500062'),
('Customer63','User','customer63@gmail.com','9876500063'),
('Customer64','User','customer64@gmail.com','9876500064'),
('Customer65','User','customer65@gmail.com','9876500065'),
('Customer66','User','customer66@gmail.com','9876500066'),
('Customer67','User','customer67@gmail.com','9876500067'),
('Customer68','User','customer68@gmail.com','9876500068'),
('Customer69','User','customer69@gmail.com','9876500069'),
('Customer70','User','customer70@gmail.com','9876500070'),
('Customer71','User','customer71@gmail.com','9876500071'),
('Customer72','User','customer72@gmail.com','9876500072'),
('Customer73','User','customer73@gmail.com','9876500073'),
('Customer74','User','customer74@gmail.com','9876500074'),
('Customer75','User','customer75@gmail.com','9876500075'),
('Customer76','User','customer76@gmail.com','9876500076'),
('Customer77','User','customer77@gmail.com','9876500077'),
('Customer78','User','customer78@gmail.com','9876500078'),
('Customer79','User','customer79@gmail.com','9876500079'),
('Customer80','User','customer80@gmail.com','9876500080'),
('Customer81','User','customer81@gmail.com','9876500081'),
('Customer82','User','customer82@gmail.com','9876500082'),
('Customer83','User','customer83@gmail.com','9876500083'),
('Customer84','User','customer84@gmail.com','9876500084'),
('Customer85','User','customer85@gmail.com','9876500085'),
('Customer86','User','customer86@gmail.com','9876500086'),
('Customer87','User','customer87@gmail.com','9876500087'),
('Customer88','User','customer88@gmail.com','9876500088'),
('Customer89','User','customer89@gmail.com','9876500089'),
('Customer90','User','customer90@gmail.com','9876500090'),
('Customer91','User','customer91@gmail.com','9876500091'),
('Customer92','User','customer92@gmail.com','9876500092'),
('Customer93','User','customer93@gmail.com','9876500093'),
('Customer94','User','customer94@gmail.com','9876500094'),
('Customer95','User','customer95@gmail.com','9876500095'),
('Customer96','User','customer96@gmail.com','9876500096'),
('Customer97','User','customer97@gmail.com','9876500097'),
('Customer98','User','customer98@gmail.com','9876500098'),
('Customer99','User','customer99@gmail.com','9876500099'),
('Customer100','User','customer100@gmail.com','9876500100');

INSERT INTO Addresses
(customer_id, address_line, city, state, pincode)
VALUES
(1,'12 Gandhi Road','Chennai','Tamil Nadu','600001'),
(2,'45 Anna Nagar','Chennai','Tamil Nadu','600002'),
(3,'78 MG Road','Bengaluru','Karnataka','560001'),
(4,'22 Park Street','Kolkata','West Bengal','700001'),
(5,'56 Marine Drive','Mumbai','Maharashtra','400001'),
(6,'89 Jubilee Hills','Hyderabad','Telangana','500001'),
(7,'101 Beach Road','Visakhapatnam','Andhra Pradesh','530001'),
(8,'14 Civil Lines','Delhi','Delhi','110001'),
(9,'88 Sector 17','Chandigarh','Chandigarh','160017'),
(10,'23 FC Road','Pune','Maharashtra','411001'),

(11,'34 Ring Road','Ahmedabad','Gujarat','380001'),
(12,'56 Law Garden','Ahmedabad','Gujarat','380002'),
(13,'78 Residency Road','Bengaluru','Karnataka','560002'),
(14,'91 T Nagar','Chennai','Tamil Nadu','600017'),
(15,'12 Velachery Main Rd','Chennai','Tamil Nadu','600042'),
(16,'43 Tambaram Road','Chennai','Tamil Nadu','600045'),
(17,'65 Banjara Hills','Hyderabad','Telangana','500034'),
(18,'87 Kukatpally','Hyderabad','Telangana','500072'),
(19,'24 Rajarhat','Kolkata','West Bengal','700135'),
(20,'18 Salt Lake','Kolkata','West Bengal','700091'),

(21,'33 Andheri West','Mumbai','Maharashtra','400053'),
(22,'47 Borivali East','Mumbai','Maharashtra','400066'),
(23,'59 Thane West','Mumbai','Maharashtra','400601'),
(24,'62 Whitefield','Bengaluru','Karnataka','560066'),
(25,'71 Electronic City','Bengaluru','Karnataka','560100'),
(26,'84 JP Nagar','Bengaluru','Karnataka','560078'),
(27,'15 Adyar','Chennai','Tamil Nadu','600020'),
(28,'28 Nungambakkam','Chennai','Tamil Nadu','600034'),
(29,'39 Mylapore','Chennai','Tamil Nadu','600004'),
(30,'51 OMR Road','Chennai','Tamil Nadu','600096'),

(31,'67 Porur','Chennai','Tamil Nadu','600116'),
(32,'74 Anna Salai','Chennai','Tamil Nadu','600002'),
(33,'81 Guindy','Chennai','Tamil Nadu','600032'),
(34,'92 Madhapur','Hyderabad','Telangana','500081'),
(35,'13 Gachibowli','Hyderabad','Telangana','500032'),
(36,'26 Begumpet','Hyderabad','Telangana','500016'),
(37,'37 DLF Phase 1','Gurugram','Haryana','122001'),
(38,'48 Sector 29','Gurugram','Haryana','122002'),
(39,'59 Noida Sector 18','Noida','Uttar Pradesh','201301'),
(40,'61 Greater Noida','Noida','Uttar Pradesh','201308'),

(41,'72 Hazratganj','Lucknow','Uttar Pradesh','226001'),
(42,'83 Gomti Nagar','Lucknow','Uttar Pradesh','226010'),
(43,'94 Aliganj','Lucknow','Uttar Pradesh','226024'),
(44,'16 MI Road','Jaipur','Rajasthan','302001'),
(45,'27 Malviya Nagar','Jaipur','Rajasthan','302017'),
(46,'38 Vaishali Nagar','Jaipur','Rajasthan','302021'),
(47,'49 Ashok Nagar','Chennai','Tamil Nadu','600083'),
(48,'52 KK Nagar','Chennai','Tamil Nadu','600078'),
(49,'63 Mogappair','Chennai','Tamil Nadu','600037'),
(50,'74 Ambattur','Chennai','Tamil Nadu','600053'),

(51,'85 Padi','Chennai','Tamil Nadu','600050'),
(52,'96 Avadi','Chennai','Tamil Nadu','600054'),
(53,'11 Perambur','Chennai','Tamil Nadu','600011'),
(54,'22 Chromepet','Chennai','Tamil Nadu','600044'),
(55,'33 Pallavaram','Chennai','Tamil Nadu','600043'),
(56,'44 Sholinganallur','Chennai','Tamil Nadu','600119'),
(57,'55 Navalur','Chennai','Tamil Nadu','603103'),
(58,'66 Siruseri','Chennai','Tamil Nadu','603103'),
(59,'77 Maraimalai Nagar','Chennai','Tamil Nadu','603209'),
(60,'88 Chengalpattu','Chennai','Tamil Nadu','603001'),

(61,'99 Coimbatore Main Rd','Coimbatore','Tamil Nadu','641001'),
(62,'12 RS Puram','Coimbatore','Tamil Nadu','641002'),
(63,'23 Peelamedu','Coimbatore','Tamil Nadu','641004'),
(64,'34 Gandhipuram','Coimbatore','Tamil Nadu','641012'),
(65,'45 Saibaba Colony','Coimbatore','Tamil Nadu','641011'),
(66,'56 Trichy Road','Coimbatore','Tamil Nadu','641018'),
(67,'67 Madurai Main Rd','Madurai','Tamil Nadu','625001'),
(68,'78 KK Nagar','Madurai','Tamil Nadu','625020'),
(69,'89 Anna Nagar','Madurai','Tamil Nadu','625020'),
(70,'91 Thillai Nagar','Trichy','Tamil Nadu','620018'),

(71,'13 Srirangam','Trichy','Tamil Nadu','620006'),
(72,'24 Cantonment','Trichy','Tamil Nadu','620001'),
(73,'35 Erode Main Rd','Erode','Tamil Nadu','638001'),
(74,'46 Salem Main Rd','Salem','Tamil Nadu','636001'),
(75,'57 Tirunelveli Town','Tirunelveli','Tamil Nadu','627001'),
(76,'68 Vellore Fort Rd','Vellore','Tamil Nadu','632001'),
(77,'79 Puducherry Beach Rd','Puducherry','Puducherry','605001'),
(78,'81 MG Road','Puducherry','Puducherry','605002'),
(79,'92 Gandhi Nagar','Puducherry','Puducherry','605005'),
(80,'14 Sector 22','Chandigarh','Chandigarh','160022'),

(81,'25 Sector 35','Chandigarh','Chandigarh','160035'),
(82,'36 Lal Chowk','Srinagar','Jammu and Kashmir','190001'),
(83,'47 Panjim Market','Panaji','Goa','403001'),
(84,'58 Vasco Road','Goa','Goa','403802'),
(85,'69 Calangute Road','Goa','Goa','403516'),
(86,'71 Brigade Road','Bengaluru','Karnataka','560025'),
(87,'82 Indiranagar','Bengaluru','Karnataka','560038'),
(88,'93 Koramangala','Bengaluru','Karnataka','560034'),
(89,'15 Hebbal','Bengaluru','Karnataka','560024'),
(90,'26 Yelahanka','Bengaluru','Karnataka','560064'),

(91,'37 Banashankari','Bengaluru','Karnataka','560070'),
(92,'48 RT Nagar','Bengaluru','Karnataka','560032'),
(93,'59 Malleshwaram','Bengaluru','Karnataka','560003'),
(94,'61 Basavanagudi','Bengaluru','Karnataka','560004'),
(95,'72 Jayanagar','Bengaluru','Karnataka','560041'),
(96,'83 Ulsoor','Bengaluru','Karnataka','560008'),
(97,'94 HSR Layout','Bengaluru','Karnataka','560102'),
(98,'16 Marathahalli','Bengaluru','Karnataka','560037'),
(99,'27 Bellandur','Bengaluru','Karnataka','560103'),
(100,'38 Sarjapur Road','Bengaluru','Karnataka','560035');

INSERT INTO Categories (category_name) VALUES
('Electronics'),
('Mobile Phones'),
('Laptops'),
('Tablets'),
('Computer Accessories'),
('Gaming'),
('Televisions'),
('Home Appliances'),
('Kitchen Appliances'),
('Furniture'),
('Home Decor'),
('Fashion'),
('Men Clothing'),
('Women Clothing'),
('Footwear'),
('Beauty'),
('Health & Wellness'),
('Books'),
('Sports & Fitness'),
('Toys & Games'),
('Baby Products'),
('Automotive'),
('Pet Supplies'),
('Groceries'),
('Jewelry');

-- ============================================================
-- FIX: Suppliers must be inserted BEFORE Products, because
-- Products.supplier_id (1-100) has a foreign key to this table.
-- The original script was missing this block entirely, which
-- caused Error 1452 on the Products insert.
-- ============================================================
INSERT INTO Suppliers
(supplier_id, supplier_name, contact_no, email)
VALUES
(1,'TechNova Distributors','9876510001','technovadistributors1@suppliers.com'),
(2,'Skyline Electronics','9876510002','skylineelectronics2@suppliers.com'),
(3,'Prime Gadget Supply','9876510003','primegadgetsupply3@suppliers.com'),
(4,'Horizon Tech Traders','9876510004','horizontechtraders4@suppliers.com'),
(5,'BlueWave Imports','9876510005','bluewaveimports5@suppliers.com'),
(6,'Sunrise Mobile World','9876510006','sunrisemobileworld6@suppliers.com'),
(7,'Capital Computer Co','9876510007','capitalcomputerco7@suppliers.com'),
(8,'Apex Hardware Ltd','9876510008','apexhardwareltd8@suppliers.com'),
(9,'Silverline Devices','9876510009','silverlinedevices9@suppliers.com'),
(10,'NorthStar Supplies','9876510010','northstarsupplie10@suppliers.com'),
(11,'Greenfield Appliances','9876510011','greenfieldappli11@suppliers.com'),
(12,'Royal Furnishing Co','9876510012','royalfurnishing12@suppliers.com'),
(13,'Urban Decor Traders','9876510013','urbandecortrade13@suppliers.com'),
(14,'Trendy Apparel House','9876510014','trendyapparelho14@suppliers.com'),
(15,'Fashion Forward Ltd','9876510015','fashionforwardl15@suppliers.com'),
(16,'StyleCraft Garments','9876510016','stylecraftgarme16@suppliers.com'),
(17,'StepRight Footwear','9876510017','steprightfootwe17@suppliers.com'),
(18,'GlowUp Cosmetics','9876510018','glowupcosmetics18@suppliers.com'),
(19,'VitaCare Wellness','9876510019','vitacarewellnes19@suppliers.com'),
(20,'PageTurner Books','9876510020','pageturnerbooks20@suppliers.com'),
(21,'FitZone Sports','9876510021','fitzonesports21@suppliers.com'),
(22,'PlayTime Toys','9876510022','playtimetoys22@suppliers.com'),
(23,'LittleOnes Baby Co','9876510023','littleonesbabyc23@suppliers.com'),
(24,'DriveWell Auto Parts','9876510024','drivewellautopa24@suppliers.com'),
(25,'PetPals Supplies','9876510025','petpalssupplies25@suppliers.com'),
(26,'FreshFarm Grocers','9876510026','freshfarmgrocer26@suppliers.com'),
(27,'Goldsmith Jewels','9876510027','goldsmithjewels27@suppliers.com'),
(28,'Quantum Electronics','9876510028','quantumelectron28@suppliers.com'),
(29,'NextGen Mobiles','9876510029','nextgenmobiles29@suppliers.com'),
(30,'PixelTech Computers','9876510030','pixeltechcomput30@suppliers.com'),
(31,'ClearView Tablets','9876510031','clearviewtablet31@suppliers.com'),
(32,'ConnectPro Accessories','9876510032','connectproacces32@suppliers.com'),
(33,'GameZone Distributors','9876510033','gamezonedistrib33@suppliers.com'),
(34,'VisionPlus Displays','9876510034','visionplusdispl34@suppliers.com'),
(35,'CoolHome Appliances','9876510035','coolhomeappliance35@suppliers.com'),
(36,'ChefMaster Kitchenware','9876510036','chefmasterkitch36@suppliers.com'),
(37,'WoodCraft Furniture','9876510037','woodcraftfurnit37@suppliers.com'),
(38,'HomeStyle Decor','9876510038','homestyledecor38@suppliers.com'),
(39,'UrbanThreads Clothing','9876510039','urbanthreadscloth39@suppliers.com'),
(40,'ElegantWear Co','9876510040','elegantwearco40@suppliers.com'),
(41,'DenimHouse Apparel','9876510041','denimhouseappar41@suppliers.com'),
(42,'ChicStyle Fashion','9876510042','chicstylefashio42@suppliers.com'),
(43,'ComfortWalk Footwear','9876510043','comfortwalkfoot43@suppliers.com'),
(44,'PureGlow Beauty','9876510044','pureglowbeauty44@suppliers.com'),
(45,'HealthFirst Pharma','9876510045','healthfirstphar45@suppliers.com'),
(46,'ReadMore Publications','9876510046','readmorepublica46@suppliers.com'),
(47,'ActiveLife Fitness','9876510047','activelifefitne47@suppliers.com'),
(48,'KidsJoy Toys','9876510048','kidsjoytoys48@suppliers.com'),
(49,'TinyTots Baby Supplies','9876510049','tinytotsbabysup49@suppliers.com'),
(50,'AutoGear Traders','9876510050','autogeartraders50@suppliers.com'),
(51,'WhiskerCare Pets','9876510051','whiskercarepets51@suppliers.com'),
(52,'HarvestFresh Foods','9876510052','harvestfreshfoo52@suppliers.com'),
(53,'Sparkle Jewelry Co','9876510053','sparklejewelryc53@suppliers.com'),
(54,'Bright Electronics Hub','9876510054','brightelectroni54@suppliers.com'),
(55,'MobileMart Wholesale','9876510055','mobilemartwhole55@suppliers.com'),
(56,'LaptopLand Suppliers','9876510056','laptoplandsuppl56@suppliers.com'),
(57,'TabWorld Distributors','9876510057','tabworlddistrib57@suppliers.com'),
(58,'GadgetGear Traders','9876510058','gadgetgeartrade58@suppliers.com'),
(59,'SoundWave Audio Co','9876510059','soundwaveaudioc59@suppliers.com'),
(60,'DisplayTech Screens','9876510060','displaytechscre60@suppliers.com'),
(61,'CoolBreeze Appliances','9876510061','coolbreezeappli61@suppliers.com'),
(62,'KitchenPro Equipment','9876510062','kitchenproequip62@suppliers.com'),
(63,'FurniCraft Designs','9876510063','furnicraftdesig63@suppliers.com'),
(64,'DecorNest Interiors','9876510064','decornestinteri64@suppliers.com'),
(65,'MenStyle Clothing','9876510065','menstyleclothin65@suppliers.com'),
(66,'WomenChic Apparel','9876510066','womenchicappare66@suppliers.com'),
(67,'FootForward Shoes','9876510067','footforwardshoe67@suppliers.com'),
(68,'BeautyBliss Cosmetics','9876510068','beautyblisscosm68@suppliers.com'),
(69,'WellnessHub Supplements','9876510069','wellnesshubsupp69@suppliers.com'),
(70,'BookWorld Distributors','9876510070','bookworlddistri70@suppliers.com'),
(71,'SportsFit Gear','9876510071','sportsfitgear71@suppliers.com'),
(72,'Toyland Wholesale','9876510072','toylandwholesal72@suppliers.com'),
(73,'BabyCare Essentials','9876510073','babycareessenti73@suppliers.com'),
(74,'MotorParts Traders','9876510074','motorpartstrade74@suppliers.com'),
(75,'PetWorld Supplies','9876510075','petworldsupplie75@suppliers.com'),
(76,'GrainHarvest Foods','9876510076','grainharvestfoo76@suppliers.com'),
(77,'DiamondLuxe Jewels','9876510077','diamondluxejewe77@suppliers.com'),
(78,'ElectroMax Traders','9876510078','electromaxtrade78@suppliers.com'),
(79,'SmartPhone Hub','9876510079','smartphonehub79@suppliers.com'),
(80,'CompuTech Distributors','9876510080','computechdistri80@suppliers.com'),
(81,'TabletZone Suppliers','9876510081','tabletzonesuppl81@suppliers.com'),
(82,'AccessoryWorld Traders','9876510082','accessoryworldt82@suppliers.com'),
(83,'ArenaGaming Supplies','9876510083','arenagamingsupp83@suppliers.com'),
(84,'ScreenCraft Displays','9876510084','screencraftdisp84@suppliers.com'),
(85,'HomeComfort Appliances','9876510085','homecomfortappl85@suppliers.com'),
(86,'GourmetKitchen Equipment','9876510086','gourmetkitchene86@suppliers.com'),
(87,'TimberCraft Furniture','9876510087','timbercraftfurn87@suppliers.com'),
(88,'InteriorAura Decor','9876510088','interiorauradec88@suppliers.com'),
(89,'GentsWear Clothing','9876510089','gentswearclothi89@suppliers.com'),
(90,'LadyStyle Apparel','9876510090','ladystyleappare90@suppliers.com'),
(91,'WalkEasy Footwear','9876510091','walkeasyfootwea91@suppliers.com'),
(92,'RadiantGlow Beauty','9876510092','radiantglowbeau92@suppliers.com'),
(93,'CareWell Pharma','9876510093','carewellpharma93@suppliers.com'),
(94,'NovelNest Books','9876510094','novelnestbooks94@suppliers.com'),
(95,'EnduroFit Sports','9876510095','endurofitsports95@suppliers.com'),
(96,'FunZone Toys','9876510096','funzonetoys96@suppliers.com'),
(97,'CuddleCare Baby Co','9876510097','cuddlecarebabyc97@suppliers.com'),
(98,'AutoTrend Parts','9876510098','autotrendparts98@suppliers.com'),
(99,'FurryFriends Pets','9876510099','furryfriendspet99@suppliers.com'),
(100,'NatureHarvest Grocers','9876510100','natureharvestgr100@suppliers.com');

INSERT INTO Products
(category_id, supplier_id, product_name, price, stock_quantity)
VALUES
(1,1,'Wireless Mouse',599.99,150),
(1,2,'Bluetooth Keyboard',1299.99,120),
(2,3,'Samsung Galaxy A55',34999.99,50),
(2,4,'iPhone 15',79999.99,30),
(3,5,'Dell Inspiron 15',55999.99,25),
(3,6,'HP Pavilion',62999.99,20),
(4,7,'iPad Air',59999.99,15),
(4,8,'Samsung Galaxy Tab S9',52999.99,18),
(5,9,'USB-C Hub',1499.99,200),
(5,10,'External SSD 1TB',7499.99,75),

(6,11,'PlayStation 5 Controller',6499.99,60),
(6,12,'Xbox Wireless Controller',5999.99,55),
(7,13,'LG 55 Inch Smart TV',54999.99,22),
(7,14,'Sony Bravia 50 Inch',62999.99,18),
(8,15,'Washing Machine',28999.99,15),
(8,16,'Double Door Refrigerator',39999.99,12),
(9,17,'Mixer Grinder',3499.99,80),
(9,18,'Microwave Oven',8999.99,40),
(10,19,'Office Chair',6999.99,45),
(10,20,'Study Table',5499.99,35),

(11,21,'Wall Clock',799.99,100),
(11,22,'Decorative Lamp',1499.99,90),
(12,23,'Men Casual Shirt',999.99,200),
(12,24,'Women Summer Dress',1499.99,180),
(13,25,'Formal Shirt',1299.99,150),
(13,26,'Denim Jeans',1999.99,140),
(14,27,'Women Kurti',899.99,170),
(14,28,'Women Jacket',2499.99,90),
(15,29,'Running Shoes',2999.99,120),
(15,30,'Leather Sandals',1599.99,130),

(16,31,'Face Wash',299.99,250),
(16,32,'Lipstick Set',999.99,110),
(17,33,'Protein Powder',2499.99,80),
(17,34,'Vitamin Tablets',699.99,140),
(18,35,'Python Programming Book',799.99,90),
(18,36,'Database Systems Book',899.99,85),
(19,37,'Yoga Mat',999.99,120),
(19,38,'Dumbbell Set',3499.99,60),
(20,39,'Remote Control Car',1499.99,100),
(20,40,'Building Blocks Set',1999.99,75),

(21,41,'Baby Diapers Pack',799.99,150),
(21,42,'Baby Stroller',5999.99,20),
(22,43,'Car Vacuum Cleaner',1999.99,65),
(22,44,'Bike Helmet',1499.99,70),
(23,45,'Dog Food 5kg',1799.99,50),
(23,46,'Cat Scratching Post',1299.99,45),
(24,47,'Basmati Rice 5kg',699.99,100),
(24,48,'Sunflower Oil 5L',899.99,90),
(25,49,'Silver Chain',2499.99,40),
(25,50,'Gold Plated Ring',3999.99,30);

INSERT INTO Products
(category_id, supplier_id, product_name, price, stock_quantity)
VALUES
(1,51,'Wireless Earbuds',2499.99,120),
(1,52,'Portable Bluetooth Speaker',1999.99,90),
(2,53,'OnePlus 13R',42999.99,35),
(2,54,'Google Pixel 9',69999.99,20),
(3,55,'Lenovo ThinkPad E14',64999.99,25),
(3,56,'Asus VivoBook 15',57999.99,30),
(4,57,'Lenovo Tab P12',28999.99,22),
(4,58,'Xiaomi Pad 7',31999.99,18),
(5,59,'Wireless Webcam',2499.99,60),
(5,60,'Mechanical Keyboard',3999.99,70),

(6,61,'Gaming Headset',3499.99,80),
(6,62,'Gaming Mouse',1999.99,100),
(7,63,'Samsung 65 Inch Smart TV',84999.99,12),
(7,64,'TCL 55 Inch QLED TV',49999.99,18),
(8,65,'Air Conditioner 1.5 Ton',42999.99,14),
(8,66,'Dishwasher',35999.99,10),
(9,67,'Electric Kettle',999.99,150),
(9,68,'Air Fryer',4999.99,55),
(10,69,'Wooden Bookshelf',7999.99,25),
(10,70,'Dining Table Set',19999.99,12),

(11,71,'Photo Frame Set',999.99,100),
(11,72,'Artificial Plant',1299.99,80),
(12,73,'Men Polo T-Shirt',799.99,220),
(12,74,'Women Top',699.99,180),
(13,75,'Men Blazer',3999.99,60),
(13,76,'Cotton Trousers',1499.99,120),
(14,77,'Women Saree',2499.99,90),
(14,78,'Women Handbag',1999.99,110),
(15,79,'Sports Shoes',3499.99,95),
(15,80,'Casual Sneakers',2799.99,130),

(16,81,'Shampoo 500ml',399.99,200),
(16,82,'Perfume Spray',1499.99,85),
(17,83,'Omega 3 Capsules',899.99,100),
(17,84,'Fitness Tracker',2999.99,75),
(18,85,'Java Programming Book',899.99,70),
(18,86,'Web Development Guide',999.99,65),
(19,87,'Resistance Bands Set',799.99,150),
(19,88,'Exercise Bike',14999.99,12),
(20,89,'Puzzle Game Set',599.99,120),
(20,90,'Toy Train Set',1799.99,60),

(21,91,'Baby Feeding Bottle',299.99,200),
(21,92,'Baby Walker',3499.99,25),
(22,93,'Car Phone Holder',499.99,140),
(22,94,'Car Air Freshener',299.99,180),
(23,95,'Pet Water Fountain',2499.99,30),
(23,96,'Bird Cage',3999.99,15),
(24,97,'Organic Wheat Flour 5kg',349.99,120),
(24,98,'Green Tea Pack',249.99,180),
(25,99,'Diamond Earrings',14999.99,8),
(25,100,'Luxury Wrist Watch',24999.99,10);

INSERT INTO Cart
(cart_id, customer_id, created_at)
VALUES
(1,1,'2025-01-01 09:00:00'),
(2,2,'2025-01-02 09:15:00'),
(3,3,'2025-01-03 09:30:00'),
(4,4,'2025-01-04 09:45:00'),
(5,5,'2025-01-05 10:00:00'),
(6,6,'2025-01-06 10:15:00'),
(7,7,'2025-01-07 10:30:00'),
(8,8,'2025-01-08 10:45:00'),
(9,9,'2025-01-09 11:00:00'),
(10,10,'2025-01-10 11:15:00'),
(11,11,'2025-01-11 11:30:00'),
(12,12,'2025-01-12 11:45:00'),
(13,13,'2025-01-13 12:00:00'),
(14,14,'2025-01-14 12:15:00'),
(15,15,'2025-01-15 12:30:00'),
(16,16,'2025-01-16 12:45:00'),
(17,17,'2025-01-17 13:00:00'),
(18,18,'2025-01-18 13:15:00'),
(19,19,'2025-01-19 13:30:00'),
(20,20,'2025-01-20 13:45:00');
	
INSERT INTO Cart
(cart_id, customer_id, created_at)
VALUES
(21,21,'2025-01-21 09:00:00'),
(22,22,'2025-01-22 09:00:00'),
(23,23,'2025-01-23 09:00:00'),
(24,24,'2025-01-24 09:00:00'),
(25,25,'2025-01-25 09:00:00'),
(26,26,'2025-01-26 09:00:00'),
(27,27,'2025-01-27 09:00:00'),
(28,28,'2025-01-28 09:00:00'),
(29,29,'2025-01-29 09:00:00'),
(30,30,'2025-01-30 09:00:00'),
(31,31,'2025-01-31 09:00:00'),
(32,32,'2025-02-01 09:00:00'),
(33,33,'2025-02-02 09:00:00'),
(34,34,'2025-02-03 09:00:00'),
(35,35,'2025-02-04 09:00:00'),
(36,36,'2025-02-05 09:00:00'),
(37,37,'2025-02-06 09:00:00'),
(38,38,'2025-02-07 09:00:00'),
(39,39,'2025-02-08 09:00:00'),
(40,40,'2025-02-09 09:00:00'),
(41,41,'2025-02-10 09:00:00'),
(42,42,'2025-02-11 09:00:00'),
(43,43,'2025-02-12 09:00:00'),
(44,44,'2025-02-13 09:00:00'),
(45,45,'2025-02-14 09:00:00'),
(46,46,'2025-02-15 09:00:00'),
(47,47,'2025-02-16 09:00:00'),
(48,48,'2025-02-17 09:00:00'),
(49,49,'2025-02-18 09:00:00'),
(50,50,'2025-02-19 09:00:00'),
(51,51,'2025-02-20 09:00:00'),
(52,52,'2025-02-21 09:00:00'),
(53,53,'2025-02-22 09:00:00'),
(54,54,'2025-02-23 09:00:00'),
(55,55,'2025-02-24 09:00:00'),
(56,56,'2025-02-25 09:00:00'),
(57,57,'2025-02-26 09:00:00'),
(58,58,'2025-02-27 09:00:00'),
(59,59,'2025-02-28 09:00:00'),
(60,60,'2025-03-01 09:00:00'),
(61,61,'2025-03-02 09:00:00'),
(62,62,'2025-03-03 09:00:00'),
(63,63,'2025-03-04 09:00:00'),
(64,64,'2025-03-05 09:00:00'),
(65,65,'2025-03-06 09:00:00'),
(66,66,'2025-03-07 09:00:00'),
(67,67,'2025-03-08 09:00:00'),
(68,68,'2025-03-09 09:00:00'),
(69,69,'2025-03-10 09:00:00'),
(70,70,'2025-03-11 09:00:00'),
(71,71,'2025-03-12 09:00:00'),
(72,72,'2025-03-13 09:00:00'),
(73,73,'2025-03-14 09:00:00'),
(74,74,'2025-03-15 09:00:00'),
(75,75,'2025-03-16 09:00:00'),
(76,76,'2025-03-17 09:00:00'),
(77,77,'2025-03-18 09:00:00'),
(78,78,'2025-03-19 09:00:00'),
(79,79,'2025-03-20 09:00:00'),
(80,80,'2025-03-21 09:00:00'),
(81,81,'2025-03-22 09:00:00'),
(82,82,'2025-03-23 09:00:00'),
(83,83,'2025-03-24 09:00:00'),
(84,84,'2025-03-25 09:00:00'),
(85,85,'2025-03-26 09:00:00'),
(86,86,'2025-03-27 09:00:00'),
(87,87,'2025-03-28 09:00:00'),
(88,88,'2025-03-29 09:00:00'),
(89,89,'2025-03-30 09:00:00'),
(90,90,'2025-03-31 09:00:00'),
(91,91,'2025-04-01 09:00:00'),
(92,92,'2025-04-02 09:00:00'),
(93,93,'2025-04-03 09:00:00'),
(94,94,'2025-04-04 09:00:00'),
(95,95,'2025-04-05 09:00:00'),
(96,96,'2025-04-06 09:00:00'),
(97,97,'2025-04-07 09:00:00'),
(98,98,'2025-04-08 09:00:00'),
(99,99,'2025-04-09 09:00:00'),
(100,100,'2025-04-10 09:00:00');

INSERT INTO Cart_Items
(cart_item_id, cart_id, product_id, quantity)
VALUES
(1,1,1,2),
(2,2,2,1),
(3,3,3,3),
(4,4,4,1),
(5,5,5,2),
(6,6,6,1),
(7,7,7,2),
(8,8,8,1),
(9,9,9,3),
(10,10,10,2),
(11,11,11,1),
(12,12,12,2),
(13,13,13,1),
(14,14,14,3),
(15,15,15,2),
(16,16,16,1),
(17,17,17,2),
(18,18,18,1),
(19,19,19,3),
(20,20,20,2);
INSERT INTO Cart_Items
(cart_item_id, cart_id, product_id, quantity)
VALUES
(21,21,21,1),
(22,22,22,2),
(23,23,23,1),
(24,24,24,3),
(25,25,25,2),
(26,26,26,1),
(27,27,27,2),
(28,28,28,1),
(29,29,29,3),
(30,30,30,2),

(31,31,31,1),
(32,32,32,2),
(33,33,33,1),
(34,34,34,3),
(35,35,35,2),
(36,36,36,1),
(37,37,37,2),
(38,38,38,1),
(39,39,39,3),
(40,40,40,2),

(41,41,41,1),
(42,42,42,2),
(43,43,43,1),
(44,44,44,3),
(45,45,45,2),
(46,46,46,1),
(47,47,47,2),
(48,48,48,1),
(49,49,49,3),
(50,50,50,2),

(51,51,51,1),
(52,52,52,2),
(53,53,53,1),
(54,54,54,3),
(55,55,55,2),
(56,56,56,1),
(57,57,57,2),
(58,58,58,1),
(59,59,59,3),
(60,60,60,2),

(61,61,61,1),
(62,62,62,2),
(63,63,63,1),
(64,64,64,3),
(65,65,65,2),
(66,66,66,1),
(67,67,67,2),
(68,68,68,1),
(69,69,69,3),
(70,70,70,2),

(71,71,71,1),
(72,72,72,2),
(73,73,73,1),
(74,74,74,3),
(75,75,75,2),
(76,76,76,1),
(77,77,77,2),
(78,78,78,1),
(79,79,79,3),
(80,80,80,2),

(81,81,81,1),
(82,82,82,2),
(83,83,83,1),
(84,84,84,3),
(85,85,85,2),
(86,86,86,1),
(87,87,87,2),
(88,88,88,1),
(89,89,89,3),
(90,90,90,2),

(91,91,91,1),
(92,92,92,2),
(93,93,93,1),
(94,94,94,3),
(95,95,95,2),
(96,96,96,1),
(97,97,97,2),
(98,98,98,1),
(99,99,99,3),
(100,100,100,2);


INSERT INTO Orders
(order_id, customer_id, order_date, total_amount, status)
VALUES
(1,1,'2025-01-05 10:15:00',599.99,'Delivered'),
(2,2,'2025-01-06 11:20:00',1299.99,'Delivered'),
(3,3,'2025-01-07 09:30:00',34999.99,'Shipped'),
(4,4,'2025-01-08 14:45:00',79999.99,'Delivered'),
(5,5,'2025-01-09 16:10:00',55999.99,'Processing'),
(6,6,'2025-01-10 12:00:00',62999.99,'Delivered'),
(7,7,'2025-01-11 15:25:00',59999.99,'Shipped'),
(8,8,'2025-01-12 17:40:00',52999.99,'Delivered'),
(9,9,'2025-01-13 13:15:00',1499.99,'Cancelled'),
(10,10,'2025-01-14 18:20:00',7499.99,'Delivered'),

(11,11,'2025-01-15 10:30:00',6499.99,'Delivered'),
(12,12,'2025-01-16 11:15:00',5999.99,'Processing'),
(13,13,'2025-01-17 09:45:00',54999.99,'Delivered'),
(14,14,'2025-01-18 14:10:00',62999.99,'Shipped'),
(15,15,'2025-01-19 16:50:00',28999.99,'Delivered'),
(16,16,'2025-01-20 12:30:00',39999.99,'Delivered'),
(17,17,'2025-01-21 15:05:00',3499.99,'Processing'),
(18,18,'2025-01-22 17:15:00',8999.99,'Delivered'),
(19,19,'2025-01-23 13:50:00',6999.99,'Shipped'),
(20,20,'2025-01-24 18:00:00',5499.99,'Delivered'),

(21,21,'2025-01-25 09:20:00',799.99,'Delivered'),
(22,22,'2025-01-26 10:10:00',1499.99,'Delivered'),
(23,23,'2025-01-27 11:30:00',999.99,'Processing'),
(24,24,'2025-01-28 12:45:00',1499.99,'Shipped'),
(25,25,'2025-01-29 14:00:00',1299.99,'Delivered'),
(26,26,'2025-01-30 15:20:00',1999.99,'Delivered'),
(27,27,'2025-01-31 16:10:00',899.99,'Cancelled'),
(28,28,'2025-02-01 17:00:00',2499.99,'Delivered'),
(29,29,'2025-02-02 18:15:00',2999.99,'Shipped'),
(30,30,'2025-02-03 19:00:00',1599.99,'Delivered'),

(31,31,'2025-02-04 10:00:00',299.99,'Delivered'),
(32,32,'2025-02-05 11:15:00',999.99,'Processing'),
(33,33,'2025-02-06 12:30:00',2499.99,'Delivered'),
(34,34,'2025-02-07 13:45:00',699.99,'Delivered'),
(35,35,'2025-02-08 15:00:00',799.99,'Shipped'),
(36,36,'2025-02-09 16:15:00',899.99,'Delivered'),
(37,37,'2025-02-10 17:30:00',999.99,'Delivered'),
(38,38,'2025-02-11 18:45:00',3499.99,'Processing'),
(39,39,'2025-02-12 19:00:00',1499.99,'Delivered'),
(40,40,'2025-02-13 09:45:00',1999.99,'Delivered'),

(41,41,'2025-02-14 10:30:00',799.99,'Shipped'),
(42,42,'2025-02-15 11:45:00',5999.99,'Delivered'),
(43,43,'2025-02-16 12:00:00',1999.99,'Delivered'),
(44,44,'2025-02-17 13:20:00',1499.99,'Processing'),
(45,45,'2025-02-18 14:30:00',1799.99,'Delivered'),
(46,46,'2025-02-19 15:45:00',1299.99,'Delivered'),
(47,47,'2025-02-20 16:50:00',699.99,'Shipped'),
(48,48,'2025-02-21 17:55:00',899.99,'Delivered'),
(49,49,'2025-02-22 18:10:00',2499.99,'Delivered'),
(50,50,'2025-02-23 19:20:00',3999.99,'Processing');

INSERT INTO Orders
(order_id, customer_id, order_date, total_amount, status)
VALUES
(51,51,'2025-02-24 09:15:00',2499.99,'Delivered'),
(52,52,'2025-02-25 10:20:00',1999.99,'Processing'),
(53,53,'2025-02-26 11:10:00',42999.99,'Delivered'),
(54,54,'2025-02-27 12:25:00',69999.99,'Shipped'),
(55,55,'2025-02-28 13:30:00',64999.99,'Delivered'),
(56,56,'2025-03-01 14:45:00',57999.99,'Delivered'),
(57,57,'2025-03-02 15:20:00',28999.99,'Processing'),
(58,58,'2025-03-03 16:35:00',31999.99,'Delivered'),
(59,59,'2025-03-04 17:10:00',2499.99,'Delivered'),
(60,60,'2025-03-05 18:25:00',3999.99,'Shipped'),

(61,61,'2025-03-06 09:40:00',3499.99,'Delivered'),
(62,62,'2025-03-07 10:55:00',1999.99,'Processing'),
(63,63,'2025-03-08 11:15:00',84999.99,'Delivered'),
(64,64,'2025-03-09 12:30:00',49999.99,'Delivered'),
(65,65,'2025-03-10 13:45:00',42999.99,'Shipped'),
(66,66,'2025-03-11 14:50:00',35999.99,'Delivered'),
(67,67,'2025-03-12 15:10:00',999.99,'Delivered'),
(68,68,'2025-03-13 16:25:00',4999.99,'Processing'),
(69,69,'2025-03-14 17:35:00',7999.99,'Delivered'),
(70,70,'2025-03-15 18:40:00',19999.99,'Delivered'),

(71,71,'2025-03-16 09:20:00',999.99,'Shipped'),
(72,72,'2025-03-17 10:35:00',1299.99,'Delivered'),
(73,73,'2025-03-18 11:50:00',799.99,'Delivered'),
(74,74,'2025-03-19 12:15:00',699.99,'Processing'),
(75,75,'2025-03-20 13:30:00',3999.99,'Delivered'),
(76,76,'2025-03-21 14:45:00',1499.99,'Delivered'),
(77,77,'2025-03-22 15:00:00',2499.99,'Shipped'),
(78,78,'2025-03-23 16:20:00',1999.99,'Delivered'),
(79,79,'2025-03-24 17:35:00',3499.99,'Delivered'),
(80,80,'2025-03-25 18:50:00',2799.99,'Processing'),

(81,81,'2025-03-26 09:10:00',399.99,'Delivered'),
(82,82,'2025-03-27 10:25:00',1499.99,'Delivered'),
(83,83,'2025-03-28 11:40:00',899.99,'Shipped'),
(84,84,'2025-03-29 12:55:00',2999.99,'Delivered'),
(85,85,'2025-03-30 13:15:00',899.99,'Delivered'),
(86,86,'2025-03-31 14:30:00',999.99,'Processing'),
(87,87,'2025-04-01 15:45:00',799.99,'Delivered'),
(88,88,'2025-04-02 16:00:00',14999.99,'Delivered'),
(89,89,'2025-04-03 17:20:00',599.99,'Shipped'),
(90,90,'2025-04-04 18:35:00',1799.99,'Delivered'),

(91,91,'2025-04-05 09:50:00',299.99,'Delivered'),
(92,92,'2025-04-06 10:05:00',3499.99,'Processing'),
(93,93,'2025-04-07 11:20:00',499.99,'Delivered'),
(94,94,'2025-04-08 12:35:00',299.99,'Delivered'),
(95,95,'2025-04-09 13:50:00',2499.99,'Shipped'),
(96,96,'2025-04-10 14:15:00',3999.99,'Delivered'),
(97,97,'2025-04-11 15:30:00',349.99,'Delivered'),
(98,98,'2025-04-12 16:45:00',249.99,'Processing'),
(99,99,'2025-04-13 17:00:00',14999.99,'Delivered'),
(100,100,'2025-04-14 18:20:00',24999.99,'Delivered');

INSERT INTO Order_Items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(1,1,1,2,599.99),
(2,2,2,1,1299.99),
(3,3,3,1,34999.99),
(4,4,4,1,79999.99),
(5,5,5,1,55999.99),
(6,6,6,1,62999.99),
(7,7,7,1,59999.99),
(8,8,8,1,52999.99),
(9,9,9,3,1499.99),
(10,10,10,1,7499.99),

(11,11,11,1,6499.99),
(12,12,12,2,5999.99),
(13,13,13,1,54999.99),
(14,14,14,1,62999.99),
(15,15,15,1,28999.99),
(16,16,16,1,39999.99),
(17,17,17,2,3499.99),
(18,18,18,1,8999.99),
(19,19,19,1,6999.99),
(20,20,20,1,5499.99),

(21,21,21,1,799.99),
(22,22,22,2,1499.99),
(23,23,23,1,999.99),
(24,24,24,1,1499.99),
(25,25,25,1,1299.99),
(26,26,26,1,1999.99),
(27,27,27,2,899.99),
(28,28,28,1,2499.99),
(29,29,29,1,2999.99),
(30,30,30,1,1599.99),

(31,31,31,1,299.99),
(32,32,32,1,999.99),
(33,33,33,1,2499.99),
(34,34,34,1,699.99),
(35,35,35,1,799.99),
(36,36,36,1,899.99),
(37,37,37,1,999.99),
(38,38,38,1,3499.99),
(39,39,39,1,1499.99),
(40,40,40,1,1999.99),

(41,41,41,1,799.99),
(42,42,42,1,5999.99),
(43,43,43,1,1999.99),
(44,44,44,1,1499.99),
(45,45,45,1,1799.99),
(46,46,46,1,1299.99),
(47,47,47,1,699.99),
(48,48,48,1,899.99),
(49,49,49,1,2499.99),
(50,50,50,1,3999.99),

(51,51,51,1,2499.99),
(52,52,52,1,1999.99),
(53,53,53,1,42999.99),
(54,54,54,1,69999.99),
(55,55,55,1,64999.99),
(56,56,56,1,57999.99),
(57,57,57,1,28999.99),
(58,58,58,1,31999.99),
(59,59,59,1,2499.99),
(60,60,60,1,3999.99),

(61,61,61,1,3499.99),
(62,62,62,1,1999.99),
(63,63,63,1,84999.99),
(64,64,64,1,49999.99),
(65,65,65,1,42999.99),
(66,66,66,1,35999.99),
(67,67,67,1,999.99),
(68,68,68,1,4999.99),
(69,69,69,1,7999.99),
(70,70,70,1,19999.99),

(71,71,71,1,999.99),
(72,72,72,1,1299.99),
(73,73,73,1,799.99),
(74,74,74,1,699.99),
(75,75,75,1,3999.99),
(76,76,76,1,1499.99),
(77,77,77,1,2499.99),
(78,78,78,1,1999.99),
(79,79,79,1,3499.99),
(80,80,80,1,2799.99),

(81,81,81,1,399.99),
(82,82,82,1,1499.99),
(83,83,83,1,899.99),
(84,84,84,1,2999.99),
(85,85,85,1,899.99),
(86,86,86,1,999.99),
(87,87,87,1,799.99),
(88,88,88,1,14999.99),
(89,89,89,1,599.99),
(90,90,90,1,1799.99),

(91,91,91,1,299.99),
(92,92,92,1,3499.99),
(93,93,93,1,499.99),
(94,94,94,1,299.99),
(95,95,95,1,2499.99),
(96,96,96,1,3999.99),
(97,97,97,1,349.99),
(98,98,98,1,249.99),
(99,99,99,1,14999.99),
(100,100,100,1,24999.99);

INSERT INTO Payments
(payment_id, order_id, payment_date, amount, payment_method, payment_status)
VALUES
(1,1,'2025-01-05 10:20:00',599.99,'UPI','Paid'),
(2,2,'2025-01-06 11:25:00',1299.99,'Credit Card','Paid'),
(3,3,'2025-01-07 09:35:00',34999.99,'Debit Card','Paid'),
(4,4,'2025-01-08 14:50:00',79999.99,'Net Banking','Paid'),
(5,5,'2025-01-09 16:15:00',55999.99,'UPI','Paid'),
(6,6,'2025-01-10 12:05:00',62999.99,'Credit Card','Paid'),
(7,7,'2025-01-11 15:30:00',59999.99,'Debit Card','Paid'),
(8,8,'2025-01-12 17:45:00',52999.99,'UPI','Paid'),
(9,9,'2025-01-13 13:20:00',1499.99,'Cash On Delivery','Refunded'),
(10,10,'2025-01-14 18:25:00',7499.99,'Credit Card','Paid'),

(11,11,'2025-01-15 10:35:00',6499.99,'UPI','Paid'),
(12,12,'2025-01-16 11:20:00',5999.99,'Debit Card','Paid'),
(13,13,'2025-01-17 09:50:00',54999.99,'Net Banking','Paid'),
(14,14,'2025-01-18 14:15:00',62999.99,'Credit Card','Paid'),
(15,15,'2025-01-19 16:55:00',28999.99,'UPI','Paid'),
(16,16,'2025-01-20 12:35:00',39999.99,'Debit Card','Paid'),
(17,17,'2025-01-21 15:10:00',3499.99,'UPI','Paid'),
(18,18,'2025-01-22 17:20:00',8999.99,'Credit Card','Paid'),
(19,19,'2025-01-23 13:55:00',6999.99,'Net Banking','Paid'),
(20,20,'2025-01-24 18:05:00',5499.99,'UPI','Paid'),

(21,21,'2025-01-25 09:25:00',799.99,'UPI','Paid'),
(22,22,'2025-01-26 10:15:00',1499.99,'Credit Card','Paid'),
(23,23,'2025-01-27 11:35:00',999.99,'Debit Card','Paid'),
(24,24,'2025-01-28 12:50:00',1499.99,'UPI','Paid'),
(25,25,'2025-01-29 14:05:00',1299.99,'Net Banking','Paid'),
(26,26,'2025-01-30 15:25:00',1999.99,'Credit Card','Paid'),
(27,27,'2025-01-31 16:15:00',899.99,'Cash On Delivery','Refunded'),
(28,28,'2025-02-01 17:05:00',2499.99,'UPI','Paid'),
(29,29,'2025-02-02 18:20:00',2999.99,'Debit Card','Paid'),
(30,30,'2025-02-03 19:05:00',1599.99,'Credit Card','Paid'),

(31,31,'2025-02-04 10:05:00',299.99,'UPI','Paid'),
(32,32,'2025-02-05 11:20:00',999.99,'Debit Card','Paid'),
(33,33,'2025-02-06 12:35:00',2499.99,'Credit Card','Paid'),
(34,34,'2025-02-07 13:50:00',699.99,'UPI','Paid'),
(35,35,'2025-02-08 15:05:00',799.99,'Net Banking','Paid'),
(36,36,'2025-02-09 16:20:00',899.99,'Credit Card','Paid'),
(37,37,'2025-02-10 17:35:00',999.99,'UPI','Paid'),
(38,38,'2025-02-11 18:50:00',3499.99,'Debit Card','Paid'),
(39,39,'2025-02-12 19:05:00',1499.99,'Credit Card','Paid'),
(40,40,'2025-02-13 09:50:00',1999.99,'UPI','Paid'),

(41,41,'2025-02-14 10:35:00',799.99,'Debit Card','Paid'),
(42,42,'2025-02-15 11:50:00',5999.99,'Credit Card','Paid'),
(43,43,'2025-02-16 12:05:00',1999.99,'UPI','Paid'),
(44,44,'2025-02-17 13:25:00',1499.99,'Debit Card','Paid'),
(45,45,'2025-02-18 14:35:00',1799.99,'Credit Card','Paid'),
(46,46,'2025-02-19 15:50:00',1299.99,'UPI','Paid'),
(47,47,'2025-02-20 16:55:00',699.99,'Net Banking','Paid'),
(48,48,'2025-02-21 18:00:00',899.99,'Credit Card','Paid'),
(49,49,'2025-02-22 18:15:00',2499.99,'UPI','Paid'),
(50,50,'2025-02-23 19:25:00',3999.99,'Debit Card','Paid');
INSERT INTO Payments
(payment_id, order_id, payment_date, amount, payment_method, payment_status)
VALUES
(51,51,'2025-02-24 09:20:00',2499.99,'UPI','Paid'),
(52,52,'2025-02-25 10:25:00',1999.99,'Credit Card','Paid'),
(53,53,'2025-02-26 11:15:00',42999.99,'Debit Card','Paid'),
(54,54,'2025-02-27 12:30:00',69999.99,'Net Banking','Paid'),
(55,55,'2025-02-28 13:35:00',64999.99,'UPI','Paid'),
(56,56,'2025-03-01 14:50:00',57999.99,'Credit Card','Paid'),
(57,57,'2025-03-02 15:25:00',28999.99,'Debit Card','Paid'),
(58,58,'2025-03-03 16:40:00',31999.99,'UPI','Paid'),
(59,59,'2025-03-04 17:15:00',2499.99,'Credit Card','Paid'),
(60,60,'2025-03-05 18:30:00',3999.99,'Debit Card','Paid'),

(61,61,'2025-03-06 09:45:00',3499.99,'UPI','Paid'),
(62,62,'2025-03-07 11:00:00',1999.99,'Credit Card','Paid'),
(63,63,'2025-03-08 11:20:00',84999.99,'Net Banking','Paid'),
(64,64,'2025-03-09 12:35:00',49999.99,'Debit Card','Paid'),
(65,65,'2025-03-10 13:50:00',42999.99,'UPI','Paid'),
(66,66,'2025-03-11 14:55:00',35999.99,'Credit Card','Paid'),
(67,67,'2025-03-12 15:15:00',999.99,'UPI','Paid'),
(68,68,'2025-03-13 16:30:00',4999.99,'Debit Card','Paid'),
(69,69,'2025-03-14 17:40:00',7999.99,'Credit Card','Paid'),
(70,70,'2025-03-15 18:45:00',19999.99,'UPI','Paid'),

(71,71,'2025-03-16 09:25:00',999.99,'Debit Card','Paid'),
(72,72,'2025-03-17 10:40:00',1299.99,'Credit Card','Paid'),
(73,73,'2025-03-18 11:55:00',799.99,'UPI','Paid'),
(74,74,'2025-03-19 12:20:00',699.99,'Debit Card','Paid'),
(75,75,'2025-03-20 13:35:00',3999.99,'Credit Card','Paid'),
(76,76,'2025-03-21 14:50:00',1499.99,'UPI','Paid'),
(77,77,'2025-03-22 15:05:00',2499.99,'Debit Card','Paid'),
(78,78,'2025-03-23 16:25:00',1999.99,'Credit Card','Paid'),
(79,79,'2025-03-24 17:40:00',3499.99,'UPI','Paid'),
(80,80,'2025-03-25 18:55:00',2799.99,'Debit Card','Paid'),

(81,81,'2025-03-26 09:15:00',399.99,'UPI','Paid'),
(82,82,'2025-03-27 10:30:00',1499.99,'Credit Card','Paid'),
(83,83,'2025-03-28 11:45:00',899.99,'Debit Card','Paid'),
(84,84,'2025-03-29 13:00:00',2999.99,'UPI','Paid'),
(85,85,'2025-03-30 13:20:00',899.99,'Credit Card','Paid'),
(86,86,'2025-03-31 14:35:00',999.99,'Debit Card','Paid'),
(87,87,'2025-04-01 15:50:00',799.99,'UPI','Paid'),
(88,88,'2025-04-02 16:05:00',14999.99,'Credit Card','Paid'),
(89,89,'2025-04-03 17:25:00',599.99,'Debit Card','Paid'),
(90,90,'2025-04-04 18:40:00',1799.99,'UPI','Paid'),

(91,91,'2025-04-05 09:55:00',299.99,'Credit Card','Paid'),
(92,92,'2025-04-06 10:10:00',3499.99,'Debit Card','Paid'),
(93,93,'2025-04-07 11:25:00',499.99,'UPI','Paid'),
(94,94,'2025-04-08 12:40:00',299.99,'Credit Card','Paid'),
(95,95,'2025-04-09 13:55:00',2499.99,'Debit Card','Paid'),
(96,96,'2025-04-10 14:20:00',3999.99,'UPI','Paid'),
(97,97,'2025-04-11 15:35:00',349.99,'Credit Card','Paid'),
(98,98,'2025-04-12 16:50:00',249.99,'Debit Card','Paid'),
(99,99,'2025-04-13 17:05:00',14999.99,'UPI','Paid'),
(100,100,'2025-04-14 18:25:00',24999.99,'Credit Card','Paid');


INSERT INTO Shipping
(shipping_id, order_id, shipment_date, delivery_date, shipping_status)
VALUES
(1,1,'2025-01-06 08:00:00','2025-01-08 18:30:00','Delivered'),
(2,2,'2025-01-07 08:15:00','2025-01-09 17:45:00','Delivered'),
(3,3,'2025-01-08 09:00:00',NULL,'In Transit'),
(4,4,'2025-01-09 09:30:00','2025-01-11 19:00:00','Delivered'),
(5,5,'2025-01-10 10:00:00',NULL,'Shipped'),
(6,6,'2025-01-11 10:20:00','2025-01-13 16:20:00','Delivered'),
(7,7,'2025-01-12 11:00:00',NULL,'In Transit'),
(8,8,'2025-01-13 11:25:00','2025-01-15 20:10:00','Delivered'),
(9,9,NULL,NULL,'Cancelled'),
(10,10,'2025-01-15 12:00:00','2025-01-17 18:00:00','Delivered'),

(11,11,'2025-01-16 08:45:00','2025-01-18 17:30:00','Delivered'),
(12,12,'2025-01-17 09:15:00',NULL,'Shipped'),
(13,13,'2025-01-18 09:50:00','2025-01-20 19:15:00','Delivered'),
(14,14,'2025-01-19 10:10:00',NULL,'In Transit'),
(15,15,'2025-01-20 10:40:00','2025-01-22 18:45:00','Delivered'),
(16,16,'2025-01-21 11:05:00','2025-01-23 16:55:00','Delivered'),
(17,17,'2025-01-22 11:30:00',NULL,'Shipped'),
(18,18,'2025-01-23 12:00:00','2025-01-25 20:05:00','Delivered'),
(19,19,'2025-01-24 12:20:00',NULL,'In Transit'),
(20,20,'2025-01-25 12:45:00','2025-01-27 17:25:00','Delivered'),

(21,21,'2025-01-26 08:10:00','2025-01-28 18:10:00','Delivered'),
(22,22,'2025-01-27 08:35:00',NULL,'Shipped'),
(23,23,'2025-01-28 09:05:00','2025-01-30 19:20:00','Delivered'),
(24,24,'2025-01-29 09:25:00',NULL,'In Transit'),
(25,25,'2025-01-30 10:00:00','2025-02-01 18:00:00','Delivered'),
(26,26,'2025-01-31 10:20:00','2025-02-02 16:40:00','Delivered'),
(27,27,NULL,NULL,'Cancelled'),
(28,28,'2025-02-02 11:00:00','2025-02-04 20:00:00','Delivered'),
(29,29,'2025-02-03 11:30:00',NULL,'Shipped'),
(30,30,'2025-02-04 12:10:00','2025-02-06 17:15:00','Delivered'),

(31,31,'2025-02-05 08:20:00','2025-02-07 18:35:00','Delivered'),
(32,32,'2025-02-06 08:50:00',NULL,'In Transit'),
(33,33,'2025-02-07 09:20:00','2025-02-09 19:00:00','Delivered'),
(34,34,'2025-02-08 09:45:00','2025-02-10 16:10:00','Delivered'),
(35,35,'2025-02-09 10:05:00',NULL,'Shipped'),
(36,36,'2025-02-10 10:35:00','2025-02-12 18:25:00','Delivered'),
(37,37,'2025-02-11 11:00:00','2025-02-13 17:50:00','Delivered'),
(38,38,'2025-02-12 11:20:00',NULL,'In Transit'),
(39,39,'2025-02-13 11:55:00','2025-02-15 19:30:00','Delivered'),
(40,40,'2025-02-14 12:15:00','2025-02-16 16:45:00','Delivered'),

(41,41,'2025-02-15 08:40:00',NULL,'Shipped'),
(42,42,'2025-02-16 09:10:00','2025-02-18 18:15:00','Delivered'),
(43,43,'2025-02-17 09:35:00','2025-02-19 17:05:00','Delivered'),
(44,44,NULL,NULL,'Cancelled'),
(45,45,'2025-02-19 10:25:00','2025-02-21 19:45:00','Delivered'),
(46,46,'2025-02-20 10:50:00','2025-02-22 16:30:00','Delivered'),
(47,47,'2025-02-21 11:15:00',NULL,'In Transit'),
(48,48,'2025-02-22 11:40:00','2025-02-24 18:50:00','Delivered'),
(49,49,'2025-02-23 12:05:00','2025-02-25 17:20:00','Delivered'),
(50,50,'2025-02-24 12:30:00',NULL,'Shipped'),

(51,51,'2025-02-25 08:15:00','2025-02-27 19:00:00','Delivered'),
(52,52,'2025-02-26 08:40:00',NULL,'In Transit'),
(53,53,'2025-02-27 09:05:00','2025-03-01 16:55:00','Delivered'),
(54,54,'2025-02-28 09:30:00','2025-03-02 18:05:00','Delivered'),
(55,55,'2025-03-01 10:00:00',NULL,'Shipped'),
(56,56,'2025-03-02 10:25:00','2025-03-04 17:35:00','Delivered'),
(57,57,'2025-03-03 10:50:00','2025-03-05 19:10:00','Delivered'),
(58,58,'2025-03-04 11:20:00',NULL,'In Transit'),
(59,59,'2025-03-05 11:45:00','2025-03-07 16:25:00','Delivered'),
(60,60,'2025-03-06 12:10:00','2025-03-08 18:40:00','Delivered'),

(61,61,'2025-03-07 08:30:00',NULL,'Shipped'),
(62,62,'2025-03-08 08:55:00','2025-03-10 17:15:00','Delivered'),
(63,63,'2025-03-09 09:20:00','2025-03-11 19:25:00','Delivered'),
(64,64,'2025-03-10 09:45:00',NULL,'In Transit'),
(65,65,'2025-03-11 10:05:00','2025-03-13 16:50:00','Delivered'),
(66,66,'2025-03-12 10:30:00','2025-03-14 18:05:00','Delivered'),
(67,67,'2025-03-13 10:55:00',NULL,'Shipped'),
(68,68,'2025-03-14 11:20:00','2025-03-16 17:40:00','Delivered'),
(69,69,'2025-03-15 11:45:00','2025-03-17 19:00:00','Delivered'),
(70,70,'2025-03-16 12:10:00',NULL,'In Transit'),

(71,71,'2025-03-17 08:10:00','2025-03-19 16:20:00','Delivered'),
(72,72,'2025-03-18 08:35:00','2025-03-20 18:30:00','Delivered'),
(73,73,'2025-03-19 09:00:00',NULL,'Shipped'),
(74,74,'2025-03-20 09:25:00','2025-03-22 17:10:00','Delivered'),
(75,75,'2025-03-21 09:50:00','2025-03-23 19:15:00','Delivered'),
(76,76,'2025-03-22 10:15:00',NULL,'In Transit'),
(77,77,'2025-03-23 10:40:00','2025-03-25 16:45:00','Delivered'),
(78,78,'2025-03-24 11:05:00','2025-03-26 18:05:00','Delivered'),
(79,79,'2025-03-25 11:30:00',NULL,'Shipped'),
(80,80,'2025-03-26 11:55:00','2025-03-28 17:25:00','Delivered'),

(81,81,'2025-03-27 08:45:00','2025-03-29 19:35:00','Delivered'),
(82,82,'2025-03-28 09:10:00',NULL,'In Transit'),
(83,83,'2025-03-29 09:35:00','2025-03-31 16:15:00','Delivered'),
(84,84,'2025-03-30 10:00:00','2025-04-01 18:10:00','Delivered'),
(85,85,'2025-03-31 10:25:00',NULL,'Shipped'),
(86,86,'2025-04-01 10:50:00','2025-04-03 17:00:00','Delivered'),
(87,87,'2025-04-02 11:15:00','2025-04-04 19:20:00','Delivered'),
(88,88,'2025-04-03 11:40:00',NULL,'In Transit'),
(89,89,'2025-04-04 12:05:00','2025-04-06 16:35:00','Delivered'),
(90,90,'2025-04-05 12:30:00','2025-04-07 18:45:00','Delivered'),

(91,91,'2025-04-06 08:20:00',NULL,'Shipped'),
(92,92,'2025-04-07 08:45:00','2025-04-09 17:30:00','Delivered'),
(93,93,'2025-04-08 09:10:00','2025-04-10 19:00:00','Delivered'),
(94,94,'2025-04-09 09:35:00',NULL,'In Transit'),
(95,95,'2025-04-10 10:00:00','2025-04-12 16:25:00','Delivered'),
(96,96,'2025-04-11 10:25:00','2025-04-13 18:20:00','Delivered'),
(97,97,'2025-04-12 10:50:00',NULL,'Shipped'),
(98,98,'2025-04-13 11:15:00','2025-04-15 17:15:00','Delivered'),
(99,99,'2025-04-14 11:40:00','2025-04-16 19:10:00','Delivered'),
(100,100,'2025-04-15 12:05:00',NULL,'In Transit');

INSERT INTO Reviews
(review_id, product_id, customer_id, rating, comment)
VALUES
(1,1,1,5,'Excellent product'),
(2,2,2,4,'Good quality'),
(3,3,3,5,'Highly recommended'),
(4,4,4,4,'Worth the price'),
(5,5,5,3,'Average experience'),
(6,6,6,5,'Very satisfied'),
(7,7,7,4,'Good performance'),
(8,8,8,5,'Amazing product'),
(9,9,9,2,'Could be better'),
(10,10,10,4,'Works as expected'),

(11,11,11,5,'Excellent controller'),
(12,12,12,4,'Nice gaming accessory'),
(13,13,13,5,'Crystal clear display'),
(14,14,14,4,'Good TV'),
(15,15,15,5,'Useful appliance'),
(16,16,16,4,'Energy efficient'),
(17,17,17,5,'Excellent kitchen tool'),
(18,18,18,4,'Very handy'),
(19,19,19,5,'Comfortable chair'),
(20,20,20,4,'Strong and durable'),

(21,21,21,5,'Looks beautiful'),
(22,22,22,4,'Nice decoration'),
(23,23,23,5,'Comfortable shirt'),
(24,24,24,4,'Stylish dress'),
(25,25,25,5,'Perfect fit'),
(26,26,26,4,'Good jeans'),
(27,27,27,5,'Very comfortable'),
(28,28,28,4,'Good quality'),
(29,29,29,5,'Excellent shoes'),
(30,30,30,4,'Comfortable sandals'),

(31,31,31,5,'Refreshing face wash'),
(32,32,32,4,'Nice colors'),
(33,33,33,5,'Good supplement'),
(34,34,34,4,'Helpful vitamins'),
(35,35,35,5,'Excellent book'),
(36,36,36,4,'Easy to understand'),
(37,37,37,5,'Perfect for exercise'),
(38,38,38,4,'Good quality weights'),
(39,39,39,5,'Kids love it'),
(40,40,40,4,'Fun toy'),

(41,41,41,5,'Useful baby product'),
(42,42,42,4,'Strong stroller'),
(43,43,43,5,'Useful car accessory'),
(44,44,44,4,'Comfortable helmet'),
(45,45,45,5,'Pet enjoys it'),
(46,46,46,4,'Good quality'),
(47,47,47,5,'Fresh product'),
(48,48,48,4,'Good cooking oil'),
(49,49,49,5,'Beautiful chain'),
(50,50,50,4,'Elegant ring');

INSERT INTO Reviews
(review_id, product_id, customer_id, rating, comment)
VALUES
(51,51,51,5,'Excellent earbuds'),
(52,52,52,4,'Loud sound'),
(53,53,53,5,'Fast mobile'),
(54,54,54,5,'Premium phone'),
(55,55,55,4,'Reliable laptop'),
(56,56,56,5,'Good performance'),
(57,57,57,4,'Nice tablet'),
(58,58,58,5,'Smooth experience'),
(59,59,59,4,'Useful webcam'),
(60,60,60,5,'Great keyboard'),

(61,61,61,5,'Comfortable headset'),
(62,62,62,4,'Responsive mouse'),
(63,63,63,5,'Fantastic TV'),
(64,64,64,4,'Bright display'),
(65,65,65,5,'Cools quickly'),
(66,66,66,4,'Very useful'),
(67,67,67,5,'Boils water fast'),
(68,68,68,4,'Healthy cooking'),
(69,69,69,5,'Strong bookshelf'),
(70,70,70,4,'Good dining table'),

(71,71,71,5,'Nice frame'),
(72,72,72,4,'Looks realistic'),
(73,73,73,5,'Comfortable tshirt'),
(74,74,74,4,'Nice top'),
(75,75,75,5,'Stylish blazer'),
(76,76,76,4,'Comfortable trousers'),
(77,77,77,5,'Beautiful saree'),
(78,78,78,4,'Useful handbag'),
(79,79,79,5,'Excellent shoes'),
(80,80,80,4,'Comfortable sneakers'),

(81,81,81,5,'Good shampoo'),
(82,82,82,4,'Long lasting perfume'),
(83,83,83,5,'Healthy supplement'),
(84,84,84,4,'Useful tracker'),
(85,85,85,5,'Great book'),
(86,86,86,4,'Helpful guide'),
(87,87,87,5,'Excellent bands'),
(88,88,88,4,'Good exercise bike'),
(89,89,89,5,'Fun puzzle'),
(90,90,90,4,'Nice train set'),

(91,91,91,5,'Useful bottle'),
(92,92,92,4,'Good walker'),
(93,93,93,5,'Very practical'),
(94,94,94,4,'Pleasant smell'),
(95,95,95,5,'Pet loves it'),
(96,96,96,4,'Good cage'),
(97,97,97,5,'Healthy flour'),
(98,98,98,4,'Refreshing tea'),
(99,99,99,5,'Beautiful earrings'),
(100,100,100,5,'Luxury watch');

INSERT INTO Wishlist
(wishlist_id, customer_id, product_id, added_date)
VALUES
(1,1,10,'2025-01-01 10:00:00'),
(2,2,20,'2025-01-02 10:00:00'),
(3,3,30,'2025-01-03 10:00:00'),
(4,4,40,'2025-01-04 10:00:00'),
(5,5,50,'2025-01-05 10:00:00'),
(6,6,60,'2025-01-06 10:00:00'),
(7,7,70,'2025-01-07 10:00:00'),
(8,8,80,'2025-01-08 10:00:00'),
(9,9,90,'2025-01-09 10:00:00'),
(10,10,100,'2025-01-10 10:00:00'),

(11,11,9,'2025-01-11 10:00:00'),
(12,12,19,'2025-01-12 10:00:00'),
(13,13,29,'2025-01-13 10:00:00'),
(14,14,39,'2025-01-14 10:00:00'),
(15,15,49,'2025-01-15 10:00:00'),
(16,16,59,'2025-01-16 10:00:00'),
(17,17,69,'2025-01-17 10:00:00'),
(18,18,79,'2025-01-18 10:00:00'),
(19,19,89,'2025-01-19 10:00:00'),
(20,20,99,'2025-01-20 10:00:00'),

(21,21,8,'2025-01-21 10:00:00'),
(22,22,18,'2025-01-22 10:00:00'),
(23,23,28,'2025-01-23 10:00:00'),
(24,24,38,'2025-01-24 10:00:00'),
(25,25,48,'2025-01-25 10:00:00'),
(26,26,58,'2025-01-26 10:00:00'),
(27,27,68,'2025-01-27 10:00:00'),
(28,28,78,'2025-01-28 10:00:00'),
(29,29,88,'2025-01-29 10:00:00'),
(30,30,98,'2025-01-30 10:00:00'),

(31,31,7,'2025-01-31 10:00:00'),
(32,32,17,'2025-02-01 10:00:00'),
(33,33,27,'2025-02-02 10:00:00'),
(34,34,37,'2025-02-03 10:00:00'),
(35,35,47,'2025-02-04 10:00:00'),
(36,36,57,'2025-02-05 10:00:00'),
(37,37,67,'2025-02-06 10:00:00'),
(38,38,77,'2025-02-07 10:00:00'),
(39,39,87,'2025-02-08 10:00:00'),
(40,40,97,'2025-02-09 10:00:00'),

(41,41,6,'2025-02-10 10:00:00'),
(42,42,16,'2025-02-11 10:00:00'),
(43,43,26,'2025-02-12 10:00:00'),
(44,44,36,'2025-02-13 10:00:00'),
(45,45,46,'2025-02-14 10:00:00'),
(46,46,56,'2025-02-15 10:00:00'),
(47,47,66,'2025-02-16 10:00:00'),
(48,48,76,'2025-02-17 10:00:00'),
(49,49,86,'2025-02-18 10:00:00'),
(50,50,96,'2025-02-19 10:00:00'),

(51,51,5,'2025-02-20 10:00:00'),
(52,52,15,'2025-02-21 10:00:00'),
(53,53,25,'2025-02-22 10:00:00'),
(54,54,35,'2025-02-23 10:00:00'),
(55,55,45,'2025-02-24 10:00:00'),
(56,56,55,'2025-02-25 10:00:00'),
(57,57,65,'2025-02-26 10:00:00'),
(58,58,75,'2025-02-27 10:00:00'),
(59,59,85,'2025-02-28 10:00:00'),
(60,60,95,'2025-03-01 10:00:00'),

(61,61,4,'2025-03-02 10:00:00'),
(62,62,14,'2025-03-03 10:00:00'),
(63,63,24,'2025-03-04 10:00:00'),
(64,64,34,'2025-03-05 10:00:00'),
(65,65,44,'2025-03-06 10:00:00'),
(66,66,54,'2025-03-07 10:00:00'),
(67,67,64,'2025-03-08 10:00:00'),
(68,68,74,'2025-03-09 10:00:00'),
(69,69,84,'2025-03-10 10:00:00'),
(70,70,94,'2025-03-11 10:00:00'),

(71,71,3,'2025-03-12 10:00:00'),
(72,72,13,'2025-03-13 10:00:00'),
(73,73,23,'2025-03-14 10:00:00'),
(74,74,33,'2025-03-15 10:00:00'),
(75,75,43,'2025-03-16 10:00:00'),
(76,76,53,'2025-03-17 10:00:00'),
(77,77,63,'2025-03-18 10:00:00'),
(78,78,73,'2025-03-19 10:00:00'),
(79,79,83,'2025-03-20 10:00:00'),
(80,80,93,'2025-03-21 10:00:00'),

(81,81,2,'2025-03-22 10:00:00'),
(82,82,12,'2025-03-23 10:00:00'),
(83,83,22,'2025-03-24 10:00:00'),
(84,84,32,'2025-03-25 10:00:00'),
(85,85,42,'2025-03-26 10:00:00'),
(86,86,52,'2025-03-27 10:00:00'),
(87,87,62,'2025-03-28 10:00:00'),
(88,88,72,'2025-03-29 10:00:00'),
(89,89,82,'2025-03-30 10:00:00'),
(90,90,92,'2025-03-31 10:00:00'),

(91,91,1,'2025-04-01 10:00:00'),
(92,92,11,'2025-04-02 10:00:00'),
(93,93,21,'2025-04-03 10:00:00'),
(94,94,31,'2025-04-04 10:00:00'),
(95,95,41,'2025-04-05 10:00:00'),
(96,96,51,'2025-04-06 10:00:00'),
(97,97,61,'2025-04-07 10:00:00'),
(98,98,71,'2025-04-08 10:00:00'),
(99,99,81,'2025-04-09 10:00:00'),
(100,100,91,'2025-04-10 10:00:00');

INSERT INTO Coupons
(coupon_id, coupon_code, discount_percent, expiry_date)
VALUES
(1,'SAVE5',5,'2026-12-31'),
(2,'SAVE10',10,'2026-12-31'),
(3,'SAVE15',15,'2026-12-31'),
(4,'SAVE20',20,'2026-12-31'),
(5,'SAVE25',25,'2026-12-31'),
(6,'NEWUSER5',5,'2026-12-31'),
(7,'NEWUSER10',10,'2026-12-31'),
(8,'WELCOME15',15,'2026-12-31'),
(9,'WELCOME20',20,'2026-12-31'),
(10,'MEGA25',25,'2026-12-31'),

(11,'COUPON11',5,'2026-11-30'),
(12,'COUPON12',10,'2026-11-30'),
(13,'COUPON13',15,'2026-11-30'),
(14,'COUPON14',20,'2026-11-30'),
(15,'COUPON15',25,'2026-11-30'),
(16,'COUPON16',5,'2026-10-31'),
(17,'COUPON17',10,'2026-10-31'),
(18,'COUPON18',15,'2026-10-31'),
(19,'COUPON19',20,'2026-10-31'),
(20,'COUPON20',25,'2026-10-31'),

(21,'COUPON21',5,'2026-09-30'),
(22,'COUPON22',10,'2026-09-30'),
(23,'COUPON23',15,'2026-09-30'),
(24,'COUPON24',20,'2026-09-30'),
(25,'COUPON25',25,'2026-09-30'),
(26,'COUPON26',5,'2026-08-31'),
(27,'COUPON27',10,'2026-08-31'),
(28,'COUPON28',15,'2026-08-31'),
(29,'COUPON29',20,'2026-08-31'),
(30,'COUPON30',25,'2026-08-31'),

(31,'COUPON31',5,'2026-07-31'),
(32,'COUPON32',10,'2026-07-31'),
(33,'COUPON33',15,'2026-07-31'),
(34,'COUPON34',20,'2026-07-31'),
(35,'COUPON35',25,'2026-07-31'),
(36,'COUPON36',5,'2026-06-30'),
(37,'COUPON37',10,'2026-06-30'),
(38,'COUPON38',15,'2026-06-30'),
(39,'COUPON39',20,'2026-06-30'),
(40,'COUPON40',25,'2026-06-30'),

(41,'COUPON41',5,'2026-05-31'),
(42,'COUPON42',10,'2026-05-31'),
(43,'COUPON43',15,'2026-05-31'),
(44,'COUPON44',20,'2026-05-31'),
(45,'COUPON45',25,'2026-05-31'),
(46,'COUPON46',5,'2026-04-30'),
(47,'COUPON47',10,'2026-04-30'),
(48,'COUPON48',15,'2026-04-30'),
(49,'COUPON49',20,'2026-04-30'),
(50,'COUPON50',25,'2026-04-30'),

(51,'COUPON51',5,'2026-03-31'),
(52,'COUPON52',10,'2026-03-31'),
(53,'COUPON53',15,'2026-03-31'),
(54,'COUPON54',20,'2026-03-31'),
(55,'COUPON55',25,'2026-03-31'),
(56,'COUPON56',5,'2026-02-28'),
(57,'COUPON57',10,'2026-02-28'),
(58,'COUPON58',15,'2026-02-28'),
(59,'COUPON59',20,'2026-02-28'),
(60,'COUPON60',25,'2026-02-28'),

(61,'COUPON61',5,'2027-01-31'),
(62,'COUPON62',10,'2027-01-31'),
(63,'COUPON63',15,'2027-01-31'),
(64,'COUPON64',20,'2027-01-31'),
(65,'COUPON65',25,'2027-01-31'),
(66,'COUPON66',5,'2027-02-28'),
(67,'COUPON67',10,'2027-02-28'),
(68,'COUPON68',15,'2027-02-28'),
(69,'COUPON69',20,'2027-02-28'),
(70,'COUPON70',25,'2027-02-28'),

(71,'COUPON71',5,'2027-03-31'),
(72,'COUPON72',10,'2027-03-31'),
(73,'COUPON73',15,'2027-03-31'),
(74,'COUPON74',20,'2027-03-31'),
(75,'COUPON75',25,'2027-03-31'),
(76,'COUPON76',5,'2027-04-30'),
(77,'COUPON77',10,'2027-04-30'),
(78,'COUPON78',15,'2027-04-30'),
(79,'COUPON79',20,'2027-04-30'),
(80,'COUPON80',25,'2027-04-30'),

(81,'COUPON81',5,'2027-05-31'),
(82,'COUPON82',10,'2027-05-31'),
(83,'COUPON83',15,'2027-05-31'),
(84,'COUPON84',20,'2027-05-31'),
(85,'COUPON85',25,'2027-05-31'),
(86,'COUPON86',5,'2027-06-30'),
(87,'COUPON87',10,'2027-06-30'),
(88,'COUPON88',15,'2027-06-30'),
(89,'COUPON89',20,'2027-06-30'),
(90,'COUPON90',25,'2027-06-30'),

(91,'COUPON91',5,'2027-07-31'),
(92,'COUPON92',10,'2027-07-31'),
(93,'COUPON93',15,'2027-07-31'),
(94,'COUPON94',20,'2027-07-31'),
(95,'COUPON95',25,'2027-07-31'),
(96,'COUPON96',5,'2027-08-31'),
(97,'COUPON97',10,'2027-08-31'),
(98,'COUPON98',15,'2027-08-31'),
(99,'COUPON99',20,'2027-08-31'),
(100,'COUPON100',25,'2027-08-31');

-- Display all customer details
SELECT * FROM Customers;

-- Display customer first name and email
SELECT first_name, email
FROM Customers;

-- Display all products
SELECT * FROM Products;

-- Display product name and price
SELECT product_name, price
FROM Products;

-- Find products costing more than ₹5000
SELECT *
FROM Products
WHERE price > 5000;

-- Find products costing less than ₹1000
SELECT *
FROM Products
WHERE price < 1000;

-- Find customers living in Chennai
SELECT *
FROM Addresses
WHERE city = 'Chennai';

-- Find customers living in Bengaluru
SELECT *
FROM Addresses
WHERE city = 'Bengaluru';

-- Display all delivered orders
SELECT *
FROM Orders
WHERE status = 'Delivered';

-- Display all processing orders
SELECT *
FROM Orders
WHERE status = 'Processing';

-- Show unique cities where customers live
SELECT DISTINCT city
FROM Addresses;

-- Show unique order statuses
SELECT DISTINCT status
FROM Orders;

-- Display products sorted by highest price
SELECT *
FROM Products
ORDER BY price DESC;

-- Display products sorted by lowest price
SELECT *
FROM Products
ORDER BY price ASC;

-- Show latest orders first
SELECT *
FROM Orders
ORDER BY order_date DESC;

-- Display first 10 customers
SELECT *
FROM Customers
LIMIT 10;

-- Display top 5 expensive products
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 5;

-- Find products priced between ₹1000 and ₹5000
SELECT *
FROM Products
WHERE price BETWEEN 1000 AND 5000;

-- Find products not priced between ₹1000 and ₹5000
SELECT *
FROM Products
WHERE price NOT BETWEEN 1000 AND 5000;

-- Find products belonging to category 1, 2, or 3
SELECT *
FROM Products
WHERE category_id IN (1,2,3);

-- Find products not belonging to category 1, 2, or 3
SELECT *
FROM Products
WHERE category_id NOT IN (1,2,3);

-- Find customers whose first name starts with J
SELECT *
FROM Customers
WHERE first_name LIKE 'J%';

-- Find customers whose first name ends with n
SELECT *
FROM Customers
WHERE first_name LIKE '%n';

-- Find products containing the word Phone
SELECT *
FROM Products
WHERE product_name LIKE '%Phone%';

-- Find customers whose email is gmail
SELECT *
FROM Customers
WHERE email LIKE '%gmail.com';

-- Count total customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- Count total products
SELECT COUNT(*) AS total_products
FROM Products;

-- Find highest product price
SELECT MAX(price) AS highest_price
FROM Products;

-- Find lowest product price
SELECT MIN(price) AS lowest_price
FROM Products;

-- Find average product price
SELECT AVG(price) AS average_price
FROM Products;

-- Find total stock available
SELECT SUM(stock_quantity) AS total_stock
FROM Products;

-- Display customer name and city
SELECT c.first_name,
       c.last_name,
       a.city
FROM Customers c
JOIN Addresses a
ON c.customer_id = a.customer_id;

-- Display products with category names
SELECT p.product_name,
       c.category_name
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;

-- Display products with supplier names
SELECT p.product_name,
       s.supplier_name
FROM Products p
JOIN Suppliers s
ON p.supplier_id = s.supplier_id;

-- Display orders with customer names
SELECT o.order_id,
       c.first_name,
       o.total_amount
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id;

-- Display order items with product names
SELECT oi.order_item_id,
       p.product_name,
       oi.quantity
FROM Order_Items oi
JOIN Products p
ON oi.product_id = p.product_id;

-- Display all customers and their orders including customers with no orders
SELECT c.first_name,
       o.order_id
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

-- Display all orders and customer names including unmatched orders
SELECT c.first_name,
       o.order_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

-- Count orders placed by each customer
SELECT customer_id,
       COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id;

-- Find total amount spent by each customer
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

-- Find average order value for each customer
SELECT customer_id,
       AVG(total_amount) AS avg_order
FROM Orders
GROUP BY customer_id;

-- Count orders by status
SELECT status,
       COUNT(*) AS total_orders
FROM Orders
GROUP BY status;

-- Find customers who placed more than one order
SELECT customer_id,
       COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Find customers who spent more than ₹10000
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 10000;

-- Find products never ordered
SELECT *
FROM Products
WHERE product_id NOT IN
(
SELECT product_id
FROM Order_Items
);

-- Find customers who never placed an order
SELECT *
FROM Customers
WHERE customer_id NOT IN
(
SELECT customer_id
FROM Orders
);

-- Find products whose price is above average
SELECT *
FROM Products
WHERE price >
(
SELECT AVG(price)
FROM Products
);

-- Find customer who spent the most
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 1;

-- Find most ordered product
SELECT product_id,
       SUM(quantity) AS total_quantity
FROM Order_Items
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 1;

-- Calculate revenue generated by each product
SELECT product_id,
       SUM(quantity * unit_price) AS revenue
FROM Order_Items
GROUP BY product_id;

-- Calculate revenue generated by each category
SELECT c.category_name,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM Categories c
JOIN Products p
ON c.category_id = p.category_id
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY c.category_name;

-- Find average rating for each product
SELECT product_id,
       AVG(rating) AS avg_rating
FROM Reviews
GROUP BY product_id;

-- Find products with average rating above 4
SELECT product_id,
       AVG(rating) AS avg_rating
FROM Reviews
GROUP BY product_id
HAVING AVG(rating) > 4;

-- Generate monthly sales report
SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS monthly_sales
FROM Orders
GROUP BY MONTH(order_date);

-- Calculate total inventory value
SELECT SUM(price * stock_quantity) AS inventory_value
FROM Products;

-- Rank products by revenue
SELECT product_id,
       SUM(quantity * unit_price) AS revenue,
       RANK() OVER
       (
         ORDER BY SUM(quantity * unit_price) DESC
       ) AS ranking
FROM Order_Items
GROUP BY product_id;

-- Find top category by revenue
SELECT c.category_name,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM Categories c
JOIN Products p
ON c.category_id = p.category_id
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY revenue DESC
LIMIT 1;

-- Generate running sales total by order date
SELECT order_date,
       total_amount,
       SUM(total_amount)
       OVER (ORDER BY order_date) AS running_total
FROM Orders;

-- Generate complete customer purchase report
SELECT c.customer_id,
       c.first_name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,
         c.first_name;