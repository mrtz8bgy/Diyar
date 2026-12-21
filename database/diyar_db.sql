/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 100411 (10.4.11-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : diyar_db

 Target Server Type    : MySQL
 Target Server Version : 100411 (10.4.11-MariaDB)
 File Encoding         : 65001

 Date: 21/12/2026 04:39:06
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for addons
-- ----------------------------
DROP TABLE IF EXISTS `addons`;
CREATE TABLE `addons`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf32 COLLATE utf32_unicode_ci NULL DEFAULT NULL,
  `unique_identifier` varchar(255) CHARACTER SET utf32 COLLATE utf32_unicode_ci NULL DEFAULT NULL,
  `version` varchar(255) CHARACTER SET utf32 COLLATE utf32_unicode_ci NULL DEFAULT NULL,
  `activated` int NOT NULL DEFAULT 1,
  `image` varchar(1000) CHARACTER SET utf32 COLLATE utf32_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf32 COLLATE = utf32_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of addons
-- ----------------------------

-- ----------------------------
-- Table structure for addresses
-- ----------------------------
DROP TABLE IF EXISTS `addresses`;
CREATE TABLE `addresses`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `country` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `city` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `postal_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `set_default` int NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of addresses
-- ----------------------------

-- ----------------------------
-- Table structure for app_settings
-- ----------------------------
DROP TABLE IF EXISTS `app_settings`;
CREATE TABLE `app_settings`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `currency_id` int NULL DEFAULT NULL,
  `currency_format` char(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `facebook` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `twitter` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `instagram` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `youtube` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `google_plus` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of app_settings
-- ----------------------------

-- ----------------------------
-- Table structure for article_categories
-- ----------------------------
DROP TABLE IF EXISTS `article_categories`;
CREATE TABLE `article_categories`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `parent_id` int UNSIGNED NULL DEFAULT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `article_categories_slug_unique`(`slug` ASC) USING BTREE,
  INDEX `article_categories_parent_id_index`(`parent_id` ASC) USING BTREE,
  INDEX `article_categories_is_active_index`(`is_active` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article_categories
-- ----------------------------
INSERT INTO `article_categories` VALUES (3, 'راهنمای کیف و اکسسوری', 'diyar-bag-guides', 'مقاله‌های نمونهٔ فروشگاه گالری کیف دیار.', NULL, NULL, 1, 1, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for article_images
-- ----------------------------
DROP TABLE IF EXISTS `article_images`;
CREATE TABLE `article_images`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `article_id` int UNSIGNED NOT NULL,
  `path` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `alt` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `caption` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `file_size` int UNSIGNED NULL DEFAULT NULL,
  `mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `article_images_article_id_index`(`article_id` ASC) USING BTREE,
  CONSTRAINT `article_images_article_id_foreign` FOREIGN KEY (`article_id`) REFERENCES `articles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article_images
-- ----------------------------

-- ----------------------------
-- Table structure for articles
-- ----------------------------
DROP TABLE IF EXISTS `articles`;
CREATE TABLE `articles`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `featured_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `featured_image_alt` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `category_id` int UNSIGNED NULL DEFAULT NULL,
  `user_id` int UNSIGNED NULL DEFAULT NULL,
  `author_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `meta_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `canonical_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `views_count` bigint UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int UNSIGNED NOT NULL DEFAULT 0,
  `submitted_by` int UNSIGNED NULL DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `published_by` int UNSIGNED NULL DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `articles_slug_unique`(`slug` ASC) USING BTREE,
  INDEX `articles_category_id_index`(`category_id` ASC) USING BTREE,
  INDEX `articles_status_index`(`status` ASC) USING BTREE,
  INDEX `articles_published_at_index`(`published_at` ASC) USING BTREE,
  INDEX `articles_user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `articles_is_featured_index`(`is_featured` ASC) USING BTREE,
  CONSTRAINT `articles_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `article_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of articles
-- ----------------------------
INSERT INTO `articles` VALUES (27, 'دمو | راهنمای انتخاب کیف روزمره', 'diyar-demo-everyday-bag-guide', 'مقالهٔ نمونه دربارهٔ انتخاب کیف برای استفادهٔ روزانه.', '<p>این مقاله صرفاً محتوای آزمایشی است. هنگام انتخاب کیف روزمره، اندازهٔ موردنیاز، شیوهٔ حمل و هماهنگی رنگ با لباس‌های خود را در نظر بگیرید.</p>', NULL, NULL, 3, 253, 'گالری کیف دیار', 'دمو, کیف, اکسسوری, گالری کیف دیار', 'دمو | راهنمای انتخاب کیف روزمره', 'مقالهٔ نمونه دربارهٔ انتخاب کیف برای استفادهٔ روزانه.', NULL, 'published', 1, 0, 1, NULL, NULL, 253, '2026-12-20 23:38:49', '2026-12-20 23:38:49', '2026-12-20 23:38:49', NULL);
INSERT INTO `articles` VALUES (28, 'دمو | نگهداری از کیف و اکسسوری', 'diyar-demo-bag-care-guide', 'چند نکتهٔ عمومی نمونه برای نگهداری کیف.', '<p>این مقاله صرفاً محتوای آزمایشی است. برای نگهداری بهتر، راهنمای مراقبت سازندهٔ محصول را بررسی کنید و کیف را متناسب با جنس آن تمیز و نگهداری کنید.</p>', NULL, NULL, 3, 253, 'گالری کیف دیار', 'دمو, کیف, اکسسوری, گالری کیف دیار', 'دمو | نگهداری از کیف و اکسسوری', 'چند نکتهٔ عمومی نمونه برای نگهداری کیف.', NULL, 'published', 0, 0, 2, NULL, NULL, 253, '2026-12-20 23:38:49', '2026-12-20 23:38:49', '2026-12-20 23:38:49', NULL);
INSERT INTO `articles` VALUES (29, 'دمو | انتخاب کیف پول و جاکارتی', 'diyar-demo-wallet-guide', 'مقالهٔ نمونه برای مقایسهٔ کیف پول و جاکارتی.', '<p>این مقاله صرفاً محتوای آزمایشی است. پیش از انتخاب کیف پول یا جاکارتی، تعداد کارت‌ها و فضای موردنیاز خود را بسنجید و اندازهٔ درج‌شده در مشخصات کالا را بررسی کنید.</p>', NULL, NULL, 3, 253, 'گالری کیف دیار', 'دمو, کیف, اکسسوری, گالری کیف دیار', 'دمو | انتخاب کیف پول و جاکارتی', 'مقالهٔ نمونه برای مقایسهٔ کیف پول و جاکارتی.', NULL, 'published', 0, 0, 3, NULL, NULL, 253, '2026-12-20 23:38:49', '2026-12-20 23:38:49', '2026-12-20 23:38:49', NULL);

-- ----------------------------
-- Table structure for attributes
-- ----------------------------
DROP TABLE IF EXISTS `attributes`;
CREATE TABLE `attributes`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf32 COLLATE utf32_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf32 COLLATE = utf32_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of attributes
-- ----------------------------

-- ----------------------------
-- Table structure for audit_logs
-- ----------------------------
DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE `audit_logs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NULL DEFAULT NULL,
  `event` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auditable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `auditable_id` bigint UNSIGNED NULL DEFAULT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `old_values` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `new_values` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `severity` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `audit_logs_auditable_index`(`auditable_type` ASC, `auditable_id` ASC) USING BTREE,
  INDEX `audit_logs_user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `audit_logs_event_index`(`event` ASC) USING BTREE,
  INDEX `audit_logs_created_at_index`(`created_at` ASC) USING BTREE,
  INDEX `audit_logs_severity_index`(`severity` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of audit_logs
-- ----------------------------

-- ----------------------------
-- Table structure for banners
-- ----------------------------
DROP TABLE IF EXISTS `banners`;
CREATE TABLE `banners`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `photo` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `url` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `position` int NOT NULL DEFAULT 1,
  `published` int NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of banners
-- ----------------------------

-- ----------------------------
-- Table structure for brands
-- ----------------------------
DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `logo` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `top` int NOT NULL DEFAULT 0,
  `slug` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of brands
-- ----------------------------
INSERT INTO `brands` VALUES (20, 'دیار روزمره', NULL, 1, 'diyar-everyday', 'دیار روزمره | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `brands` VALUES (21, 'دیار کلاسیک', NULL, 1, 'diyar-classic', 'دیار کلاسیک | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `brands` VALUES (22, 'دیار سفر', NULL, 1, 'diyar-travel', 'دیار سفر | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `brands` VALUES (23, 'اکسسوری دیار', NULL, 1, 'diyar-accessories', 'اکسسوری دیار | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for business_settings
-- ----------------------------
DROP TABLE IF EXISTS `business_settings`;
CREATE TABLE `business_settings`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `value` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 90 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of business_settings
-- ----------------------------
INSERT INTO `business_settings` VALUES (72, 'system_default_currency', '2', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (73, 'home_default_currency', '2', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (74, 'symbol_format', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (75, 'no_of_decimals', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (76, 'vendor_system_activation', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (77, 'cash_payment', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (78, 'google_analytics', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (79, 'facebook_pixel', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (80, 'facebook_chat', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (81, 'classified_product', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (82, 'pickup_point', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (83, 'conversation_system', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (84, 'wallet_system', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (85, 'digital_product_upload', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (86, 'google_login', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (87, 'facebook_login', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (88, 'twitter_login', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `business_settings` VALUES (89, 'pos_activation_for_seller', '0', '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for carts
-- ----------------------------
DROP TABLE IF EXISTS `carts`;
CREATE TABLE `carts`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `product_id` int NULL DEFAULT NULL,
  `variation` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `price` double(8, 2) NULL DEFAULT NULL,
  `tax` double(8, 2) NULL DEFAULT NULL,
  `shipping_cost` double(8, 2) NULL DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of carts
-- ----------------------------

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `commision_rate` double(8, 2) NOT NULL DEFAULT 0.00,
  `banner` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `icon` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `featured` int NOT NULL DEFAULT 0,
  `top` int NOT NULL DEFAULT 0,
  `digital` int NOT NULL DEFAULT 0,
  `slug` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 105 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES (94, 'کیف زنانه', 0.00, NULL, 'frontend/images/demo/category-womens-bag.svg', 1, 1, 0, 'diyar-womens-bags', 'کیف زنانه | گالری کیف دیار', 'دستهٔ نمایشی کیف زنانه در فروشگاه نمونهٔ گالری کیف دیار.', '2026-12-20 23:44:39', '2026-12-20 23:38:49');
INSERT INTO `categories` VALUES (95, 'کیف پول', 0.00, NULL, 'frontend/images/demo/category-wallet.svg', 1, 1, 0, 'diyar-wallets', 'کیف پول | گالری کیف دیار', 'دستهٔ نمایشی کیف پول در فروشگاه نمونهٔ گالری کیف دیار.', '2026-12-20 23:44:39', '2026-12-20 23:38:49');
INSERT INTO `categories` VALUES (96, 'کوله‌پشتی', 0.00, NULL, 'frontend/images/demo/category-backpack.svg', 1, 1, 0, 'diyar-backpacks', 'کوله‌پشتی | گالری کیف دیار', 'دستهٔ نمایشی کوله‌پشتی در فروشگاه نمونهٔ گالری کیف دیار.', '2026-12-20 23:44:39', '2026-12-20 23:38:49');
INSERT INTO `categories` VALUES (97, 'اکسسوری و لوازم جانبی کیف', 0.00, NULL, 'frontend/images/demo/category-accessories.svg', 1, 1, 0, 'diyar-bag-accessories', 'اکسسوری و لوازم جانبی کیف | گالری کیف دیار', 'دستهٔ نمایشی اکسسوری و لوازم جانبی کیف در فروشگاه نمونهٔ گالری کیف دیار.', '2026-12-20 23:44:39', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for colors
-- ----------------------------
DROP TABLE IF EXISTS `colors`;
CREATE TABLE `colors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `code` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 149 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of colors
-- ----------------------------
INSERT INTO `colors` VALUES (144, 'مشکی', '#222222', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `colors` VALUES (145, 'قهوه‌ای', '#795548', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `colors` VALUES (146, 'کرم', '#e8d8c3', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `colors` VALUES (147, 'زرشکی', '#8c3047', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `colors` VALUES (148, 'سبز زیتونی', '#6e7651', '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for conversations
-- ----------------------------
DROP TABLE IF EXISTS `conversations`;
CREATE TABLE `conversations`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `title` varchar(1000) CHARACTER SET utf32 COLLATE utf32_unicode_ci NULL DEFAULT NULL,
  `sender_viewed` int NOT NULL DEFAULT 1,
  `receiver_viewed` int NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf32 COLLATE = utf32_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of conversations
-- ----------------------------

-- ----------------------------
-- Table structure for countries
-- ----------------------------
DROP TABLE IF EXISTS `countries`;
CREATE TABLE `countries`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(2) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `status` int NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 298 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of countries
-- ----------------------------
INSERT INTO `countries` VALUES (297, 'IR', 'ایران', 1, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for coupon_usages
-- ----------------------------
DROP TABLE IF EXISTS `coupon_usages`;
CREATE TABLE `coupon_usages`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `coupon_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of coupon_usages
-- ----------------------------

-- ----------------------------
-- Table structure for coupons
-- ----------------------------
DROP TABLE IF EXISTS `coupons`;
CREATE TABLE `coupons`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `details` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `discount` double(8, 2) NOT NULL,
  `discount_type` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `start_date` int NOT NULL,
  `end_date` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of coupons
-- ----------------------------

-- ----------------------------
-- Table structure for currencies
-- ----------------------------
DROP TABLE IF EXISTS `currencies`;
CREATE TABLE `currencies`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `exchange_rate` double(10, 5) NOT NULL,
  `status` int NOT NULL DEFAULT 0,
  `code` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of currencies
-- ----------------------------
INSERT INTO `currencies` VALUES (2, 'تومان', 'تومان', 1.00000, 1, 'IRR', '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for customer_packages
-- ----------------------------
DROP TABLE IF EXISTS `customer_packages`;
CREATE TABLE `customer_packages`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `amount` double(28, 2) NULL DEFAULT NULL,
  `product_upload` int NULL DEFAULT NULL,
  `logo` varchar(150) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customer_packages
-- ----------------------------

-- ----------------------------
-- Table structure for customer_products
-- ----------------------------
DROP TABLE IF EXISTS `customer_products`;
CREATE TABLE `customer_products`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `published` int NOT NULL DEFAULT 0,
  `status` int NOT NULL DEFAULT 0,
  `added_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `user_id` int NULL DEFAULT NULL,
  `category_id` int NULL DEFAULT NULL,
  `subcategory_id` int NULL DEFAULT NULL,
  `subsubcategory_id` int NULL DEFAULT NULL,
  `brand_id` int NULL DEFAULT NULL,
  `photos` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `thumbnail_img` varchar(150) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `conditon` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `location` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `video_provider` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `video_link` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `unit` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `tags` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `unit_price` double(28, 2) NULL DEFAULT 0.00,
  `meta_title` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_description` varchar(500) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_img` varchar(150) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `pdf` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `slug` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customer_products
-- ----------------------------

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customers
-- ----------------------------

-- ----------------------------
-- Table structure for flash_deal_products
-- ----------------------------
DROP TABLE IF EXISTS `flash_deal_products`;
CREATE TABLE `flash_deal_products`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `flash_deal_id` int NOT NULL,
  `product_id` int NOT NULL,
  `discount` double(8, 2) NULL DEFAULT 0.00,
  `discount_type` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flash_deal_products
-- ----------------------------

-- ----------------------------
-- Table structure for flash_deals
-- ----------------------------
DROP TABLE IF EXISTS `flash_deals`;
CREATE TABLE `flash_deals`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `start_date` int NULL DEFAULT NULL,
  `end_date` int NULL DEFAULT NULL,
  `status` int NOT NULL DEFAULT 0,
  `featured` int NOT NULL DEFAULT 0,
  `background_color` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `text_color` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `banner` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of flash_deals
-- ----------------------------

-- ----------------------------
-- Table structure for gateway_transactions
-- ----------------------------
DROP TABLE IF EXISTS `gateway_transactions`;
CREATE TABLE `gateway_transactions`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `provider` enum('MELLAT','SADAD','SAMAN','PARSIAN','MABNA','MABNA_OLD','IRANKISH','ASANPARDAKHT','PAYIR','PARDANO','ZARINPAL','NEXTPAY','JIBIT','SABAPAY','SIZPAY') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(15, 2) NOT NULL,
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ref_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tracking_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `card_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` enum('INIT','SUCCEEDED','FAILED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INIT',
  `ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `extra` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 179313884697 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gateway_transactions
-- ----------------------------

-- ----------------------------
-- Table structure for gateway_transactions_logs
-- ----------------------------
DROP TABLE IF EXISTS `gateway_transactions_logs`;
CREATE TABLE `gateway_transactions_logs`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `result_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `result_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `log_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `gateway_transactions_logs_transaction_id_foreign`(`transaction_id` ASC) USING BTREE,
  CONSTRAINT `gateway_transactions_logs_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `gateway_transactions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gateway_transactions_logs
-- ----------------------------

-- ----------------------------
-- Table structure for general_settings
-- ----------------------------
DROP TABLE IF EXISTS `general_settings`;
CREATE TABLE `general_settings`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `frontend_color` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'default',
  `logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `admin_logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `admin_login_background` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `admin_login_sidebar` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `favicon` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `site_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `address` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `description` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `phone` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `facebook` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `instagram` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `twitter` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `youtube` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `google_plus` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of general_settings
-- ----------------------------
INSERT INTO `general_settings` VALUES (2, 'default', 'frontend/images/logo/diyar-bag-mark.svg', NULL, NULL, NULL, 'frontend/images/logo/diyar-bag-mark.svg', 'گالری کیف دیار', NULL, 'فروشگاه آزمایشی کیف زنانه، کیف پول، کوله‌پشتی و اکسسوری گالری کیف دیار.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for home_categories
-- ----------------------------
DROP TABLE IF EXISTS `home_categories`;
CREATE TABLE `home_categories`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `subsubcategories` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `status` int NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of home_categories
-- ----------------------------

-- ----------------------------
-- Table structure for jewelry_certificates
-- ----------------------------
DROP TABLE IF EXISTS `jewelry_certificates`;
CREATE TABLE `jewelry_certificates`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `owner_id` int UNSIGNED NOT NULL,
  `product_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `metal_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `purity` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `weight` decimal(10, 2) NULL DEFAULT NULL,
  `stone_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `serial_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `issued_at` date NULL DEFAULT NULL,
  `certificate_file` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_verified` tinyint(1) NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  `approved_by` int UNSIGNED NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `verification_notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `serial_number`(`serial_number` ASC) USING BTREE,
  INDEX `owner_id`(`owner_id` ASC) USING BTREE,
  INDEX `jewelry_certificates_created_by_index`(`created_by` ASC) USING BTREE,
  INDEX `jewelry_certificates_is_active_index`(`is_active` ASC) USING BTREE,
  INDEX `jewelry_certificates_is_verified_index`(`is_verified` ASC) USING BTREE,
  INDEX `jewelry_certificates_issued_at_index`(`issued_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 54 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of jewelry_certificates
-- ----------------------------

-- ----------------------------
-- Table structure for jewelry_owners
-- ----------------------------
DROP TABLE IF EXISTS `jewelry_owners`;
CREATE TABLE `jewelry_owners`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `full_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `national_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `jewelry_owners_user_id_national_id_unique`(`user_id` ASC, `national_id` ASC) USING BTREE,
  INDEX `jewelry_owners_user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `jewelry_owners_national_id_index`(`national_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of jewelry_owners
-- ----------------------------

-- ----------------------------
-- Table structure for jewelry_transfers
-- ----------------------------
DROP TABLE IF EXISTS `jewelry_transfers`;
CREATE TABLE `jewelry_transfers`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `certificate_id` int UNSIGNED NOT NULL,
  `from_owner_id` int UNSIGNED NOT NULL,
  `to_owner_id` int UNSIGNED NOT NULL,
  `transfer_date` date NULL DEFAULT NULL,
  `transfer_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `price` decimal(15, 2) NULL DEFAULT NULL,
  `contract_file` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `requested_by` int UNSIGNED NULL DEFAULT NULL,
  `approved_by` int UNSIGNED NULL DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved',
  `approval_note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jewelry_transfers_certificate_id_index`(`certificate_id` ASC) USING BTREE,
  INDEX `jewelry_transfers_from_owner_id_index`(`from_owner_id` ASC) USING BTREE,
  INDEX `jewelry_transfers_to_owner_id_index`(`to_owner_id` ASC) USING BTREE,
  INDEX `jewelry_transfers_status_index`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of jewelry_transfers
-- ----------------------------

-- ----------------------------
-- Table structure for languages
-- ----------------------------
DROP TABLE IF EXISTS `languages`;
CREATE TABLE `languages`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `code` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `rtl` int NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of languages
-- ----------------------------
INSERT INTO `languages` VALUES (3, 'فارسی', 'fa', 1, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for links
-- ----------------------------
DROP TABLE IF EXISTS `links`;
CREATE TABLE `links`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `position` int NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of links
-- ----------------------------

-- ----------------------------
-- Table structure for login_attempts
-- ----------------------------
DROP TABLE IF EXISTS `login_attempts`;
CREATE TABLE `login_attempts`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `identifier` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `successful` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `login_attempts_identifier_index`(`identifier` ASC, `created_at` ASC) USING BTREE,
  INDEX `login_attempts_ip_index`(`ip_address` ASC, `created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of login_attempts
-- ----------------------------

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES (37, '2016_06_01_000001_create_oauth_auth_codes_table', 1);
INSERT INTO `migrations` VALUES (38, '2016_06_01_000002_create_oauth_access_tokens_table', 1);
INSERT INTO `migrations` VALUES (39, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1);
INSERT INTO `migrations` VALUES (40, '2016_06_01_000004_create_oauth_clients_table', 1);
INSERT INTO `migrations` VALUES (41, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1);
INSERT INTO `migrations` VALUES (42, '2026_10_16_180000_fix_orders_schema_drift', 1);
INSERT INTO `migrations` VALUES (43, '2026_10_16_180100_fix_order_details_schema_drift', 1);
INSERT INTO `migrations` VALUES (44, '2026_10_16_220000_create_article_content_tables', 1);
INSERT INTO `migrations` VALUES (45, '2026_10_17_000000_create_seller_payments_table', 1);
INSERT INTO `migrations` VALUES (46, '2026_10_17_100000_add_order_delivery_fees', 1);
INSERT INTO `migrations` VALUES (47, '2026_10_20_000001_create_gateway_transactions_table', 1);
INSERT INTO `migrations` VALUES (48, '2026_10_20_000002_create_gateway_status_log_table', 1);

-- ----------------------------
-- Table structure for missing_reports
-- ----------------------------
DROP TABLE IF EXISTS `missing_reports`;
CREATE TABLE `missing_reports`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `jewelry_id` bigint UNSIGNED NOT NULL,
  `type` enum('theft','lost') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'سرقت یا مفقودی',
  `location` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `police_report_path` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `police_report_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` enum('pending','found') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of missing_reports
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_access_tokens
-- ----------------------------
DROP TABLE IF EXISTS `oauth_access_tokens`;
CREATE TABLE `oauth_access_tokens`  (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NULL DEFAULT NULL,
  `client_id` int UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `scopes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `oauth_access_tokens_user_id_index`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oauth_access_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_auth_codes
-- ----------------------------
DROP TABLE IF EXISTS `oauth_auth_codes`;
CREATE TABLE `oauth_auth_codes`  (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `client_id` int UNSIGNED NOT NULL,
  `scopes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oauth_auth_codes
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_clients
-- ----------------------------
DROP TABLE IF EXISTS `oauth_clients`;
CREATE TABLE `oauth_clients`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint NULL DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `redirect` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `oauth_clients_user_id_index`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oauth_clients
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_personal_access_clients
-- ----------------------------
DROP TABLE IF EXISTS `oauth_personal_access_clients`;
CREATE TABLE `oauth_personal_access_clients`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `client_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `oauth_personal_access_clients_client_id_index`(`client_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oauth_personal_access_clients
-- ----------------------------

-- ----------------------------
-- Table structure for oauth_refresh_tokens
-- ----------------------------
DROP TABLE IF EXISTS `oauth_refresh_tokens`;
CREATE TABLE `oauth_refresh_tokens`  (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `oauth_refresh_tokens_access_token_id_index`(`access_token_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oauth_refresh_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for order_details
-- ----------------------------
DROP TABLE IF EXISTS `order_details`;
CREATE TABLE `order_details`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` int UNSIGNED NOT NULL,
  `seller_id` int UNSIGNED NULL DEFAULT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `variation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `price` double(20, 2) NOT NULL DEFAULT 0.00,
  `tax` double(20, 2) NOT NULL DEFAULT 0.00,
  `shipping_cost` double(20, 2) NOT NULL DEFAULT 0.00,
  `quantity` int NOT NULL DEFAULT 1,
  `delivery_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `shipping_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `product_referral_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pickup_point_id` int UNSIGNED NULL DEFAULT NULL,
  `payment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `order_details_pickup_point_id_index`(`pickup_point_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 498 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_details
-- ----------------------------

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` int NULL DEFAULT NULL,
  `user_id` int UNSIGNED NULL DEFAULT NULL,
  `guest_id` int NULL DEFAULT NULL,
  `seller_id` int UNSIGNED NULL DEFAULT NULL,
  `payment_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `payment_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payment_status` tinyint NOT NULL DEFAULT 0,
  `manual_payment` tinyint NOT NULL DEFAULT 0,
  `manual_payment_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payment_status_string` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `delivery_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `shipping_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'home_delivery',
  `grand_total` double(20, 2) NOT NULL DEFAULT 0.00,
  `coupon_discount` double(20, 2) NOT NULL DEFAULT 0.00,
  `shipping_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `pickup_point_id` int NULL DEFAULT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `viewed` int NOT NULL DEFAULT 0,
  `delivery_viewed` int NOT NULL DEFAULT 0,
  `payment_status_viewed` int NOT NULL DEFAULT 0,
  `commission_calculated` tinyint NOT NULL DEFAULT 0,
  `trx_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `packaging_fee` decimal(12, 2) NULL DEFAULT NULL,
  `tipax_shipping_fee` decimal(12, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 112 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------

-- ----------------------------
-- Table structure for otp_configurations
-- ----------------------------
DROP TABLE IF EXISTS `otp_configurations`;
CREATE TABLE `otp_configurations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `otp_configurations_type_unique`(`type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of otp_configurations
-- ----------------------------

-- ----------------------------
-- Table structure for ownership_history
-- ----------------------------
DROP TABLE IF EXISTS `ownership_history`;
CREATE TABLE `ownership_history`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `certificate_id` int UNSIGNED NOT NULL,
  `from_owner_id` int UNSIGNED NULL DEFAULT NULL,
  `to_owner_id` int UNSIGNED NOT NULL,
  `transfer_id` int UNSIGNED NULL DEFAULT NULL,
  `sequence_no` int UNSIGNED NOT NULL DEFAULT 1,
  `event_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sale',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `declared_value` decimal(15, 2) NULL DEFAULT NULL,
  `recorded_by` int UNSIGNED NULL DEFAULT NULL,
  `effective_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `ownership_history_certificate_sequence_unique`(`certificate_id` ASC, `sequence_no` ASC) USING BTREE,
  INDEX `ownership_history_certificate_id_index`(`certificate_id` ASC) USING BTREE,
  INDEX `ownership_history_from_owner_id_index`(`from_owner_id` ASC) USING BTREE,
  INDEX `ownership_history_to_owner_id_index`(`to_owner_id` ASC) USING BTREE,
  INDEX `ownership_history_effective_at_index`(`effective_at` ASC) USING BTREE,
  INDEX `ownership_history_event_type_index`(`event_type` ASC) USING BTREE,
  CONSTRAINT `ownership_history_certificate_id_foreign` FOREIGN KEY (`certificate_id`) REFERENCES `jewelry_certificates` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ownership_history
-- ----------------------------

-- ----------------------------
-- Table structure for pages
-- ----------------------------
DROP TABLE IF EXISTS `pages`;
CREATE TABLE `pages`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `meta_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `keywords` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `meta_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pages
-- ----------------------------

-- ----------------------------
-- Table structure for password_resets
-- ----------------------------
DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE `password_resets`  (
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  INDEX `password_resets_email_index`(`email` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of password_resets
-- ----------------------------

-- ----------------------------
-- Table structure for payments
-- ----------------------------
DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `payment_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` int NULL DEFAULT NULL,
  `amount` double(20, 2) NOT NULL DEFAULT 0.00,
  `payment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'due',
  `payment_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `txn_code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of payments
-- ----------------------------

-- ----------------------------
-- Table structure for permission_role
-- ----------------------------
DROP TABLE IF EXISTS `permission_role`;
CREATE TABLE `permission_role`  (
  `role_id` int UNSIGNED NOT NULL,
  `permission_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`, `permission_id`) USING BTREE,
  INDEX `permission_role_permission_id_foreign`(`permission_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of permission_role
-- ----------------------------
INSERT INTO `permission_role` VALUES (7, 87, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 88, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 89, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 90, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 91, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 92, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 93, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 94, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 95, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 96, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 97, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 98, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 99, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 100, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 101, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 102, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 103, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 104, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 105, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 106, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 107, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 108, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 109, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 110, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 111, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 112, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 113, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 114, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 115, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 116, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 117, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 118, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 119, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 120, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 121, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 122, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 123, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 124, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 125, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 126, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 127, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 128, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 129, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 130, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 131, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 132, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 133, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 134, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 135, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 136, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 137, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 138, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 139, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 140, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 141, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 142, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 143, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 144, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 145, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 146, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 147, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 148, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 149, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 150, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 151, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 152, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 153, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 154, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 155, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 156, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 157, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 158, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 159, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 160, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 161, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 162, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 163, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 164, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 165, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 166, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 167, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 168, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 169, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 170, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 171, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (7, 172, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 97, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 103, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 106, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 117, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 134, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 135, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 136, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 138, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 139, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 142, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 145, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 146, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 147, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 148, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 149, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 150, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 151, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 152, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 153, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 154, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 155, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (8, 156, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 93, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 95, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 97, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 101, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 102, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 103, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 104, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 106, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 107, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 108, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 109, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 111, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 112, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 113, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 114, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 115, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (9, 117, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 87, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 88, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 89, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 90, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 97, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 106, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (10, 117, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 117, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 157, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 163, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 164, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 165, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 166, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 168, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 169, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 170, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 171, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permission_role` VALUES (11, 172, '2026-12-20 23:38:24', '2026-12-20 23:38:24');

-- ----------------------------
-- Table structure for permissions
-- ----------------------------
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE `permissions`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `permissions_slug_unique`(`slug` ASC) USING BTREE,
  INDEX `permissions_group_index`(`group` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 173 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of permissions
-- ----------------------------
INSERT INTO `permissions` VALUES (87, 'jewelry.repairs.view', 'مشاهده سفارش‌های تعمیر مجاز', 'جواهرات — تعمیرات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (88, 'jewelry.repairs.create', 'ثبت سفارش تعمیر', 'جواهرات — تعمیرات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (89, 'jewelry.repairs.update', 'ویرایش سفارش تعمیر', 'جواهرات — تعمیرات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (90, 'jewelry.repairs.update_status', 'ثبت عیب، شرح تعمیر، هزینه و تغییر وضعیت', 'جواهرات — تعمیرات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (91, 'jewelry.repairs.assign', 'تخصیص تکنسین به سفارش', 'جواهرات — تعمیرات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (92, 'jewelry.repairs.delete', 'حذف سفارش تعمیر', 'جواهرات — تعمیرات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (93, 'jewelry.missing_reports.view', 'مشاهده گزارش‌های سرقت و مفقودی', 'جواهرات — سرقت و مفقودی', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (94, 'jewelry.missing_reports.create', 'ثبت گزارش سرقت و مفقودی', 'جواهرات — سرقت و مفقودی', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (95, 'jewelry.missing_reports.update_status', 'تغییر وضعیت گزارش', 'جواهرات — سرقت و مفقودی', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (96, 'jewelry.missing_reports.print', 'چاپ گزارش', 'جواهرات — سرقت و مفقودی', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (97, 'jewelry.certificates.view', 'مشاهده شناسنامه‌ها', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (98, 'jewelry.certificates.create', 'صدور شناسنامه جدید', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (99, 'jewelry.certificates.update', 'ویرایش شناسنامه', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (100, 'jewelry.certificates.delete', 'حذف شناسنامه', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (101, 'jewelry.certificates.verify', 'تأیید اصالت شناسنامه', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (102, 'jewelry.certificates.download', 'دانلود فایل شناسنامه', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (103, 'jewelry.certificates.print', 'چاپ شناسنامه', 'جواهرات — شناسنامه', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (104, 'jewelry.reports.view', 'مشاهده گزارش‌های ماژول جواهرات', 'جواهرات — گزارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (105, 'jewelry.reports.export', 'خروجی گرفتن از گزارش‌ها', 'جواهرات — گزارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (106, 'jewelry.dashboard.view', 'مشاهده داشبورد اشیاء قیمتی', 'جواهرات — مالکان', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (107, 'jewelry.owners.view', 'مشاهده مالکان اشیاء', 'جواهرات — مالکان', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (108, 'jewelry.owners.create', 'ثبت مالک جدید', 'جواهرات — مالکان', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (109, 'jewelry.owners.update', 'ویرایش اطلاعات مالک', 'جواهرات — مالکان', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (110, 'jewelry.owners.delete', 'حذف مالک', 'جواهرات — مالکان', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (111, 'jewelry.transfers.view', 'مشاهده درخواست‌های انتقال مالکیت', 'جواهرات — مالکیت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (112, 'jewelry.transfers.create', 'ثبت درخواست انتقال مالکیت', 'جواهرات — مالکیت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (113, 'jewelry.transfers.approve', 'تأیید انتقال مالکیت', 'جواهرات — مالکیت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (114, 'jewelry.transfers.reject', 'رد انتقال مالکیت', 'جواهرات — مالکیت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (115, 'jewelry.transfers.cancel', 'لغو انتقال مالکیت', 'جواهرات — مالکیت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (116, 'jewelry.transfers.delete', 'حذف درخواست انتقال (فقط رد/لغو شده)', 'جواهرات — مالکیت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (117, 'dashboard.view', 'مشاهده داشبورد مدیریت', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (118, 'settings.view', 'مشاهده تنظیمات', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (119, 'settings.update', 'ویرایش تنظیمات اصلی', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (120, 'users.view', 'مشاهده کاربران', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (121, 'users.create', 'ایجاد کاربر', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (122, 'users.update', 'ویرایش کاربران', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (123, 'users.delete', 'حذف کاربران', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (124, 'roles.view', 'مشاهده نقش‌ها', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (125, 'roles.create', 'ایجاد نقش', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (126, 'roles.update', 'ویرایش نقش', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (127, 'roles.delete', 'حذف نقش', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (128, 'roles.assign', 'انتساب نقش به کاربران', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (129, 'permissions.view', 'مشاهده فهرست مجوزها', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (130, 'permissions.create', 'ایجاد مجوز جدید', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (131, 'permissions.delete', 'حذف مجوز', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (132, 'audit_logs.view', 'مشاهده گزارش‌های امنیتی و Audit Log', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (133, 'security.reports.view', 'مشاهده گزارش‌های مدیریتی و امنیتی', 'سیستم و دسترسی‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (134, 'orders.view', 'مشاهده سفارش‌ها', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (135, 'orders.update', 'ویرایش سفارش‌ها', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (136, 'orders.update_status', 'تغییر وضعیت سفارش', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (137, 'orders.delete', 'حذف سفارش', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (138, 'orders.invoice', 'دانلود فاکتور', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (139, 'sales.reports.view', 'مشاهده گزارش‌های فروش', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (140, 'sellers.view', 'مشاهده فروشندگان', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (141, 'sellers.approve', 'تأیید / رد فروشندگان', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (142, 'coupons.manage', 'مدیریت کدهای تخفیف', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (143, 'withdraw_requests.view', 'مشاهده درخواست‌های تسویه', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (144, 'withdraw_requests.approve', 'تأیید درخواست تسویه', 'فروشگاه — سفارش‌ها', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (145, 'products.view', 'مشاهده محصولات', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (146, 'products.create', 'ایجاد محصول', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (147, 'products.update', 'ویرایش محصول', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (148, 'products.delete', 'حذف محصول', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (149, 'products.publish', 'انتشار / غیرفعال‌سازی محصول', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (150, 'categories.view', 'مشاهده دسته‌بندی‌ها', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (151, 'categories.manage', 'مدیریت دسته‌بندی‌ها', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (152, 'brands.view', 'مشاهده برندها', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (153, 'brands.manage', 'مدیریت برندها', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (154, 'stock.view', 'مشاهده موجودی', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (155, 'stock.update', 'به‌روزرسانی موجودی', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (156, 'products.images.manage', 'مدیریت تصاویر محصولات', 'فروشگاه — محصولات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (157, 'pages.manage', 'مدیریت صفحات', 'محتوا و ظاهر سایت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (158, 'sliders.manage', 'مدیریت اسلایدرها', 'محتوا و ظاهر سایت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (159, 'banners.manage', 'مدیریت بنرها', 'محتوا و ظاهر سایت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (160, 'policies.manage', 'مدیریت قوانین و مقررات', 'محتوا و ظاهر سایت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (161, 'seo.manage', 'مدیریت تنظیمات SEO', 'محتوا و ظاهر سایت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (162, 'languages.manage', 'مدیریت زبان‌ها', 'محتوا و ظاهر سایت', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (163, 'articles.view', 'مشاهده همه مقالات', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (164, 'articles.view_own', 'مشاهده مقالات خود', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (165, 'articles.create', 'ایجاد مقاله', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (166, 'articles.update', 'ویرایش مقاله', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (167, 'articles.update_any', 'ویرایش مقاله‌های سایر نویسندگان', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (168, 'articles.submit', 'ارسال مقاله برای بررسی', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (169, 'articles.publish', 'انتشار / لغو انتشار مقاله', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (170, 'articles.delete', 'حذف مقاله', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (171, 'articles.categories.manage', 'مدیریت دسته‌بندی مقاله‌ها', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `permissions` VALUES (172, 'articles.images.manage', 'مدیریت تصاویر مقاله', 'مقالات', '', '2026-12-20 23:38:24', '2026-12-20 23:38:24');

-- ----------------------------
-- Table structure for pickup_points
-- ----------------------------
DROP TABLE IF EXISTS `pickup_points`;
CREATE TABLE `pickup_points`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `staff_id` int UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pick_up_status` tinyint NULL DEFAULT NULL,
  `cash_on_pickup_status` tinyint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pickup_points
-- ----------------------------

-- ----------------------------
-- Table structure for policies
-- ----------------------------
DROP TABLE IF EXISTS `policies`;
CREATE TABLE `policies`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of policies
-- ----------------------------

-- ----------------------------
-- Table structure for product_stocks
-- ----------------------------
DROP TABLE IF EXISTS `product_stocks`;
CREATE TABLE `product_stocks`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` int UNSIGNED NOT NULL,
  `variant` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sku` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `price` double(20, 2) NOT NULL DEFAULT 0.00,
  `qty` int NOT NULL DEFAULT 0,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3413 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of product_stocks
-- ----------------------------
INSERT INTO `product_stocks` VALUES (3401, 3411, NULL, 'DYR-WOMENS-CROSSBODY', 1850000.00, 6, 'frontend/images/demo/category-womens-bag.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3402, 3412, NULL, 'DYR-CLASSIC-HANDBAG', 2250000.00, 4, 'frontend/images/demo/category-womens-bag.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3403, 3413, NULL, 'DYR-EVENING-BAG', 1450000.00, 3, 'frontend/images/demo/category-womens-bag.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3404, 3414, NULL, 'DYR-ZIP-WALLET', 690000.00, 8, 'frontend/images/demo/category-wallet.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3405, 3415, NULL, 'DYR-COMPACT-WALLET', 520000.00, 9, 'frontend/images/demo/category-wallet.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3406, 3416, NULL, 'DYR-CARD-HOLDER', 350000.00, 12, 'frontend/images/demo/category-wallet.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3407, 3417, NULL, 'DYR-EVERYDAY-BACKPACK', 1680000.00, 5, 'frontend/images/demo/category-backpack.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3408, 3418, NULL, 'DYR-TRAVEL-BACKPACK', 2480000.00, 3, 'frontend/images/demo/category-backpack.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3409, 3419, NULL, 'DYR-CITY-BACKPACK', 1950000.00, 4, 'frontend/images/demo/category-backpack.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3410, 3420, NULL, 'DYR-ADJUSTABLE-STRAP', 280000.00, 10, 'frontend/images/demo/category-accessories.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3411, 3421, NULL, 'DYR-BAG-CHAIN', 320000.00, 7, 'frontend/images/demo/category-accessories.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `product_stocks` VALUES (3412, 3422, NULL, 'DYR-BAG-CHARM', 190000.00, 15, 'frontend/images/demo/category-accessories.svg', '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `added_by` varchar(6) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'admin',
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `subcategory_id` int NOT NULL,
  `subsubcategory_id` int NULL DEFAULT NULL,
  `brand_id` int NULL DEFAULT NULL,
  `photos` varchar(2000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `thumbnail_img` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `featured_img` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `flash_deal_img` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `video_provider` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `video_link` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `tags` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `description` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `unit_price` double(12, 0) NOT NULL,
  `purchase_price` double(12, 0) NOT NULL,
  `variant_product` int NOT NULL DEFAULT 0,
  `attributes` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '[]',
  `choice_options` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `colors` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `variations` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `todays_deal` int NOT NULL DEFAULT 0,
  `published` int NOT NULL DEFAULT 1,
  `featured` int NOT NULL DEFAULT 0,
  `current_stock` int NOT NULL DEFAULT 0,
  `unit` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `discount` double(8, 2) NULL DEFAULT NULL,
  `discount_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `tax` double(8, 2) NULL DEFAULT NULL,
  `tax_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `shipping_type` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'flat_rate',
  `shipping_cost` double(8, 2) NULL DEFAULT 0.00,
  `num_of_sale` int NOT NULL DEFAULT 0,
  `meta_title` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `meta_description` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `meta_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `pdf` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `slug` mediumtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `rating` double(8, 2) NOT NULL DEFAULT 0.00,
  `barcode` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `digital` int NOT NULL DEFAULT 0,
  `file_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `file_path` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3423 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES (3411, 'دمو | کیف دوشی چرمی روزمره', 'admin', 253, 94, 1177, 284, 20, '[\"frontend\\/images\\/demo\\/category-womens-bag.svg\"]', 'frontend/images/demo/category-womens-bag.svg', 'frontend/images/demo/category-womens-bag.svg', 'frontend/images/demo/category-womens-bag.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 1850000, 1202500, 0, '[]', '[]', '[]', '[]', 0, 1, 1, 6, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کیف دوشی چرمی روزمره | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-womens-bag.svg', NULL, 'diyar-demo-womens-crossbody', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3412, 'دمو | کیف دستی کلاسیک', 'admin', 253, 94, 1177, 285, 21, '[\"frontend\\/images\\/demo\\/category-womens-bag.svg\"]', 'frontend/images/demo/category-womens-bag.svg', 'frontend/images/demo/category-womens-bag.svg', 'frontend/images/demo/category-womens-bag.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 2250000, 1462500, 0, '[]', '[]', '[]', '[]', 0, 1, 1, 4, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کیف دستی کلاسیک | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-womens-bag.svg', NULL, 'diyar-demo-classic-handbag', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3413, 'دمو | کیف کوچک مجلسی', 'admin', 253, 94, 1178, 286, 21, '[\"frontend\\/images\\/demo\\/category-womens-bag.svg\"]', 'frontend/images/demo/category-womens-bag.svg', 'frontend/images/demo/category-womens-bag.svg', 'frontend/images/demo/category-womens-bag.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 1450000, 942500, 0, '[]', '[]', '[]', '[]', 0, 1, 1, 3, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کیف کوچک مجلسی | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-womens-bag.svg', NULL, 'diyar-demo-evening-bag', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3414, 'دمو | کیف پول زیپی زنانه', 'admin', 253, 95, 1179, 287, 21, '[\"frontend\\/images\\/demo\\/category-wallet.svg\"]', 'frontend/images/demo/category-wallet.svg', 'frontend/images/demo/category-wallet.svg', 'frontend/images/demo/category-wallet.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 690000, 448500, 0, '[]', '[]', '[]', '[]', 0, 1, 1, 8, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کیف پول زیپی زنانه | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-wallet.svg', NULL, 'diyar-demo-zip-wallet', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3415, 'دمو | کیف پول جمع‌وجور', 'admin', 253, 95, 1179, 287, 20, '[\"frontend\\/images\\/demo\\/category-wallet.svg\"]', 'frontend/images/demo/category-wallet.svg', 'frontend/images/demo/category-wallet.svg', 'frontend/images/demo/category-wallet.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 520000, 338000, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 9, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کیف پول جمع‌وجور | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-wallet.svg', NULL, 'diyar-demo-compact-wallet', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3416, 'دمو | جاکارتی مینیمال', 'admin', 253, 95, 1180, 288, 20, '[\"frontend\\/images\\/demo\\/category-wallet.svg\"]', 'frontend/images/demo/category-wallet.svg', 'frontend/images/demo/category-wallet.svg', 'frontend/images/demo/category-wallet.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 350000, 227500, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 12, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | جاکارتی مینیمال | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-wallet.svg', NULL, 'diyar-demo-card-holder', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3417, 'دمو | کوله‌پشتی سبک روزمره', 'admin', 253, 96, 1181, 289, 20, '[\"frontend\\/images\\/demo\\/category-backpack.svg\"]', 'frontend/images/demo/category-backpack.svg', 'frontend/images/demo/category-backpack.svg', 'frontend/images/demo/category-backpack.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 1680000, 1092000, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 5, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کوله‌پشتی سبک روزمره | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-backpack.svg', NULL, 'diyar-demo-everyday-backpack', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3418, 'دمو | کوله‌پشتی جادار سفر', 'admin', 253, 96, 1182, 290, 22, '[\"frontend\\/images\\/demo\\/category-backpack.svg\"]', 'frontend/images/demo/category-backpack.svg', 'frontend/images/demo/category-backpack.svg', 'frontend/images/demo/category-backpack.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 2480000, 1612000, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 3, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کوله‌پشتی جادار سفر | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-backpack.svg', NULL, 'diyar-demo-travel-backpack', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3419, 'دمو | کوله‌پشتی شهری', 'admin', 253, 96, 1181, 289, 22, '[\"frontend\\/images\\/demo\\/category-backpack.svg\"]', 'frontend/images/demo/category-backpack.svg', 'frontend/images/demo/category-backpack.svg', 'frontend/images/demo/category-backpack.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 1950000, 1267500, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 4, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | کوله‌پشتی شهری | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-backpack.svg', NULL, 'diyar-demo-city-backpack', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3420, 'دمو | بند دوشی قابل تنظیم', 'admin', 253, 97, 1183, 291, 23, '[\"frontend\\/images\\/demo\\/category-accessories.svg\"]', 'frontend/images/demo/category-accessories.svg', 'frontend/images/demo/category-accessories.svg', 'frontend/images/demo/category-accessories.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 280000, 182000, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 10, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | بند دوشی قابل تنظیم | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-accessories.svg', NULL, 'diyar-demo-adjustable-strap', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3421, 'دمو | زنجیر تزئینی کیف', 'admin', 253, 97, 1183, 291, 23, '[\"frontend\\/images\\/demo\\/category-accessories.svg\"]', 'frontend/images/demo/category-accessories.svg', 'frontend/images/demo/category-accessories.svg', 'frontend/images/demo/category-accessories.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 320000, 208000, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 7, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | زنجیر تزئینی کیف | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-accessories.svg', NULL, 'diyar-demo-bag-chain', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `products` VALUES (3422, 'دمو | آویز و جاکلیدی کیف', 'admin', 253, 97, 1184, 292, 23, '[\"frontend\\/images\\/demo\\/category-accessories.svg\"]', 'frontend/images/demo/category-accessories.svg', 'frontend/images/demo/category-accessories.svg', 'frontend/images/demo/category-accessories.svg', NULL, NULL, 'دمو, کیف, اکسسوری, گالری کیف دیار', 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.', 190000, 123500, 0, '[]', '[]', '[]', '[]', 0, 1, 0, 15, 'عدد', 0.00, 'amount', 0.00, 'percent', 'flat_rate', 0.00, 0, 'دمو | آویز و جاکلیدی کیف | گالری کیف دیار', 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.', 'frontend/images/demo/category-accessories.svg', NULL, 'diyar-demo-bag-charm', 0.00, NULL, 0, NULL, NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for repair_order_status_logs
-- ----------------------------
DROP TABLE IF EXISTS `repair_order_status_logs`;
CREATE TABLE `repair_order_status_logs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `repair_order_id` int UNSIGNED NOT NULL,
  `old_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `new_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `changed_by` int UNSIGNED NULL DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `repair_order_status_logs_order_index`(`repair_order_id` ASC) USING BTREE,
  INDEX `repair_order_status_logs_user_index`(`changed_by` ASC) USING BTREE,
  INDEX `repair_order_status_logs_created_index`(`created_at` ASC) USING BTREE,
  CONSTRAINT `repair_order_status_logs_order_foreign` FOREIGN KEY (`repair_order_id`) REFERENCES `repair_orders` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `repair_order_status_logs_user_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of repair_order_status_logs
-- ----------------------------

-- ----------------------------
-- Table structure for repair_orders
-- ----------------------------
DROP TABLE IF EXISTS `repair_orders`;
CREATE TABLE `repair_orders`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `jewelry_certificate_id` int UNSIGNED NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `repair_type` enum('cleaning','restoration','resizing','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `location` enum('workshop','customer') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'workshop',
  `scheduled_date` date NULL DEFAULT NULL,
  `estimated_delivery_date` date NULL DEFAULT NULL,
  `estimated_cost` decimal(15, 2) NULL DEFAULT NULL,
  `final_cost` decimal(15, 2) NULL DEFAULT NULL,
  `assigned_to` int UNSIGNED NULL DEFAULT NULL,
  `priority` enum('normal','urgent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'normal',
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` enum('pending','in_progress','completed','delivered','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending',
  `completion_date` date NULL DEFAULT NULL,
  `delivery_date` date NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `cancelled_by` int UNSIGNED NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `repair_orders_order_number_unique`(`order_number` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of repair_orders
-- ----------------------------

-- ----------------------------
-- Table structure for repair_status_histories
-- ----------------------------
DROP TABLE IF EXISTS `repair_status_histories`;
CREATE TABLE `repair_status_histories`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `repair_order_id` bigint UNSIGNED NOT NULL,
  `status` enum('pending','in_progress','completed','delivered','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `updated_by` bigint UNSIGNED NULL DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of repair_status_histories
-- ----------------------------

-- ----------------------------
-- Table structure for repair_technicians
-- ----------------------------
DROP TABLE IF EXISTS `repair_technicians`;
CREATE TABLE `repair_technicians`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `specialty` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `experience_years` int NULL DEFAULT NULL,
  `certificate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `repair_technicians_user_id_unique`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of repair_technicians
-- ----------------------------

-- ----------------------------
-- Table structure for reviews
-- ----------------------------
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `rating` int NOT NULL DEFAULT 0,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` int NOT NULL DEFAULT 1,
  `viewed` tinyint NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of reviews
-- ----------------------------

-- ----------------------------
-- Table structure for role_user
-- ----------------------------
DROP TABLE IF EXISTS `role_user`;
CREATE TABLE `role_user`  (
  `user_id` int UNSIGNED NOT NULL,
  `role_id` int UNSIGNED NOT NULL,
  `assigned_by` int UNSIGNED NULL DEFAULT NULL,
  `assigned_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE,
  INDEX `role_user_user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `role_user_role_id_index`(`role_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of role_user
-- ----------------------------

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `permissions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `level` smallint UNSIGNED NOT NULL DEFAULT 0,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `roles_slug_unique`(`slug` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES (7, 'مدیر کل سیستم', 'super_admin', '[]', 'دسترسی کامل به تمام بخش‌های سیستم. تنها نقش مجاز به مدیریت نقش‌ها و مجوزها.', 100, 1, 1, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `roles` VALUES (8, 'مدیر فروشگاه', 'store_manager', '[]', 'مدیریت محصولات، دسته‌بندی‌ها، سفارش‌ها، فروشندگان و تنظیمات فروشگاه.', 60, 1, 1, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `roles` VALUES (9, 'مدیر مالکیت', 'ownership_manager', '[]', 'مدیریت شناسنامه‌ها، مالکان، انتقال مالکیت و گزارش‌های مالکیت.', 50, 1, 1, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `roles` VALUES (10, 'تکنسین تعمیرات', 'repair_technician', '[]', 'مشاهده و به‌روزرسانی سفارش‌های تعمیر و ثبتگزارش پیشرفت کار.', 40, 1, 1, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `roles` VALUES (11, 'مدیر محتوا', 'content_manager', '[]', 'ایجاد، ویرایش و انتشار مقالات و محتوای آموزشی.', 30, 1, 1, '2026-12-20 23:38:24', '2026-12-20 23:38:24');
INSERT INTO `roles` VALUES (12, 'کاربر عادی', 'customer', '[]', 'کاربر فروشگاه. دسترسی به سفارش‌های خود، جواهرات خود و درخواست انتقال مالکیت.', 10, 1, 1, '2026-12-20 23:38:24', '2026-12-20 23:38:24');

-- ----------------------------
-- Table structure for searches
-- ----------------------------
DROP TABLE IF EXISTS `searches`;
CREATE TABLE `searches`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `query` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `count` int NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 510 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of searches
-- ----------------------------
INSERT INTO `searches` VALUES (508, 'اکسسوری', 1, '2026-12-20 23:46:39', '2026-12-20 23:46:39');
INSERT INTO `searches` VALUES (509, 'کیف', 1, '2026-12-21 04:06:16', '2026-12-21 04:06:16');

-- ----------------------------
-- Table structure for seller_payments
-- ----------------------------
DROP TABLE IF EXISTS `seller_payments`;
CREATE TABLE `seller_payments`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `seller_id` int UNSIGNED NULL DEFAULT NULL,
  `amount` double(8, 2) NOT NULL DEFAULT 0.00,
  `payment_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payment_method` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `txn_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `seller_payments_seller_id_index`(`seller_id` ASC) USING BTREE,
  INDEX `seller_payments_created_at_index`(`created_at` ASC) USING BTREE,
  CONSTRAINT `seller_payments_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of seller_payments
-- ----------------------------

-- ----------------------------
-- Table structure for seller_withdraw_requests
-- ----------------------------
DROP TABLE IF EXISTS `seller_withdraw_requests`;
CREATE TABLE `seller_withdraw_requests`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NULL DEFAULT NULL,
  `amount` double(8, 2) NULL DEFAULT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` tinyint NULL DEFAULT NULL,
  `viewed` tinyint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `seller_withdraw_requests_user_id_index`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of seller_withdraw_requests
-- ----------------------------

-- ----------------------------
-- Table structure for sellers
-- ----------------------------
DROP TABLE IF EXISTS `sellers`;
CREATE TABLE `sellers`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `verification_status` tinyint(1) NOT NULL DEFAULT 0,
  `verification_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `cash_on_delivery_status` tinyint(1) NOT NULL DEFAULT 0,
  `sslcommerz_status` tinyint(1) NOT NULL DEFAULT 0,
  `stripe_status` tinyint(1) NOT NULL DEFAULT 0,
  `paypal_client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `paypal_client_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ssl_store_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ssl_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `stripe_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `stripe_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `instamojo_status` tinyint(1) NOT NULL DEFAULT 0,
  `instamojo_api_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `instamojo_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `razorpay_status` tinyint(1) NOT NULL DEFAULT 0,
  `razorpay_api_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `razorpay_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `paypal_status` tinyint(1) NOT NULL DEFAULT 0,
  `admin_to_pay` double(20, 2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sellers
-- ----------------------------

-- ----------------------------
-- Table structure for seo_settings
-- ----------------------------
DROP TABLE IF EXISTS `seo_settings`;
CREATE TABLE `seo_settings`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `meta_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `og_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `og_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `og_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `twitter_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `twitter_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `twitter_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `keyword` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `author` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `revisit` int UNSIGNED NOT NULL DEFAULT 7,
  `sitemap_link` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of seo_settings
-- ----------------------------
INSERT INTO `seo_settings` VALUES (2, 'گالری کیف دیار | کیف و اکسسوری', 'فروشگاه نمونهٔ گالری کیف دیار؛ کیف زنانه، کیف پول، کوله‌پشتی و اکسسوری.', 'گالری کیف دیار, کیف زنانه, کیف پول, کوله‌پشتی, اکسسوری کیف', 'گالری کیف دیار', 'فروشگاه نمونهٔ کیف و اکسسوری گالری کیف دیار.', NULL, 'گالری کیف دیار', 'فروشگاه نمونهٔ کیف و اکسسوری گالری کیف دیار.', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49', 'کیف زنانه, کیف پول, کوله‌پشتی, اکسسوری کیف', 'گالری کیف دیار', 7, NULL, 'فروشگاه نمونهٔ گالری کیف دیار.');

-- ----------------------------
-- Table structure for shops
-- ----------------------------
DROP TABLE IF EXISTS `shops`;
CREATE TABLE `shops`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sliders` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `facebook` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `google` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `twitter` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `youtube` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `instagram` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `meta_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `delivery_pickup_latitude` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `delivery_pickup_longitude` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shops_slug_unique`(`slug` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shops
-- ----------------------------

-- ----------------------------
-- Table structure for sliders
-- ----------------------------
DROP TABLE IF EXISTS `sliders`;
CREATE TABLE `sliders`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `photo` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `published` int NOT NULL DEFAULT 1,
  `link` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 62 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sliders
-- ----------------------------
INSERT INTO `sliders` VALUES (41, 'uploads/sliders/B9cIj98hvEETUDoZU5dIGqMI4qYWFvSH6TYLeRGb.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (42, 'uploads/sliders/0lCta2JGbMIm9ETLwTpjaO2po9z9b0AaIjTm1SvC.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (43, 'uploads/sliders/b5plSRgk2Q8R3SplcvfcDrnC7ioXX0ubq6zrQEp9.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (44, 'uploads/sliders/bXXoY0a93OdlQZkPQDNfQ1NHl6YxVlUq9XovkMXo.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (45, 'uploads/sliders/y0P4P4Tb6ie5SgDfI9fF5Vl6C5FNDlIann326XkY.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (46, 'uploads/sliders/OizXh7dQiGU65NTa3nwFKMOTwO2TGRjcNluLRhld.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (47, 'uploads/sliders/Q1mJJI3gSQapELO0ZSCv4hN3zeoJ2O2TVjaDyXKu.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (48, 'uploads/sliders/7D1nH4yb1CGqO8l2xExb1bIV8PJcnpdvVgIsrpAM.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (49, 'uploads/sliders/AEOoAHGOdaPd8g3IzoXsKTyStNGZEZNVCEhcZL7a.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');
INSERT INTO `sliders` VALUES (50, 'uploads/sliders/MaDZ2K5DzWVr4r51x8AiGktoF39QvQzgd1Z2WTRO.jpg', 1, '#', '2026-12-21 00:52:54', '2026-12-21 00:52:54');

-- ----------------------------
-- Table structure for staff
-- ----------------------------
DROP TABLE IF EXISTS `staff`;
CREATE TABLE `staff`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `role_id` int UNSIGNED NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of staff
-- ----------------------------

-- ----------------------------
-- Table structure for sub_categories
-- ----------------------------
DROP TABLE IF EXISTS `sub_categories`;
CREATE TABLE `sub_categories`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `category_id` int NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_category_id`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1196 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sub_categories
-- ----------------------------
INSERT INTO `sub_categories` VALUES (1177, 'کیف دوشی و دستی', 94, 'diyar-crossbody-handbags', 'کیف دوشی و دستی | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1178, 'کیف مجلسی', 94, 'diyar-evening-bags', 'کیف مجلسی | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1179, 'کیف پول زنانه', 95, 'diyar-womens-wallets', 'کیف پول زنانه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1180, 'کیف کارت', 95, 'diyar-card-holders', 'کیف کارت | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1181, 'کوله روزمره', 96, 'diyar-everyday-backpacks', 'کوله روزمره | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1182, 'کوله سفر', 96, 'diyar-travel-backpacks', 'کوله سفر | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1183, 'بند و زنجیر کیف', 97, 'diyar-bag-straps', 'بند و زنجیر کیف | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_categories` VALUES (1184, 'آویز و جاکلیدی', 97, 'diyar-charms-keychains', 'آویز و جاکلیدی | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for sub_sub_categories
-- ----------------------------
DROP TABLE IF EXISTS `sub_sub_categories`;
CREATE TABLE `sub_sub_categories`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `sub_category_id` int NOT NULL,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_sub_category_id`(`sub_category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 302 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sub_sub_categories
-- ----------------------------
INSERT INTO `sub_sub_categories` VALUES (284, 1177, 'کیف دوشی نمونه', 'diyar-crossbody-handbags-1', 'کیف دوشی نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (285, 1177, 'کیف دستی نمونه', 'diyar-crossbody-handbags-2', 'کیف دستی نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (286, 1178, 'کیف کوچک نمونه', 'diyar-evening-bags-1', 'کیف کوچک نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (287, 1179, 'کیف پول زیپی نمونه', 'diyar-womens-wallets-1', 'کیف پول زیپی نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (288, 1180, 'جاکارتی نمونه', 'diyar-card-holders-1', 'جاکارتی نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (289, 1181, 'کوله سبک نمونه', 'diyar-everyday-backpacks-1', 'کوله سبک نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (290, 1182, 'کوله جادار نمونه', 'diyar-travel-backpacks-1', 'کوله جادار نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (291, 1183, 'بند دوشی نمونه', 'diyar-bag-straps-1', 'بند دوشی نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');
INSERT INTO `sub_sub_categories` VALUES (292, 1184, 'آویز کیف نمونه', 'diyar-charms-keychains-1', 'آویز کیف نمونه | گالری کیف دیار', NULL, '2026-12-20 23:38:49', '2026-12-20 23:38:49');

-- ----------------------------
-- Table structure for subscribers
-- ----------------------------
DROP TABLE IF EXISTS `subscribers`;
CREATE TABLE `subscribers`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `subscribers_email_unique`(`email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of subscribers
-- ----------------------------

-- ----------------------------
-- Table structure for ticket_replies
-- ----------------------------
DROP TABLE IF EXISTS `ticket_replies`;
CREATE TABLE `ticket_replies`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `files` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `viewed` tinyint NOT NULL DEFAULT 0,
  `client_viewed` tinyint NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ticket_replies
-- ----------------------------

-- ----------------------------
-- Table structure for tickets
-- ----------------------------
DROP TABLE IF EXISTS `tickets`;
CREATE TABLE `tickets`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `order_id` int NULL DEFAULT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `files` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `viewed` tinyint NOT NULL DEFAULT 0,
  `status` tinyint NOT NULL DEFAULT 0,
  `client_viewed` tinyint NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `tickets_code_unique`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tickets
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `referred_by` int NULL DEFAULT NULL,
  `provider_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `user_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'customer',
  `name` varchar(191) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `role` enum('admin','technician','customer') CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT 'customer',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `avatar` varchar(256) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `avatar_original` varchar(256) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `address` varchar(300) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `country` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `city` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `postal_code` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `phone_verified_at` timestamp NULL DEFAULT NULL,
  `verification_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `balance` double(8, 2) NOT NULL DEFAULT 0.00,
  `referral_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `customer_package_id` int NULL DEFAULT NULL,
  `remaining_uploads` int NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_email_unique`(`email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 253 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, NULL, NULL, 'admin', 'مدیر سیستم', 'admin@example.com', 'admin', NULL, '$2y$10$vyiEytr3RPcwh.VE/DrqQOcHwi9lJr/0wc0eoIowXfDgPxkMZdYCG', 'Qcjd3r7ARzv7CxPn21jWGU0xoTZN4DuKM4AE4F6J6MI7pFeQrKracheqBsBZ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0, '2026-08-22 21:38:12', '2026-08-22 21:38:12');
INSERT INTO `users` VALUES (2, NULL, NULL, 'customer', 'تکنسین نمونه', 'tech@example.com', 'technician', NULL, '$2y$10$vyiEytr3RPcwh.VE/DrqQOcHwi9lJr/0wc0eoIowXfDgPxkMZdYCG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0, '2026-08-22 21:38:12', '2026-08-22 21:38:12');
INSERT INTO `users` VALUES (3, NULL, NULL, 'seller', 'مشتری نمونه', 'customer@example.com', 'customer', '2026-10-17 00:10:43', '$2y$10$vyiEytr3RPcwh.VE/DrqQOcHwi9lJr/0wc0eoIowXfDgPxkMZdYCG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0, '2026-08-22 21:38:12', '2026-10-17 00:10:43');
INSERT INTO `users` VALUES (4, NULL, NULL, 'admin', 'مدیریت دریکانا', 'admin@drikana.com', 'admin', '2026-09-07 03:55:52', '$2y$10$vyiEytr3RPcwh.VE/DrqQOcHwi9lJr/0wc0eoIowXfDgPxkMZdYCG', NULL, NULL, NULL, 'تهران، بازار بزرگ طلا و جواهر', NULL, 'تهران', NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-07 03:55:52', '2026-09-07 03:55:52');
INSERT INTO `users` VALUES (5, NULL, NULL, 'customer', 'Admin User', 'admin_test@example.com', 'customer', NULL, '$2y$10$vyiEytr3RPcwh.VE/DrqQOcHwi9lJr/0wc0eoIowXfDgPxkMZdYCG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:37:31', '2026-09-19 19:37:31');
INSERT INTO `users` VALUES (6, NULL, NULL, 'customer', 'Real Customer', 'customer_test@example.com', 'customer', NULL, '$2y$04$LqZpi26nc679Us7UCGbZMum/kUv4yigtfw7qhA0emCgyhoqe9d0rC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:37:31', '2026-09-19 19:37:31');
INSERT INTO `users` VALUES (8, NULL, NULL, 'customer', 'Admin User', 'admin_6aaee4caccdb01.76279149@example.com', 'customer', NULL, '$2y$04$McwewwgO3uYOGC/nGAp1o.Oo08D6T1BZAClHIIrCvTeC9fwMum8Pi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:38:50', '2026-09-19 19:38:50');
INSERT INTO `users` VALUES (9, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaee4cad13c93.78306226@example.com', 'customer', NULL, '$2y$04$FW0ll10uJv5Z8LaXDnEAfORifQOewyIHEJ87b9WVvm6UZPMm51i8O', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:38:50', '2026-09-19 19:38:50');
INSERT INTO `users` VALUES (10, NULL, NULL, 'admin', 'Admin User', 'admin_6aaee4fa3a4e93.14401188@example.com', 'customer', '2026-09-19 19:39:38', '$2y$04$Z6MMh6ZScFzg3ma7.7BJxuXWKcik9YZukRKAyKHLCxyUx8Ym5gt/a', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:39:38', '2026-09-19 19:39:38');
INSERT INTO `users` VALUES (11, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaee4fa3f4e79.56089932@example.com', 'customer', '2026-09-19 19:39:38', '$2y$04$wLLxtTr9c1/uyzKw/ItEv.5uOOF4wWgTFM4mmyQX9U6ldlruifHVO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:39:38', '2026-09-19 19:39:38');
INSERT INTO `users` VALUES (12, NULL, NULL, 'admin', 'Admin User', 'admin_6aaee518381ac6.77838445@example.com', 'customer', '2026-09-19 19:40:08', '$2y$04$WXLTNfH0LAt/VHqpkJyCwOfPkgtJJzhH2Qs6r0lKs6wjb6aojHGra', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:40:08', '2026-09-19 19:40:08');
INSERT INTO `users` VALUES (13, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaee5183fbaf8.64798330@example.com', 'customer', '2026-09-19 19:40:08', '$2y$04$SYFJuTKhm7ncU9E0LgdcYOe3UsZDMBPqNJl2/xtHv9nRiw/4l4bQq', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 19:40:08', '2026-09-19 19:40:08');
INSERT INTO `users` VALUES (14, NULL, NULL, 'admin', 'Admin User', 'admin_6aaeefab1595d8.61502046@example.com', 'customer', '2026-09-19 20:25:15', '$2y$04$VNFmm1qp0mbwFYnlPADFDOiYr8DpOriqLFN8EZn1tSxejyWB6YglK', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:25:15', '2026-09-19 20:25:15');
INSERT INTO `users` VALUES (15, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaeefab1b7157.93291085@example.com', 'customer', '2026-09-19 20:25:15', '$2y$04$1sVSZEIrhDEIRaGMIlLF6.fxHiPkXXEtQpvLHOIUwcdaHqm50wJNy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:25:15', '2026-09-19 20:25:15');
INSERT INTO `users` VALUES (16, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef00c344290.11041934@example.com', 'customer', '2026-09-19 20:26:52', '$2y$04$FeLVMVCurrRwIcyCtaOWT.3mDrbrG3xiydoCQcFgTtOEp/bHKgz6G', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:26:52', '2026-09-19 20:26:52');
INSERT INTO `users` VALUES (17, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef00c39f293.15492025@example.com', 'customer', '2026-09-19 20:26:52', '$2y$04$wucyPocXxsmbOAruBsvKuOwjna.BvrdZ88VDk52Y7YiSLIZcN3rUq', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:26:52', '2026-09-19 20:26:52');
INSERT INTO `users` VALUES (18, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef04f06a7e1.50909155@example.com', 'customer', '2026-09-19 20:27:59', '$2y$04$PhoJpwoDKHTXg0PaQ8daluotPYvgm02sL8/Gj9B9lvOoBAmH./L0i', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:27:59', '2026-09-19 20:27:59');
INSERT INTO `users` VALUES (19, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef04f0d6477.52488984@example.com', 'customer', '2026-09-19 20:27:59', '$2y$04$bnhl6wliqmYQMZwxvgMfp.nvKDYHA4qrjNWlBPeqYf0nl7H/MA2Di', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:27:59', '2026-09-19 20:27:59');
INSERT INTO `users` VALUES (20, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef0d0d156f4.37831272@example.com', 'customer', '2026-09-19 20:30:08', '$2y$04$QEQ5ED1M1njfmnADNDxBeu6lfQYG.9ekeg73u8McjigKRF6xEt3Ci', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:30:08', '2026-09-19 20:30:08');
INSERT INTO `users` VALUES (21, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef0d0d7ddc3.63094854@example.com', 'customer', '2026-09-19 20:30:08', '$2y$04$ZHRLAZ/L.T5aCNrY8rCAt.2FMmfC5jttu0DRUb58iQclKyXvoek/a', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:30:08', '2026-09-19 20:30:08');
INSERT INTO `users` VALUES (22, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef1324f7c03.00914211@example.com', 'customer', '2026-09-19 20:31:46', '$2y$04$fWGZuHF5kcmN4xwCxQGKB.71pXJwteWC.VHWISZWIr/1nkRtuczBS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:31:46', '2026-09-19 20:31:46');
INSERT INTO `users` VALUES (23, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef132570f82.66111328@example.com', 'customer', '2026-09-19 20:31:46', '$2y$04$3EVQZNIKOy3dpJeRb49Po..6/GuBdFkWJjl4PbZw/al/deISxtF2m', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:31:46', '2026-09-19 20:31:46');
INSERT INTO `users` VALUES (24, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef1a1aaaf89.56626197@example.com', 'customer', '2026-09-19 20:33:37', '$2y$04$d/8BX9ZQDTM3lM9KSQqSk.mGhFKhRQdhh.254s70xc9lB.ZdxRHWi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:33:37', '2026-09-19 20:33:37');
INSERT INTO `users` VALUES (25, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef1a1b26a72.97511427@example.com', 'customer', '2026-09-19 20:33:37', '$2y$04$SZjxPr4wAiJ82BfIUVoa.uqixGSz9wPIkURceLGGKqUwZCC245WIm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:33:37', '2026-09-19 20:33:37');
INSERT INTO `users` VALUES (26, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef1fda391e6.40486787@example.com', 'customer', '2026-09-19 20:35:09', '$2y$04$4xfJUH4cX7jJPUg6j1JtD.PuI.QdAwyCinoGd11fPPs8wpaRGmq4K', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:35:09', '2026-09-19 20:35:09');
INSERT INTO `users` VALUES (27, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef1fdad4b57.82918389@example.com', 'customer', '2026-09-19 20:35:09', '$2y$04$jHB7/jnpJ63XZmlNSa/YUO2S1Gs/71DZy.48NouRpDw0eQhGdjMde', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:35:09', '2026-09-19 20:35:09');
INSERT INTO `users` VALUES (28, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef44f2ccec6.82144253@example.com', 'customer', '2026-09-19 20:45:03', '$2y$04$5aSRzaqzqlBbL8ySa84O1.uowXam7K6HP3xzuKN7uyL4hmvwnwmES', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:45:03', '2026-09-19 20:45:03');
INSERT INTO `users` VALUES (29, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef44f3356d5.28601609@example.com', 'customer', '2026-09-19 20:45:03', '$2y$04$Bp5nmWvU2Ez6B01a02U.8e/cVf5U3jzqmfxgRPGmGd8pXEmV7lGd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:45:03', '2026-09-19 20:45:03');
INSERT INTO `users` VALUES (30, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef466563777.44369412@example.com', 'customer', '2026-09-19 20:45:26', '$2y$04$L96BmE/F7mTzdK4I4iFzFuVhGAEQVeQPN0xwzDDTaGj7lvti98LsW', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:45:26', '2026-09-19 20:45:26');
INSERT INTO `users` VALUES (31, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef46664bd37.83999234@example.com', 'customer', '2026-09-19 20:45:26', '$2y$04$0eHTs8Evd.8GmQYqKdssouqzxWw316wLa1MNtEd3Xz10HpJd5Obkq', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:45:26', '2026-09-19 20:45:26');
INSERT INTO `users` VALUES (32, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef58d9f36d4.01459264@example.com', 'customer', '2026-09-19 20:50:21', '$2y$04$7f3Hx/kW3od9bI7iYqgzKem22X4FhN.6BzQdeFxN1NdlR8OnmEvxm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:50:21', '2026-09-19 20:50:21');
INSERT INTO `users` VALUES (33, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef58da5bef8.39267416@example.com', 'customer', '2026-09-19 20:50:21', '$2y$04$fKDEuDksNr2AMeQRdGPfeu0yq10eIv8XByphCO4wyVZSiXOt/H1g6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:50:21', '2026-09-19 20:50:21');
INSERT INTO `users` VALUES (34, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef6e6209b11.33972775@example.com', 'customer', '2026-09-19 20:56:06', '$2y$04$uL3kO4NmhyoaRSstM4fj7eSFd6mPJ5GWlXchoub9r5m4lz5v1O5Xq', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:56:06', '2026-09-19 20:56:06');
INSERT INTO `users` VALUES (35, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef6e6272d47.51440072@example.com', 'customer', '2026-09-19 20:56:06', '$2y$04$MzsPv0FxDWMC8kOQTiB8O.oK9v8IoQNlqcTdqpYCw3BghnD8HOvQ2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:56:06', '2026-09-19 20:56:06');
INSERT INTO `users` VALUES (36, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef7c05480a4.18205672@example.com', 'customer', '2026-09-19 20:59:44', '$2y$04$93T/62iBLHXaOccY/fGmX.Yr2EKz6rs3DG8F3d8AmyZihxteBR0Hq', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:59:44', '2026-09-19 20:59:44');
INSERT INTO `users` VALUES (37, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef7c0622447.16555275@example.com', 'customer', '2026-09-19 20:59:44', '$2y$04$Ep4HoWTGyAAR4hIJzZlcPeGIugb4229/oNyVmqLVdtjCIesAw98/e', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 20:59:44', '2026-09-19 20:59:44');
INSERT INTO `users` VALUES (38, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef8422a2806.36511695@example.com', 'customer', '2026-09-19 21:01:54', '$2y$04$.FsgKCADY.3vwWaTtVBU4e1yoXPvF3DBlc2qAYMz1B/KQ88J7ZWgK', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:01:54', '2026-09-19 21:01:54');
INSERT INTO `users` VALUES (39, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef84230ed97.43236373@example.com', 'customer', '2026-09-19 21:01:54', '$2y$04$MRC6NOigpvarjL7ExNvI.uUTHYjuuptoMSkdoZOvRADngGAmai7Xu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:01:54', '2026-09-19 21:01:54');
INSERT INTO `users` VALUES (40, NULL, NULL, 'admin', 'Admin User', 'admin_6aaef8df64f567.95259718@example.com', 'customer', '2026-09-19 21:04:31', '$2y$04$nl6P4CTs.eEzv7rTfbZXq.rUZ8z8lMs4U1Vyg6eLC8cBMRDYYrb1i', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:04:31', '2026-09-19 21:04:31');
INSERT INTO `users` VALUES (41, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaef8df6e1261.56169580@example.com', 'customer', '2026-09-19 21:04:31', '$2y$04$j/aehyXZH7B5f451GEKU4.042bdVmVV1qZyYkEasOo26S5KLRZW7O', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:04:31', '2026-09-19 21:04:31');
INSERT INTO `users` VALUES (42, NULL, NULL, 'admin', 'Admin User', 'admin_6aaefa59cb78e3.16066279@example.com', 'customer', '2026-09-19 21:10:49', '$2y$04$hqcRaQyItPafOhcoYkctO.zzUVd7iPKsg2J6PGmfUJbCwUTQhjvIS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:10:49', '2026-09-19 21:10:49');
INSERT INTO `users` VALUES (43, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaefa59d1dde5.08106568@example.com', 'customer', '2026-09-19 21:10:49', '$2y$04$0ZwzYVGys8t4a1vWL7p97uZwdqLvcLn367TvAmv6J4ffMuCbrs9zG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:10:49', '2026-09-19 21:10:49');
INSERT INTO `users` VALUES (44, NULL, NULL, 'admin', 'Admin User', 'admin_6aaf027c5f5011.66543002@example.com', 'customer', '2026-09-19 21:45:32', '$2y$04$sI.HdvUIkkKrr6Ys6uBfZ.wC2FiCY19jPmM8WGZith89D/lZ1GjgC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:45:32', '2026-09-19 21:45:32');
INSERT INTO `users` VALUES (45, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaf027c655dd9.91136985@example.com', 'customer', '2026-09-19 21:45:32', '$2y$04$.pbBhddxjCXOKBrCLizZx.2iuZIzskgTlk2tAx58XseHQm2OmcE.y', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:45:32', '2026-09-19 21:45:32');
INSERT INTO `users` VALUES (46, NULL, NULL, 'admin', 'Admin User', 'admin_6aaf03059139d9.40715566@example.com', 'customer', '2026-09-19 21:47:49', '$2y$04$vZw2axCEBwKw0J4JVmx84eUluembbKuFOAM/c8QsyhC.QZMfnn.Y6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09120000000', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:47:49', '2026-09-19 21:47:49');
INSERT INTO `users` VALUES (47, NULL, NULL, 'customer', 'Real Customer', 'customer_6aaf03059847d4.27916327@example.com', 'customer', '2026-09-19 21:47:49', '$2y$04$OZgEIBkasSYS1JoRJutWmeyl.E9bypSeB0iDhlLJUMYV4btwcupb.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09121111111', NULL, NULL, 0.00, NULL, NULL, 0, '2026-09-19 21:47:49', '2026-09-19 21:47:49');
INSERT INTO `users` VALUES (179, NULL, NULL, 'customer', 'مریم سلطانی', NULL, 'customer', NULL, '$2y$10$/Onq9iAsE4zeV/RrZHt9rejUty0xESyjwbPMdWAwQWJkyuE5OZ0Aa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09184877610', NULL, '208360', 0.00, NULL, NULL, 0, '2026-10-18 19:12:39', '2026-10-18 19:13:05');
INSERT INTO `users` VALUES (180, NULL, NULL, 'customer', 'ریحانه احتشام', NULL, 'customer', NULL, '$2y$10$/SCk0/lQTZwY88SZ08rPvOiy1HS3JHwt7AD9G2HoLdLigrerpeTD6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09128613712', NULL, '414972', 0.00, NULL, NULL, 0, '2026-10-19 19:21:09', '2026-10-19 19:22:49');
INSERT INTO `users` VALUES (181, NULL, NULL, 'customer', 'ریحانه احتشام', NULL, 'customer', NULL, '$2y$10$gM0kyL9H.OU.9rV3tQkFYe1yY3ngn8p/AXv5My5KD41.030hCOMqm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '731919', 0.00, NULL, NULL, 0, '2026-10-19 19:27:13', '2026-10-19 19:43:12');
INSERT INTO `users` VALUES (182, NULL, NULL, 'customer', 'حانیه', NULL, 'customer', NULL, '$2y$10$RULArnkt2yk.BXeH9FA9CO/bxNDkT2Hkljv20RUtzITm8f4ua/7Um', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09198961106', NULL, '270825', 0.00, NULL, NULL, 0, '2026-10-19 23:16:41', '2026-10-19 23:17:24');
INSERT INTO `users` VALUES (194, NULL, NULL, 'customer', 'سمیرا', NULL, 'customer', NULL, '$2y$10$B4dMMwCs2DS.FunJVJc1IOT4r0s9QW2PZmpYmULHUpu3PYluzXKFm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09028337230', NULL, '717083', 0.00, NULL, NULL, 0, '2026-10-27 00:16:53', '2026-10-27 00:20:13');
INSERT INTO `users` VALUES (195, NULL, NULL, 'customer', 'مهدیه', NULL, 'customer', NULL, '$2y$10$achbRD1cbbBD3PWo5fa51uH6ZCmp6psIVNMDz9UPqr4O6yKEa5USS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09365927482', NULL, '741471', 0.00, NULL, NULL, 0, '2026-10-27 06:52:17', '2026-10-27 06:53:12');

-- ----------------------------
-- Table structure for wallets
-- ----------------------------
DROP TABLE IF EXISTS `wallets`;
CREATE TABLE `wallets`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `amount` double(20, 2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `payment_details` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wallets
-- ----------------------------

-- ----------------------------
-- Table structure for wishlists
-- ----------------------------
DROP TABLE IF EXISTS `wishlists`;
CREATE TABLE `wishlists`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wishlists
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
