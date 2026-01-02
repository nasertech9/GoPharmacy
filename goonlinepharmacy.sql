-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2025 at 01:28 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `goonlinepharmacy`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `brand_ID` int(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`brand_ID`, `name`, `description`, `logo_url`) VALUES
(1, 'Maybelline', 'Maybelline is an American multinational cosmetics brand, known for its innovative, affordable, and on-trend makeup that empowers self-expression. Founded in 1915 and now a subsidiary of the L\'Oréal Group, it offers a wide range of products including foundation, mascara, and lipstick, inspired by New York City\'s \"urban edge\". ', 'https://www.google.com/imgres?q=description%20of%20maybelline%20brand&imgurl=https%3A%2F%2Fwww.happi.com%2Fwp-content%2Fuploads%2F2024%2F03%2FMaybelline.jpg&imgrefurl=https%3A%2F%2Fwww.happi.com%2Ftop-company-brands%2Fmaybelline%2F&docid=FockfW6mNTloZM&tb'),
(2, 'Elvive', 'L\'Oréal Paris Elvive is a comprehensive range of hair care treatments that provides targeted solutions for every hair type, with advanced formulas to nourish, repair, and strengthen hair. Each product line is designed to address specific hair concerns, from dryness and damage to dullness and hair fall', 'https://www.google.com/imgres?q=elvive%20logo&imgurl=https%3A%2F%2Falbadeel.org%2Fwp-content%2Fuploads%2F2023%2F11%2F%25D8%25A7%25D9%2584%25D9%2581%25D9%258A%25D9%2581-ELVIVE-Featured-Image.png&imgrefurl=https%3A%2F%2Falbadeel.org%2F%25D8%25A7%25D9%2584%2'),
(3, 'Rimmel London', 'Rimmel London is a British-manufactured cosmetics brand, founded in 1834, that offers a wide range of makeup and skincare products at accessible prices. Known for its \"Live The London Look\" slogan, it produces everything from foundation and mascara to lip liners and setting sprays. The company is currently a subsidiary of Coty, Inc.. ', 'https://www.google.com/imgres?q=Rimmel%20London%20description&imgurl=https%3A%2F%2Fyt3.googleusercontent.com%2FLw6_czVPWPuJRd2707ssZ51iaehLuR1WkGs8pOuFu7yyvhNTzgNWV3rgrDQ7V-UApxdQHGLU%3Ds900-c-k-c0x00ffffff-no-rj&imgrefurl=https%3A%2F%2Fwww.youtube.com%2F'),
(4, 'Avene', 'Avène is a brand of dermatological skincare products that focuses on sensitive skin. It is known for its use of Avène Thermal Spring Water, which has soothing and anti-irritating properties to calm redness, inflammation, and sensitivity. The products are used for a variety of needs, from daily care like moisturizing and post-shaving to addressing skin conditions such as eczema and post-procedure care. ', 'https://www.google.com/imgres?q=Avene%20logo&imgurl=https%3A%2F%2Flogowik.com%2Fcontent%2Fuploads%2Fimages%2Favene6415.jpg&imgrefurl=https%3A%2F%2Flogowik.com%2Favene-vector-logo-5043.html&docid=2C5VeXlpfI-JsM&tbnid=YdWX5CfGsVhhrM&vet=12ahUKEwjgrtGs6ZSRAx'),
(5, 'la roche posay', 'La Roche-Posay is a French dermatologist-recommended skincare brand founded in 1975, known for products formulated with its unique thermal spring water. It develops scientifically-backed, simple, and effective skincare with a focus on sensitive skin and various skin concerns, including acne, aging, and sun protection. The brand is recognized by over 100,000 dermatologists worldwide and is committed to rigorous testing and a strict formulation charter.', 'https://www.google.com/imgres?q=la%20roche%20posay%20logo&imgurl=https%3A%2F%2Fcdn.freebiesupply.com%2Flogos%2Flarge%2F2x%2Fla-roche-posay-logo-png-transparent.png&imgrefurl=https%3A%2F%2Ffreebiesupply.com%2Flogos%2Fla-roche-posay-logo%2F&docid=lEcmZzaBHM');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category` int(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category`, `name`, `description`) VALUES
(1, 'Makeup', 'everything related to beauty ad makeup and enhancements'),
(2, 'skin care', 'Skincare is the practice of caring for your skin\'s health and appearance through routines that involve cleansing, moisturizing, and protecting it from the sun. It aims to maintain skin integrity, prevent infections and irritation, and address issues like acne, dryness, and wrinkles. A consistent routine can improve skin hydration, brightness, and overall look. ');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_Item_ID` int(50) NOT NULL,
  `order_ID` int(50) NOT NULL,
  `product_ID` int(50) NOT NULL,
  `quantity` int(50) NOT NULL,
  `price_each` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_Item_ID`, `order_ID`, `product_ID`, `quantity`, `price_each`) VALUES
