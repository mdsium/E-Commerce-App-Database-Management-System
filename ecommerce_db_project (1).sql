-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 14, 2024 at 05:24 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce db project`
--

-- --------------------------------------------------------

--
-- Table structure for table `bands`
--

CREATE TABLE `bands` (
  `ID` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bands`
--

INSERT INTO `bands` (`ID`, `name`) VALUES
(1, 'Band A'),
(2, 'Band B');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `ID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `ProductVariantID` int(11) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`ID`, `UserID`, `ProductID`, `ProductVariantID`, `Quantity`) VALUES
(1, 1, 1, 1, 2),
(2, 2, 2, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `ID` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`ID`, `name`, `Status`) VALUES
(1, 'Electronics', 'Active'),
(2, 'Clothing', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `manufacturers`
--

CREATE TABLE `manufacturers` (
  `ID` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `Address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manufacturers`
--

INSERT INTO `manufacturers` (`ID`, `name`, `Address`) VALUES
(1, 'Manufacturer A', '123 Street'),
(2, 'Manufacturer B', '456 Avenue');

-- --------------------------------------------------------

--
-- Table structure for table `orderproducts`
--

CREATE TABLE `orderproducts` (
  `ID` int(11) NOT NULL,
  `OrderID` int(11) DEFAULT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `ProductVariantID` int(11) DEFAULT NULL,
  `ProductName` varchar(255) DEFAULT NULL,
  `Color` varchar(50) DEFAULT NULL,
  `Size` varchar(50) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderproducts`
--

INSERT INTO `orderproducts` (`ID`, `OrderID`, `ProductID`, `ProductVariantID`, `ProductName`, `Color`, `Size`, `Price`, `Quantity`, `TotalAmount`) VALUES
(1, 1, 1, 1, 'Product A', 'Red', 'M', 100.00, 2, 200.00),
(2, 2, 2, 2, 'Product B', 'Blue', 'L', 200.00, 1, 200.00);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `ID` int(11) NOT NULL,
  `OrderNumber` varchar(50) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT NULL,
  `DiscountAmount` decimal(10,2) DEFAULT NULL,
  `GrossAmount` decimal(10,2) DEFAULT NULL,
  `NetAmount` decimal(10,2) DEFAULT NULL,
  `PaymentType` varchar(50) DEFAULT NULL,
  `PaymentStatus` varchar(50) DEFAULT NULL,
  `PaymentTermID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`ID`, `OrderNumber`, `UserID`, `TotalAmount`, `DiscountAmount`, `GrossAmount`, `NetAmount`, `PaymentType`, `PaymentStatus`, `PaymentTermID`) VALUES
(1, 'ORD001', 1, 200.00, 20.00, 180.00, 180.00, 'Credit Card', 'Paid', 1),
(2, 'ORD002', 2, 200.00, 0.00, 200.00, 200.00, 'PayPal', 'Pending', 2);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `ID` int(11) NOT NULL,
  `Product_name` varchar(255) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `ManufacturerID` int(11) DEFAULT NULL,
  `BrandID` int(11) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Stock_quantity` int(11) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`ID`, `Product_name`, `category_id`, `ManufacturerID`, `BrandID`, `Description`, `Price`, `Stock_quantity`, `Status`) VALUES
(1, 'Product A', 1, 1, 1, 'Description A', 100.00, 50, 'Available'),
(2, 'Product B', 2, 2, 2, 'Description B', 200.00, 30, 'Available'),
(3, 'Product C', 1, 1, 1, 'Description C', 150.00, 20, 'Available'),
(4, 'Product D', 2, 2, 2, 'Description D', 250.00, 10, 'Not Available'),
(5, 'Product E', 1, 1, 1, 'Description E', 120.00, 15, 'Available'),
(6, 'Product F', 2, 2, 2, 'Description F', 180.00, 25, 'Not Available'),
(7, 'Product G', 1, 1, 1, 'Description G', 200.00, 30, 'Available'),
(8, 'Product H', 2, 2, 2, 'Description H', 220.00, 12, 'Available'),
(9, 'Product I', 1, 1, 1, 'Description I', 130.00, 18, 'Not Available'),
(10, 'Product J', 2, 2, 2, 'Description J', 170.00, 22, 'Available'),
(11, 'Product K', 1, 1, 1, 'Description K', 140.00, 28, 'Not Available');

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `ID` int(11) NOT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `ColorOptional` varchar(50) DEFAULT NULL,
  `Size` varchar(50) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `StockQuantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`ID`, `ProductID`, `ColorOptional`, `Size`, `Price`, `StockQuantity`) VALUES
(1, 1, 'Red', 'M', 100.00, 10),
(2, 2, 'Blue', 'L', 200.00, 20);

-- --------------------------------------------------------

--
-- Table structure for table `purchasedetails`
--

CREATE TABLE `purchasedetails` (
  `ID` int(11) NOT NULL,
  `PurchaseID` int(11) DEFAULT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `Qty` int(11) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Discount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchasedetails`
--

