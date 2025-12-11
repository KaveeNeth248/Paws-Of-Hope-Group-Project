-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 10, 2025 at 07:02 PM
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
-- Database: `paws_of_hope`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `CartId` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `Status` enum('Pending','Bought','Removed') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`CartId`, `ProductId`, `UserID`, `Status`) VALUES
(1, 5, 1, 'Pending'),
(2, 1, 1, 'Pending'),
(3, 2, 3, 'Bought'),
(4, 3, 4, 'Pending'),
(5, 4, 6, 'Bought'),
(6, 5, 7, 'Removed'),
(7, 6, 8, 'Pending'),
(8, 7, 10, 'Bought'),
(9, 8, 11, 'Pending'),
(10, 9, 12, 'Removed'),
(11, 10, 14, 'Bought'),
(12, 11, 15, 'Pending'),
(13, 12, 16, 'Bought'),
(14, 13, 18, 'Pending'),
(15, 14, 19, 'Bought'),
(16, 15, 20, 'Removed'),
(17, 16, 13, 'Pending'),
(18, 17, 12, 'Bought'),
(19, 18, 11, 'Pending'),
(20, 19, 10, 'Removed'),
(21, 20, 11, 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `EventId` int(11) NOT NULL,
  `EventTitle` varchar(100) NOT NULL,
  `EventSubT` varchar(100) NOT NULL,
  `EventDate` date NOT NULL,
  `EventLocation` varchar(200) NOT NULL,
  `EventTime` time NOT NULL,
  `Description` text NOT NULL,
  `HighLights` text NOT NULL,
  `EventPicName` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`EventId`, `EventTitle`, `EventSubT`, `EventDate`, `EventLocation`, `EventTime`, `Description`, `HighLights`, `EventPicName`) VALUES