(1, 1, 3, 10, 80),
(2, 2, 2, 24, 185);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_ID` int(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,0) NOT NULL,
  `stock_quantity` int(50) NOT NULL,
  `category_ID` int(50) NOT NULL,
  `brand_ID` int(50) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` datetime(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_ID`, `name`, `description`, `price`, `stock_quantity`, `category_ID`, `brand_ID`, `image_url`, `created_at`) VALUES
(1, 'New york lifter gloss', 'Maybelline New York\'s Lifter Gloss is a hydrating lip gloss formulated with hyaluronic acid to provide a high-shine, fuller-looking pout. It visibly smooths the lip surface, enhances lip contour, and provides lasting hydration. The gloss is applied with an XL Wand for easy, one-swipe application and comes in a variety of modern shades. ', 6, 100, 1, 1, 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fskinsociety.me%2Fproducts%2Flifter-gloss-lip-gloss-makeup-with-hyaluronic-acid%3Fsrsltid%3DAfmBOorgcmOc30OiRd0mpO_5IvcB_0pfwNzF8a03vOEbg6KW0Sihr-5r&psig=AOvVaw3ZwxdpPEABgCKHT_3MtcGb&ust=1764417367633000&so', '2025-11-28 13:51:32.00000'),
(2, 'maybelline superstay lip stick', 'Maybelline Super Stay lipstick, specifically the Matte Ink line, is a long-lasting liquid lipstick that provides a highly-pigmented, saturated matte finish for up to 16 hours. Its unique arrow applicator allows for precise application, and the formula is designed to be smudge-proof, transfer-proof, and non-drying. It is available in a wide range of shades, from classic nudes to bold bright colors. ', 8, 150, 1, 1, '\"C:\\Users\\User\\Desktop\\Online Marketplace\\maybelline superstay lip stick.jpg\"', '2025-11-28 13:51:32.00000'),
(3, 'multitasker concealer', 'A multitasker concealer is a liquid concealer designed to cover blemishes, brighten dark circles, and even out skin tone. It is known for providing full, high-pigment coverage that is blendable and long-lasting, often with properties like being crease-proof, transfer-proof, and waterproof. A key feature is a supersized, soft-touch wand for precise application, and some formulas claim to provide up to 24 hours of hydration. ', 8, 160, 1, 3, 'https://www.google.com/url?sa=i&url=https%3A%2F%2Ffeel22.com%2Fproducts%2Frimmel-the-multi-tasker-concealer&psig=AOvVaw2EHn3et9PrjeMmSKYszqLN&ust=1764417834200000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCLjgw-XmlJEDFQAAAAAdAAAAABAK', '2025-11-28 14:01:38.00000'),
(4, 'cleanance acne cleanser gel', 'The Cleanance Acne Cleanser Gel is a soap-free, gentle cleanser for oily, acne-prone, and sensitive skin that purifies and removes impurities and excess sebum without drying the skin. Its key ingredients include a gentle cleansing base, ComedoclastinTM to help reduce spots and oil, and soothing Avène Thermal Spring Water. The gel helps to mattify the skin, leaving it feeling fresh, clear, and less shiny. ', 16, 29, 2, 4, 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fsohaticare.com%2Fcollections%2Fcleansing-creams-and-gels%2Fproducts%2Favene-cleanance-cleanser-gel-for-oily-skin&psig=AOvVaw0LsnXd8e83slV2OcvDH-OL&ust=1764418928719000&source=images&cd=vfe&opi=89978449&ved', '2025-11-26 14:19:21.00000'),
(5, 'effaclar acne foaming cleansing gel for oily and a', 'La Roche-Posay Effaclar Acne Foaming Cleansing Gel is a cleanser for oily, acne-prone, and sensitive skin that gently purifies without over-drying. It removes impurities and excess sebum with high-efficacy cleansing agents and zinc to control shine and reduce blackheads, while La Roche-Posay thermal spring water helps soothe the skin. The formula is non-comedogenic, alcohol-free, and maintains a physiological pH, leaving skin clean and refreshed. ', 15, 280, 2, 5, 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fskintoc.com%2Fproducts%2Fla-roche-posay-effaclar-acne-foaming-cleansing-gel-for-oily-and-acne-prone-skin-200ml%3Fsrsltid%3DAfmBOopg9VzXyn3Q3d2zcoqyWhUcFgr9vc9djpayL0mmbbiutvy_WFbe&psig=AOvVaw0-_xxAXxBvDuhV', '2025-11-23 14:19:21.00000');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_ID` int(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password_hash` varchar(50) NOT NULL,
  `full_name` varchar(50) NOT NULL,
  `phone` varchar(10) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `created_at` datetime(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_ID`, `username`, `email`, `password_hash`, `full_name`, `phone`, `address`, `created_at`) VALUES
(1, 'SamiraKaissy', 'SamiraKaissy@gmail.com', '$2y$10$Hh23f4df', 'Samira Saiid Kaissy', '+1555 234 ', 'Beirut,Lebanon', '2025-11-28 14:05:19.00000'),
(2, 'BilalRabah9', 'BilalRabah9@gmail.com', '$2y$10$1jNdjDyKT5d6YgA0f6EqyOpoJGYoT4fTsvH.tOQj5n3', 'Bilal Ahmad Rabah', '+34 600 78', 'Sydney,Australia', '2025-11-27 14:05:19.00000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`brand_ID`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_Item_ID`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `brand_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_Item_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