INSERT INTO `purchasedetails` (`ID`, `PurchaseID`, `ProductID`, `Qty`, `Price`, `Discount`) VALUES
(3, 3, 1, 3, 90.00, 5.00),
(4, 4, 2, 2, 100.00, 8.00),
(5, 5, 3, 5, 80.00, 10.00),
(6, 6, 4, 4, 110.00, 7.00),
(7, 7, 5, 2, 95.00, 6.00);

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `ID` int(11) NOT NULL,
  `VendorID` int(11) DEFAULT NULL,
  `PurchaseDate` date DEFAULT NULL,
  `ShippingAddress` varchar(255) DEFAULT NULL,
  `Remark` text DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT NULL,
  `DiscountAmount` decimal(10,2) DEFAULT NULL,
  `PaymentStatus` varchar(50) DEFAULT NULL,
  `PaymentTermID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`ID`, `VendorID`, `PurchaseDate`, `ShippingAddress`, `Remark`, `TotalAmount`, `DiscountAmount`, `PaymentStatus`, `PaymentTermID`) VALUES
(3, 1, '2024-06-12', '123 Bangladesh Street, Dhaka', 'Purchase 1', 300.00, 20.00, 'Completed', 1),
(4, 2, '2024-06-12', '456 Bangladesh Road, Chittagong', 'Purchase 2', 250.00, 10.00, 'Pending', 2),
(5, 1, '2024-06-12', '789 Bangladesh Avenue, Sylhet', 'Purchase 3', 400.00, 30.00, 'Completed', 1),
(6, 2, '2024-06-12', '1011 Bangladesh Lane, Rajshahi', 'Purchase 4', 350.00, 25.00, 'Pending', 2),
(7, 1, '2024-06-12', '1213 Bangladesh Boulevard, Khulna', 'Purchase 5', 280.00, 15.00, 'Completed', 1);

-- --------------------------------------------------------

--
-- Table structure for table `shippingaddresses`
--

CREATE TABLE `shippingaddresses` (
  `ID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `FullAddress` text DEFAULT NULL,
  `State` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `zipCode` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shippingaddresses`
--

INSERT INTO `shippingaddresses` (`ID`, `UserID`, `FullAddress`, `State`, `City`, `zipCode`) VALUES
(1, 1, '123 kushtia, ns road', 'khulna', 'kushtia', '90001'),
(2, 2, '456 Elm Std ald', 'bd', 'dhaka', '10001');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `ID` int(11) NOT NULL,
  `User_Role_id` int(11) DEFAULT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Password` varchar(255) DEFAULT NULL,
  `Phone_number` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`ID`, `User_Role_id`, `Name`, `Email`, `Password`, `Phone_number`) VALUES
(1, 1, 'sium', 'usera@example.com', 'password1', '1234567890'),
(2, 2, 'User B', 'userb@example.com', 'password2', '0987654321'),
(3, 2, 'User B', 'userbd@example.com', 'passwordd2', '098237654321');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `ID` int(11) NOT NULL,
  `Role_name` varchar(50) DEFAULT NULL,
  `Created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `Updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`ID`, `Role_name`, `Created_at`, `Updated_at`) VALUES
(1, 'Admin', '2024-06-11 17:57:39', '2024-06-11 17:57:39'),
(2, 'Customer', '2024-06-11 17:57:39', '2024-06-11 17:57:39');

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `ID` int(11) NOT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `ContactNo` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`ID`, `Name`, `ContactNo`, `Address`) VALUES
(1, 'Vendor A', '1234567890', '123 Vendor St'),
(2, 'Vendor B', '0987654321', '456 Vendor Ave');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bands`
--
ALTER TABLE `bands`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `ProductID` (`ProductID`),
  ADD KEY `ProductVariantID` (`ProductVariantID`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `orderproducts`
--
ALTER TABLE `orderproducts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `OrderID` (`OrderID`),
  ADD KEY `ProductID` (`ProductID`),
  ADD KEY `ProductVariantID` (`ProductVariantID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `ManufacturerID` (`ManufacturerID`),
  ADD KEY `BrandID` (`BrandID`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `purchasedetails`
--
ALTER TABLE `purchasedetails`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `PurchaseID` (`PurchaseID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `VendorID` (`VendorID`);

--
-- Indexes for table `shippingaddresses`
--
ALTER TABLE `shippingaddresses`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `User_Role_id` (`User_Role_id`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`),
  ADD CONSTRAINT `carts_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `products` (`ID`),
  ADD CONSTRAINT `carts_ibfk_3` FOREIGN KEY (`ProductVariantID`) REFERENCES `product_variants` (`ID`);

--
-- Constraints for table `orderproducts`
--
ALTER TABLE `orderproducts`
  ADD CONSTRAINT `orderproducts_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`ID`),
  ADD CONSTRAINT `orderproducts_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `products` (`ID`),
  ADD CONSTRAINT `orderproducts_ibfk_3` FOREIGN KEY (`ProductVariantID`) REFERENCES `product_variants` (`ID`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`ID`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`ManufacturerID`) REFERENCES `manufacturers` (`ID`),
  ADD CONSTRAINT `products_ibfk_3` FOREIGN KEY (`BrandID`) REFERENCES `bands` (`ID`);

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_ibfk_1` FOREIGN KEY (`ProductID`) REFERENCES `products` (`ID`);

--
-- Constraints for table `purchasedetails`
--
ALTER TABLE `purchasedetails`
  ADD CONSTRAINT `purchasedetails_ibfk_1` FOREIGN KEY (`PurchaseID`) REFERENCES `purchases` (`ID`),
  ADD CONSTRAINT `purchasedetails_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `products` (`ID`);

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_ibfk_1` FOREIGN KEY (`VendorID`) REFERENCES `vendors` (`ID`);

--
-- Constraints for table `shippingaddresses`
--
ALTER TABLE `shippingaddresses`
  ADD CONSTRAINT `shippingaddresses_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`User_Role_id`) REFERENCES `user_roles` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