(1, 'Paws and Hearts United Campaign', 'Join the Movement to find every Dog a Family', '2025-03-15', 'Colombo Animal Shelter, Colombo 06', '10:00:00', 'Join us for Paws and Hearts United, an adoption event dedicated to giving shelter dogs a second chance at finding their forever families. Together, we can make a difference by providing love, care and a new beginning for these deserving pups.', '& Free adoption, all dogs vaccinated, pet care information available', 'campaign 1.jpg'),
(2, 'Meow and Forever Campaign', 'Find your perfect companion', '2025-02-20', 'Kandy Pet Rescue, Kandy', '11:00:00', 'Join us for Meow and Forever, an adoption event where every cat gets a second chance at a loving home. Help us make sure no cat is left without the love and care they deserve.', 'Adoption discounts, kittens & adult cats, adopt today!', 'campaign 2.jpg'),
(3, 'Paws For Love Campaign', 'Meet pets of all kinds', '2025-03-05', 'Galle Animal Care Center, Galle', '09:00:00', 'Join us for Paws for Love, a heartwarming adoption event where you can meet lovable pets in search of their forever home. Come find your new best friend and give a furry companion the love they deserve.', 'Raffles, giveaways, meet adoptable pets', 'campaign 3.jpg'),
(4, 'Senior Pets, Timeless Love Campaign', 'Give an older pet a second chance', '2025-03-12', 'Jaffna Best Friends Animal Society, Jaffna', '13:00:00', 'Join us for Senior Pets, Timeless Love, an adoption event dedicated to giving older pets a second chance at a happy, loving home. These wise and affectionate companions are ready to share their love and make your home their forever place.', 'Free pet supplies, senior pet care tips', 'campaign 4.jpg'),
(5, 'Puppy Kisses & New Beginnings Campaign', 'Adopt a playful puppy\'', '2025-03-20', 'Negombo Sunnydale Pet Shelter, Negombo', '10:30:00', 'Join us for Puppy Kisses & New Beginnings, a heartwarming adoption event where you can meet adorable puppies in search of their forever homes. These lovable pups are ready to bring joy, laughter, and endless cuddles into your life. Come find your new best friend and start a lifetime of love and unforgettable memories!', 'Meet adorable puppies, puppy care packages', 'campaign 5.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `pets`
--

CREATE TABLE `pets` (
  `PetId` int(11) NOT NULL,
  `PetName` varchar(100) NOT NULL,
  `Description` text NOT NULL,
  `Age` int(5) NOT NULL,
  `Medical` varchar(255) NOT NULL,
  `Fee` decimal(10,2) DEFAULT 5000.00,
  `PetPicName` varchar(255) DEFAULT NULL,
  `PetStatus` enum('adopted','available') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pets`
--

INSERT INTO `pets` (`PetId`, `PetName`, `Description`, `Age`, `Medical`, `Fee`, `PetPicName`, `PetStatus`) VALUES
(1, 'Zeke', 'He is a gorgeous and a playful kitten. Zeke came to us with a bad bite wound, most likely from a street dog. After a few weeks of treatment, his wounds healed and he grew healthy and strong. He is now turning into a confident loving young fluff ball. He is able to be left home alone during the day and can live independently or with other cats or dogs. He is litter trained and lives inside.\n\nHe is fully vaccinated, microchipped and will be sterilized soon.', 2, 'Vaccinated', 5000.00, 'car_zeke.jpg', 'available'),
(2, 'Snowy', 'Snowy is a sweet and gentle soul. At first he needs to be treated with patience as can be apprehensive with new people. But once he trusts you and realises you are his provider of food, he becomes a purr machine whenever you are near!! His soft meows melts our hearts everytime we enter his room. He is so super soft, physically and emotionally!! A real cuddlebunny. He is fully vaccinated, microchipped and will be sterilized soon.', 4, 'Vaccinated', 5000.00, 'cat_snowy.jpg', 'available'),
(3, 'Browny', 'This is our beautiful boy, Browny. He is a male dog of around 10 months old. He came in after a local was caught throwing him into a rubbish bin... He lives in a home environment and is very socialized. He loves being around humans, he is very clever and can open doors already. We are in process of getting him to become an outside dog he has been going out on a leash and harness since a baby. He is fully vaccinated, microchipped and will be sterilized soon.', 3, 'Vaccinated, neutered', 5000.00, 'dog_browny.jpg', 'available'),
(4, 'Tara', 'Tara is the sweetest girl. Shee knows her name and is very playful with her adopted siblings even though she is much bigger than them. she has been with many different cat families and she is just waiting to find her forever one. Shee is neutered and fully vaccinated. She will be microchipped and ready for her forever new family very soon!', 3, 'Vaccinated', 5000.00, 'cat_tara.jpg', 'available'),
(5, 'Mickey', 'Mickey is a handsome and affectionate pup, around 3 years old. He was rescued in poor condition but, with love and care, has grown into a strong and playful boy. Mickey is full of energy and loves spending time with people, whether it’s cuddling on the couch or playing outside. He is well-behaved at home, can be left alone during the day, and gets along well with other dogs and even cats. He is house-trained and comfortable living indoors. Mickey is fully vaccinated, microchipped, and will be neutered soon', 3, 'Vaccinated', 5000.00, 'dog_mickey.jpg', 'available'),
(6, 'Pepper', 'Pepper is a beautiful and sweet-natured kitten around 4 years old. She was rescued in a weak state, but with love and care, she has blossomed into a playful and affectionate young cat. Pepper loves to explore her surroundings, curl up for naps, and purr away when she gets cuddles. She is independent yet enjoys the company of humans and other pets. She is litter-trained, well-behaved indoors, and can be left alone during the day. Pepper is fully vaccinated, microchipped, and will be sterilized soon. She’s now looking for a loving forever home where she can bring joy and companionship.', 4, 'Vaccinated, Neutered', 5000.00, 'cat_pepper.jpg', 'available'),
(8, 'Rosy', 'Rosy is a stunning 2-year-old cat with a gentle and loving personality. She enjoys peaceful naps, soft cuddles, and watching the world go by from a cozy spot. Rosy is independent yet affectionate, making her the perfect companion for a calm and loving home. She is litter trained, fully vaccinated, microchipped, and ready to find her forever family.', 2, 'Vaccinated', 5000.00, 'cat_rosy.jpg', 'adopted'),
(9, 'Sweety', 'Sweety is a beautiful and gentle cat who loves attention and affection. She enjoys lounging in cozy spots and curling up beside her humans. Though she is an independent cat, she loves a good petting session and will always be near when you need some company. She is fully litter trained, microchipped, and vaccinated. Sweety can live well with other cats and pets in a calm home environment. She is looking for a loving family who will appreciate her sweet nature.\nSweety is a beautiful and gentle cat who loves attention and affection. She enjoys lounging in cozy spots and curling up beside her humans. Though she is an independent cat, she loves a good petting session and will always be near when you need some company. She is fully litter trained, microchipped, and vaccinated. Sweety can live well with other cats and pets in a calm home environment. She is looking for a loving family who will appreciate her sweet nature.\nSweety is a beautiful and gentle cat who loves attention and affection. She enjoys lounging in cozy spots and curling up beside her humans. Though she is an independent cat, she loves a good petting session and will always be near when you need some company. She is fully litter trained, microchipped, and vaccinated. Sweety can live well with other cats and pets in a calm home environment. She is looking for a loving family who will appreciate her sweet nature.\n', 4, 'Vaccinated', 5000.00, 'cat_sweety.jpg', 'available'),
(10, 'Taffy', 'Taffy is an energetic and playful cat with a friendly personality. He loves to chase after toys, explore, and interact with people. His curiosity is boundless, and he brings an uplifting energy wherever he goes. He’s a very social cat who enjoys being around others and can happily live with other pets. Taffy is fully litter trained and vaccinated, and he is microchipped for safety. He’s looking for a home where he can keep his playful spirit alive.\n', 2, 'Vaccinated', 5000.00, 'cat_taffy.jpg', 'available'),
(11, 'Goose', 'Goose is a calm and affectionate cat who enjoys spending time with her humans, curling up on the couch, or simply watching the world go by. She has a gentle disposition and is a perfect companion for those looking for a serene presence at home. Goose is microchipped, vaccinated, and fully litter trained. She is comfortable being around other pets and will thrive in a peaceful household.', 3, 'Vaccinated', 5000.00, 'cat_goose.jpg', 'available'),
(12, 'Groovy', 'Groovy is a lively and happy-go-lucky dog who loves adventure and spending time with people. He enjoys long walks, playing fetch, and cuddling after a long day. Groovy is well-behaved, house-trained, and up-to-date on all vaccinations. He can live with other dogs or as the only pet in the household. Groovy is looking for a family that can keep up with his fun-loving nature and give him plenty of attention and exercise.', 3, 'Vaccinated', 5000.00, 'cat_groovey.jpg', 'available'),
(13, 'Finn', 'Finn is a sweet and gentle dog with a heart of gold. She loves to be around her people and is always up for cuddles and affection. Finn is house-trained, fully vaccinated, and microchipped. She can live with other dogs or as a solo pet, as long as she gets plenty of love and attention. Finn is a great companion for someone looking for a loyal and loving dog.', 4, 'Vaccinated', 5000.00, 'cat_finn.jpg', 'available'),
(14, 'Max', 'Max is a calm and affectionate cat who loves attention but also knows when to keep to himself. He enjoys lounging around and taking naps in quiet spots but is also ready for some playtime and cuddles when the mood strikes. Max is fully vaccinated, microchipped, and litter trained. He gets along with other pets, making him a great addition to any household.', 3, 'Vaccinated, neutered', 5000.00, 'dog_max.jpg', 'available'),
(15, 'Bella', 'Bella is a sweet and energetic young retriever. She has a playful personality and loves to run and fetch, making her perfect for an active family. Bella is incredibly affectionate and loves being around people. She is house-trained, vaccinated, and microchipped. Bella gets along well with other dogs and is looking for a home where she can run, play, and receive plenty of love.', 2, 'Vaccinated, spayed', 5000.00, 'dog_bella.jpg', 'available'),
(16, 'Charlie', 'Charlie is a confident and loving dog who enjoys both playtime and downtime. He loves going on walks and spending time with his humans. Charlie is a social dog and gets along well with other dogs. He is fully house-trained, vaccinated, and microchipped. If you\'re looking for a companion who loves to be around people and enjoys outdoor adventures, Charlie is the perfect fit.', 4, 'Vaccinated, healthy', 5000.00, 'dog_charlie.jpg', 'available'),
(17, 'Daisy', 'Daisy is a sweet, calm, and affectionate dog who loves to snuggle and stay close to her people. She is house-trained, fully vaccinated, and microchipped. Daisy is great with other dogs and is looking for a peaceful home where she can relax and be pampered. She enjoys quiet walks and being around her humans. Daisy would thrive in a loving environment with someone who can give her the attention she deserves.', 5, 'Vaccinated, spayed', 5000.00, 'dog_daisy.jpg', 'available'),
(18, 'Rocky', 'Rocky is a laid-back and affectionate bulldog with a calm demeanor. He loves to relax and curl up on a comfy bed, but he is also up for short walks and enjoying time with his humans. Rocky is house-trained, fully vaccinated, and microchipped. He can live with other pets but prefers a home where he can feel safe and relaxed. He’s looking for a low-stress environment where he can enjoy his golden years.', 6, 'Vaccinated, neutered', 5000.00, 'dog_rocky.jpg', 'available'),
(19, 'Milo', 'Milo is a friendly and playful dog who loves attention and being around people. He is full of energy and loves playing in the yard or going on walks. Milo is house-trained, fully vaccinated, and microchipped. He is great with other dogs and would thrive in an active household where he can get plenty of exercise and love.', 3, 'Vaccinated, spayed', 5000.00, 'dog_milo.jpg', 'available'),
(20, 'Luna', 'Luna is a sweet and gentle dog with a calm temperament. She loves cuddling with her humans and enjoys quiet walks in nature. Luna is house-trained, vaccinated, and microchipped. She gets along well with other dogs and would be a great addition to a peaceful home where she can enjoy her daily routines and be loved.', 4, 'Vaccinated, healthy', 5000.00, 'dog_luna.jpg', 'available'),
(21, 'Rex', 'Rex is a playful and spirited dog who enjoys being active and engaged. He loves playing fetch and going on walks, and he gets along well with other dogs. Rex is house-trained, vaccinated, and microchipped. He is looking for a family that can provide him with plenty of exercise and stimulation, as well as affection and attention.', 2, 'Vaccinated, neutered', 5000.00, 'dog_rex.jpg', 'available'),
(22, 'Sammy', 'Sammy is a sweet and loving dog who enjoys spending time with her humans. She is easygoing and loves being around people, especially when it involves snuggling on the couch. Sammy is house-trained, vaccinated, and microchipped. She is good with other dogs and would fit well into most homes.', 4, 'Vaccinated, spayed', 5000.00, 'dog_sammy.jpg', 'available'),
(23, 'Chester', 'Chester is a friendly and affectionate dog who loves to play and go on adventures. He enjoys spending time with people and other pets, making him a great companion. Chester is house-trained, vaccinated, and microchipped. He’s looking for an active family that can give him the attention he craves.', 3, 'Vaccinated, neutered', 5000.00, 'dog_chester.jpg', 'available'),
(24, 'Whiskers', 'Whiskers is a gentle and curious cat who enjoys being around people. She’s playful but also content with quiet time lounging around. Whiskers is fully vaccinated, microchipped, and litter trained. She gets along well with other pets and is looking for a loving family to call her own.', 2, 'Vaccinated, spayed', 5000.00, 'cat_whiskers.jpg', 'available'),
(25, 'Lily', 'Lily is a calm and independent cat with a touch of sweetness. She loves her space but will gladly accept attention on her own terms. Lily is microchipped, fully vaccinated, and litter trained. She is great with other cats and is looking for a home where she can have a quiet and cozy life.', 3, 'Vaccinated, neutered', 5000.00, 'cat_lily.jpg', 'available'),
(26, 'Tommy', 'Tommy is a playful and affectionate young cat who loves attention. She’s always ready to play with toys or curl up for a nap next to her humans. Tommy is microchipped, vaccinated, and fully litter trained. She’s looking for a home with lots of love and companionship.', 2, 'Vaccinated, spayed', 5000.00, 'cat_tommy.jpg', 'available'),
(27, 'Misty', 'Misty is a sweet and calm cat who enjoys gentle petting and being close to her humans. She’s content to spend her days lounging around and observing her surroundings. Misty is microchipped, vaccinated, and litter trained. She’s looking for a peaceful home where she can relax and be loved.', 4, 'Vaccinated, healthy', 5000.00, 'cat_misty.jpg', 'available'),
(28, 'Shadow', 'Shadow is a confident and affectionate cat who loves to be the center of attention. He’s always eager for cuddles and enjoys playing with toys. Shadow is vaccinated, microchipped, and fully litter trained. He can live with other pets and is looking for a loving home.', 3, 'Vaccinated, neutered', 5000.00, 'cat_shadow.jpg', 'available'),
(29, 'Smokey', 'Smoky is a laid-back cat who enjoys lounging and spending time with his family. He’s affectionate but also independent and enjoys having a quiet spot to relax. Smoky is microchipped, vaccinated, and litter trained. He can live with other pets and would love a calm, loving home.', 5, 'Vaccinated, healthy', 5000.00, 'cat_smokey.jpg', 'available'),
(30, 'Bella', 'Bella is a playful and affectionate cat who loves interacting with her people. She enjoys chasing toys and exploring new spaces. Bella is microchipped, fully vaccinated, and litter trained. She is great with other pets and would thrive in a loving home where she can explore and have fun.', 2, 'Vaccinated, spayed', 5000.00, 'cat_bella.jpg', 'available'),
(31, 'Socks', 'Socks is a sweet and affectionate cat with a calm personality. He loves to curl up on laps and enjoys spending time with people. Socks is microchipped, fully vaccinated, and litter trained. He is good with other cats and is looking for a peaceful home.', 3, 'Vaccinated, neutered', 5000.00, 'cat_socks.jpg', 'available'),
(32, 'Cleo', 'Chloe is a gentle and loving cat who enjoys the company of her humans. She’s always ready for some affection and will gladly sit on your lap or snuggle beside you. Chloe is microchipped, vaccinated, and litter trained. She’s looking for a peaceful home where she can receive', 4, 'Vaccinated, healthy', 5000.00, 'cat_cleo.jpg', 'available'),
(33, 'Maddie', 'Maddy is a young and energetic dog who loves to run and play. She’s full of life and enjoys being around her people, always ready to join in on the fun. Maddy is house-trained, vaccinated, and microchipped. She can live with other dogs and would thrive in an active home where she can get plenty of exercise and attention.', 2, 'Healthy', 5000.00, 'dog_maddie.jpg', 'available'),
(34, 'Buster', 'Buster is a calm and loving dog with a relaxed attitude. He enjoys lounging around the house, but he’s also up for a walk or some playtime when the mood strikes. Buster is house-trained, vaccinated, and microchipped. He’s a great companion for someone looking for a laid-back dog who enjoys being with his humans. Buster can live well with other pets or as the only pet in the household.', 5, 'Healthy', 5000.00, 'dog_buster.jpg', 'available'),
(35, 'Roxy', 'Roxy is a sweet and affectionate dog with a friendly personality. She loves being around people and gets along well with other dogs. Roxy is playful and enjoys outdoor activities like walks and playing in the yard. She’s house-trained, vaccinated, and microchipped. Roxy would be a wonderful addition to an active home that enjoys outdoor adventures.', 3, 'Healthy', 5000.00, 'dog_roxy.jpg', 'available'),
(36, 'Leo', 'Leo is a confident and independent cat who loves his space but also enjoys some good affection from his humans. He’s playful and curious, always exploring new spots in the house. Leo is fully vaccinated, microchipped, and litter trained. He can live with other cats but prefers a calm environment where he can do things at his own pace.', 4, 'Healthy', 5000.00, 'cat_leo.jpg', 'available'),
(37, 'Dexter', 'Dexter is a fun-loving and energetic dog who enjoys being active. He loves going on walks, playing in the yard, and being the center of attention. Dexter is house-trained, vaccinated, and microchipped. He is great with other dogs and would be a perfect fit for an active family who can give him plenty of exercise and love.', 3, 'Healthy', 5000.00, 'dog_dexter.jpg', 'available'),
(38, 'Penny', 'Penny is a calm and affectionate cat who loves spending time with her people. She enjoys cuddling up for a nap or sitting in the sun, watching the world go by. Penny is microchipped, fully vaccinated, and litter trained. She gets along with other cats and is looking for a peaceful home where she can be loved and cared for.', 4, 'Healthy', 5000.00, 'dog_penny.jpg', 'available'),
(39, 'Hazel', 'Hazel is a playful and energetic young dog who is always up for a good time. He’s full of life and loves to explore the outdoors, go for walks, and play with his toys. Hazel is house-trained, vaccinated, and microchipped. He can live with other dogs and would thrive in an active household that can keep up with his playful energy.', 1, 'Healthy', 5000.00, 'dog_hazel.jpg', 'available'),
(40, 'Ruby', 'Ruby is a gentle and affectionate dog who enjoys quiet time with her family. She’s calm and loves to relax, but she’s also up for a walk or some gentle playtime. Ruby is house-trained, vaccinated, and microchipped. She is great with other dogs and would fit well in a peaceful home where she can enjoy her golden years.', 6, 'Healthy', 5000.00, 'dog_ruby.jpg', 'adopted'),
(41, 'Pip', 'Pip is a fun and energetic dog who loves to be on the move. He enjoys playing in the yard, going for walks, and spending time with his family. Pip is house-trained, vaccinated, and microchipped. He is good with other dogs and would make a great companion for an active family that can give him plenty of exercise and attention.', 3, 'Healthy', 5000.00, 'dog_pip.jpg', 'available'),
(42, 'Lola', 'Lola is a loving and sweet dog who enjoys spending time with her humans. She’s friendly and gets along well with other dogs. Lola loves going for walks and playing in the yard, but she’s also content to curl up on the couch for some cuddle time. She is house-trained, vaccinated, and microchipped. Lola would be a perfect fit for a family looking for a loving and playful companion.', 4, 'Healthy', 5000.00, 'dog_lola.jpg', 'available'),
(43, 'Hank', 'Hank is an energetic and friendly dog who loves to play and go on walks. He’s social and enjoys being around people and other dogs. Hank is house-trained, vaccinated, and microchipped. He’s looking for a family who can give him plenty of exercise and love, and he would thrive in an active household where he can be part of the action.', 3, 'Healthy', 5000.00, 'dog_hank.jpg', 'available');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `ProductId` int(11) NOT NULL,
  `ProductName` varchar(100) NOT NULL,
  `Description` text NOT NULL,
  `Available` varchar(255) NOT NULL,
  `Sizes` varchar(255) NOT NULL,
  `Price` decimal(10,2) DEFAULT 0.00,
  `ProPicName` varchar(255) DEFAULT NULL,
  `ProType` enum('Essentials','Toys','Accessories','Health') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`ProductId`, `ProductName`, `Description`, `Available`, `Sizes`, `Price`, `ProPicName`, `ProType`) VALUES
(1, 'Pet Towel', 'A highly absorbent towel for drying your pet after a bath or swim', 'Yes', 'One Size', 2800.00, 'pet_towel.jpg', 'Essentials'),
(2, 'Pet Feeder', 'An automatic feeder that ensures your pet gets the right amount of food at scheduled times', 'Yes', 'One Size', 16200.00, 'authors (1).jpg', 'Essentials'),
(3, 'Cat Food', 'Nutritious cat food made with premium ingredients for your feline friend.', 'Yes', 'One Size', 4900.00, 'authors(3).jpg', 'Essentials'),
(4, 'Dog Raincoat', 'A waterproof raincoat designed to keep your dog dry in rainy weather.', 'Yes', '\'Small, Medium, Large', 8200.00, 'dog_raincoat.jpg', 'Accessories'),
(5, 'Pet Door', 'A secure and easy-to-install door for allowing pets to freely come and go', 'Yes', 'One Size', 8900.00, 'pet_door.jpg', 'Accessories'),
(6, 'Dog Collar', 'A durable leather collar for dogs of all sizes.', 'Yes', 'Small, Medium, Large', 5800.00, 'dog_collar.jpg', 'Accessories'),
(7, 'Cat Toy Ball', 'A bouncy ball for cats that encourages playful exercise.', 'Yes', 'One Size', 2000.00, 'cat_toy_ball.jpg', 'Toys'),
(8, 'Pet Bed', 'A soft and cozy bed for pets to relax and sleep.', 'Yes', 'Small, Medium, Large', 14700.00, 'pet_bed.jpg', 'Essentials'),
(9, 'Dog Leash', 'A strong leash made from high-quality nylon for walking dogs.', 'Yes', 'Small, Medium, Large', 4700.00, 'dog_leash.jpg', 'Accessories'),
(10, 'Cat Litter', 'High absorbent cat litter for a clean and dry litter box.', 'Yes', 'One Size', 3600.00, 'cat_litter.jpg', 'Essentials'),
(11, 'Pet Shampoo', 'A gentle shampoo made specifically for pets with sensitive skin.', 'Yes', 'One Size', 3200.00, 'pet_shampoo.jpg', 'Health'),
(12, 'Pet Carrier', 'A comfortable and safe carrier for traveling with your pet.', 'Yes', 'Small, Medium, Large', 12500.00, 'pet_carrier.jpg', 'Accessories'),
(13, 'Dog Harness', 'A comfortable harness for dogs to prevent neck strain during walks.', 'Yes', 'Small, Medium, Large', 6900.00, 'dog_harness.jpg', 'Accessories'),
(14, 'Scratching Post', 'A durable scratching post to keep cats entertained and healthy.', 'Yes', 'One Size', 10900.00, 'cat_scratching_post.jpg', 'Toys'),
(15, 'Water Fountain', 'An automatic water fountain to ensure pets have fresh water.', 'Yes', 'One Size', 9400.00, 'pet_water_fountain.jpg', 'Essentials'),
(16, 'Dog Food Bowl', 'A stainless steel food bowl for dogs of all sizes.', 'Yes', 'Small, Medium, Large', 2900.00, 'dog_food_bowl.jpg', 'Essentials'),
(17, 'Cat Food Bowl', 'A ceramic food bowl for cats.', 'Yes', 'One Size', 2500.00, 'cat_food_bowl.jpg', 'Essentials'),
(18, 'Dog Sweater', 'A cozy sweater to keep your dog warm during winter.', 'Yes', 'Small, Medium, Large', 8300.00, 'dog_sweater.jpg', 'Accessories'),
(19, 'Pet First Aid Kit', 'A first aid kit designed specifically for pets in case of emergency.', 'Yes', 'One Size', 7200.00, 'pet_first_aid_kit.jpg', 'Health'),
(20, 'Pet Toothbrush', 'A pet-friendly toothbrush for keeping your pet’s teeth clean.', 'Yes', 'One Size', 1200.00, 'pet_toothbrush.jpg', 'Health'),
(21, 'Cat Toy', 'A battery-operated toy that keeps cats active and engaged.', 'Yes', 'One Size', 5470.00, 'interactive_cat_toy.jpg', 'Toys'),
(22, 'Pet GPS Tracker', 'A GPS tracking device to monitor your pet’s location in real-time.', 'Yes', 'One Size', 12500.00, 'pet_gps_tracker.jpg', 'Health'),
(23, 'Dog Treats', 'Healthy treats for dogs, perfect for training or rewards.', 'Yes', 'One Size', 4700.00, 'dog_treats.jpg', 'Essentials'),
(24, 'Catnip Spray', 'A spray made from catnip to keep your cat entertained for hours.', 'Yes', 'One Size', 2300.00, 'catnip_spray.jpg', 'Toys'),
(25, 'Pet Harness Vest', 'A breathable vest harness for pets, great for walks and outdoor activities.', 'Yes', 'Small, Medium, Large', 9000.00, 'pet_harness_vest.jpg', 'Accessories'),
(26, 'Pet Nail Clippers', 'Nail clippers designed for pets to keep their paws neat and safe.', 'Yes', 'One Size', 2100.00, 'pet_nail_clippers.jpg', 'Health'),
(27, 'Cat Blanket', 'A soft blanket for your cat to rest on during cold nights.', 'Yes', 'One Size', 5600.00, 'cat_blanket.jpg', 'Accessories'),
(28, 'Dog Toys Set', 'A set of durable chew toys for dogs to keep them entertained.', 'Yes', 'One Size', 6900.00, 'dog_toys_set.jpg', 'Toys'),
(29, 'Teeth Cleaner', 'A complete kit for cleaning your pet’s teeth and keeping their mouth fresh.', 'Yes', 'One Size', 4500.00, 'pet_teeth_cleaning_kit.jpg', 'Health'),
(30, 'Cat Carrier Bag', 'A portable and comfortable carrier bag for your cat on-the-go.', 'Yes', 'One Size', 11000.00, 'cat_carrier_bag.jpg', 'Accessories'),
(31, 'Dog Jacket', 'A waterproof jacket designed to keep your dog dry in rainy weather.', 'Yes', 'Small, Medium, Large', 8900.00, 'dog_jacket.jpg', 'Accessories'),
(32, 'Odor Eliminator', 'An odor-neutralizing spray for pets and their surroundings.', 'Yes', 'One Size', 2900.00, 'pet_odor_eliminator.jpg', 'Health'),
(33, 'Dog Toy', 'A fun and challenging toy that stimulates your dog’s mind.', 'Yes', 'One Size', 6200.00, 'interactive_dog_toy.jpg', 'Toys'),
(34, 'Flea Collar', 'A collar that helps prevent and eliminate fleas on your pets.', 'Yes', 'One Size', 3000.00, 'pet_flea_collar.jpg', 'Health'),
(35, 'Pet Cooling Mat', 'A cooling mat for pets to stay comfortable during hot weather.', 'Yes', 'Small, Medium, Large', 7200.00, 'pet_cooling_mat.jpg', 'Essentials'),
(36, 'Grooming Brush', 'A gentle brush to keep your pet’s coat clean and shiny.', 'Yes', 'One Size', 3600.00, 'pet_grooming_brush.jpg', 'Health'),
(37, 'Car Seat Cover', 'A protective cover for your car seat to keep it clean when traveling with your dog.', 'Yes', 'One Size', 5200.00, 'dog_car_seat_cover.jpg', 'Accessories'),
(38, 'Carrier Crate', 'A sturdy crate for safely transporting your cat to the vet or other locations.', 'Yes', 'Small, Medium', 10900.00, 'cat_carrier_crate.jpg', 'Accessories'),
(39, 'Pet Water Bottle', 'A portable water bottle with a built-in bowl for pets on the go.', 'Yes', 'One Size', 4300.00, 'pet_travel_water_bottle.jpg', 'Essentials'),
(40, 'Seatbelt Harness', 'A pet harness with a built-in seatbelt to keep your pet safe in the car.', 'Yes', 'Small, Medium, Large', 4700.00, 'pet_seatbelt_harness.jpg', 'Accessories'),
(41, 'Dog Bow Tie', 'A stylish bow tie for dogs to wear for special occasions.', 'Yes', 'One Size', 2100.00, 'dog_bow_tie.jpg', 'Accessories'),
(42, 'Pet Stroller', 'A stroller for pets to comfortably stroll around the neighborhood.', 'Yes', 'One Size', 3600.00, 'pet_stroller.jpg', 'Accessories'),
(43, 'Cat Tunnel', 'A fun and interactive tunnel for cats to hide and play in.', 'Yes', 'One Size', 4000.00, 'cat_tunnel.jpg', 'Toys'),
(44, 'Dog Boots', 'Waterproof boots to protect your dog’s paws during walks in harsh weather.', 'Yes', 'Small, Medium, Large', 9000.00, 'dog_boots.jpg', 'Accessories'),
(45, 'Pet Hoodie', 'A cozy hoodie for pets to keep them warm in cold weather.', 'Yes', 'Small, Medium, Large', 6500.00, 'pet_hoodie.jpg', 'Accessories'),
(46, 'Flea Shampoo', 'A special shampoo designed to eliminate fleas and ticks on pets.', 'Yes', 'One Size', 5100.00, 'pet_flea_shampoo.jpg', 'Health');

-- --------------------------------------------------------

--
-- Table structure for table `querys`
--

CREATE TABLE `querys` (
  `QueryId` int(11) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `UserEmail` varchar(200) NOT NULL,
  `QueryText` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `querys`
--

INSERT INTO `querys` (`QueryId`, `UserName`, `UserEmail`, `QueryText`) VALUES
(1, 'Andreia Fernando', 'andreiafernando@gmail.com', 'Can I adopt a pet even if I’m not able to visit the shelter in person?'),
(2, 'Vimal Vijethunga', 'vimalvijethunga@gmail.com', 'How do I know if the pet I want to adopt is a good fit for my lifestyle?'),
(3, 'Nishan Perera', 'nishanp@example.com', 'Can I adopt a pet if I have a full-time job?'),
(4, 'Chamari Silva', 'chamari.silva@example.com', 'Do you offer any adoption packages or discounts for families?'),
(5, 'Lahiru Karunaratne', 'lahiru.karuna@example.com', 'Are there any foster care programs for pets who are not yet ready for adoption?'),
(6, 'Saman Kumara', 'saman.kumara@example.com', 'How do I know if my home is suitable for adopting a pet?'),
(7, 'Pooja Fernando', 'pooja.fernando@example.com', 'Do you offer any pet insurance for adopted animals?'),
(8, 'Dilani Wijesinghe', 'dilani.wijesinghe@example.com', 'Can I adopt a pet from your shelter if I live in another city?'),
(9, 'Ruwan Tharanga', 'ruwan.tharanga@example.com', 'What is the cost of adopting a dog versus a cat?'),
(10, 'Madhavi Jayasinghe', 'madhavi.jayasinghe@example.com', 'What happens if an adoption doesn’t work out? Can I return the pet?'),
(11, 'Kasun De Silva', 'kasun.desilva@example.com', 'Are there any special needs animals that need adoption right now?'),
(12, 'Shalini Dissanayake', 'shalini.dissanayake@example.com', 'Is it possible to adopt a pet online through your website?'),
(13, 'Roshan Perera', 'roshan.perera@example.com', 'Are there any volunteer opportunities for people who can’t adopt a pet?'),
(14, 'Tharushi Senanayake', 'tharushi.sena@example.com', 'Do you offer transportation for pets after adoption?'),
(15, 'Malith Gunaratne', 'malith.gunaratne@example.com', 'How do I schedule a meet-and-greet with an adopted pet?'),
(16, 'Hirantha Fernando', 'hirantha.fernando@example.com', 'What should I bring when I come to adopt a pet from your shelter?'),
(17, 'Kavinda Perera', 'kavinda.perera@example.com', 'How can I support the shelter if I can’t adopt a pet?'),
(18, 'Manju Wickramasinghe', 'manju.wickramasinghe@example.com', 'Do you provide post-adoption support and training?'),
(19, 'Ravindi Silva', 'ravindi.silva@example.com', 'Can I adopt a pet for my elderly parents? What type of pets do you recommend?'),
(20, 'Anushka Priyadarshani', 'anushka.priya@example.com', 'How long do pets usually stay in the shelter before being adopted?'),
(21, 'Vishal Samarasinghe', 'vishal.sama@example.com', 'Do you have any special programs for adopting pets with medical needs?'),
(22, 'Shiranthi Jayawardena', 'shiranthi.jayawardena@example.com', 'Is there an age limit for adopting a pet?');

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE `status` (
  `StatusId` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `PetId` int(11) NOT NULL,
  `Status` enum('pending','approved','rejected') DEFAULT 'pending',
  `Request_Date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status`
--

INSERT INTO `status` (`StatusId`, `UserID`, `PetId`, `Status`, `Request_Date`) VALUES
(1, 1, 8, 'approved', '2024-12-29 22:45:22'),
(2, 3, 13, 'pending', '2024-12-29 22:47:24'),
(3, 4, 10, 'pending', '2024-12-29 22:48:07'),
(4, 6, 40, 'pending', '2024-12-29 22:56:23'),
(5, 7, 1, 'pending', '2024-12-30 07:59:39'),
(6, 8, 12, 'pending', '2024-12-30 08:00:35'),
(7, 10, 5, 'pending', '2024-12-30 10:04:27'),
(8, 11, 22, 'pending', '2024-12-29 22:45:22'),
(9, 14, 18, 'pending', '2024-12-29 22:47:24'),
(10, 15, 42, 'pending', '2024-12-29 22:48:07'),
(11, 16, 4, 'pending', '2024-12-29 22:56:23'),
(12, 18, 4, 'pending', '2024-12-30 07:59:39'),
(13, 19, 6, 'pending', '2024-12-30 08:00:35'),
(14, 20, 38, 'pending', '2024-12-30 10:04:27'),
(15, 1, 1, 'pending', '2024-12-29 22:45:22'),
(16, 20, 29, 'pending', '2024-12-29 22:47:24'),
(17, 3, 3, 'pending', '2024-12-29 22:48:07'),
(18, 4, 4, 'pending', '2025-01-10 13:08:45'),
(19, 5, 5, 'pending', '2025-01-21 21:26:57'),
(20, 6, 6, 'pending', '2025-12-22 13:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `UserName` varchar(255) NOT NULL,
  `UserEmail` varchar(255) NOT NULL,
  `Phone` char(10) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `UserType` enum('user','admin') DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserID`, `UserName`, `UserEmail`, `Phone`, `Password`, `UserType`) VALUES
(1, 'New User', 'User@gmail.com', '1234567891', 'user', 'user'),
(2, 'xvc', 'Admin@gmail.com', '1234567891', 'admin', 'admin'),
(3, 'Nishan Perera', 'nishanp@example.com', '0771234567', 'password123', 'user'),
(4, 'Chamari Silva', 'chamari.silva@example.com', '0782345678', 'password234', 'user'),
(5, 'Lahiru Karunaratne', 'lahiru.karuna@example.com', '0773456789', 'password345', 'admin'),
(6, 'Saman Kumara', 'saman.kumara@example.com', '0794567890', 'password456', 'user'),
(7, 'Pooja Fernando', 'pooja.fernando@example.com', '0775678901', 'password567', 'user'),
(8, 'Dilani Wijesinghe', 'dilani.wijesinghe@example.com', '0786789012', 'password678', 'user'),
(9, 'Ruwan Tharanga', 'ruwan.tharanga@example.com', '0777890123', 'password789', 'admin'),
(10, 'Madhavi Jayasinghe', 'madhavi.jayasinghe@example.com', '0788901234', 'password890', 'user'),
(11, 'Kasun De Silva', 'kasun.desilva@example.com', '0779012345', 'password1234', 'user'),
(12, 'Shalini Dissanayake', 'shalini.dissanayake@example.com', '0790123456', 'password2345', 'user'),
(13, 'Roshan Perera', 'roshan.perera@example.com', '0771239876', 'password3456', 'admin'),
(14, 'Tharushi Senanayake', 'tharushi.sena@example.com', '0782348765', 'password4567', 'user'),
(15, 'Hirantha Fernando', 'hirantha.fernando@example.com', '0774567890', 'password6789', 'user'),
(16, 'Kavinda Perera', 'kavinda.perera@example.com', '0785678901', 'password7890', 'user'),
(17, 'Manju Wickramasinghe', 'manju.wickramasinghe@example.com', '0776789012', 'password8901', 'admin'),
(18, 'Ravindi Silva', 'ravindi.silva@example.com', '0787890123', 'password9012', 'user'),
(19, 'Anushka Priyadarshani', 'anushka.priya@example.com', '0778901234', 'password0123', 'user'),
(20, 'Vishal Samarasinghe', 'vishal.sama@example.com', '0799012345', 'password1234', 'user'),
(21, 'Kaveesha', 'kavi@gmail.com', '0912345678', '123456', 'user'),
(22, 'Nemidu', 'nemi@gmail.com', '0775111991', 'nemi', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`CartId`),
  ADD KEY `ProductId` (`ProductId`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`EventId`);

--
-- Indexes for table `pets`
--
ALTER TABLE `pets`
  ADD PRIMARY KEY (`PetId`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`ProductId`);

--
-- Indexes for table `querys`
--
ALTER TABLE `querys`
  ADD PRIMARY KEY (`QueryId`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`StatusId`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `PetId` (`PetId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `CartId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `EventId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pets`
--
ALTER TABLE `pets`
  MODIFY `PetId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `ProductId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `querys`
--
ALTER TABLE `querys`
  MODIFY `QueryId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `status`
--
ALTER TABLE `status`
  MODIFY `StatusId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`ProductId`) REFERENCES `products` (`ProductId`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`);

--
-- Constraints for table `status`
--
ALTER TABLE `status`
  ADD CONSTRAINT `status_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  ADD CONSTRAINT `status_ibfk_2` FOREIGN KEY (`PetId`) REFERENCES `pets` (`PetId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
