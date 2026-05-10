CREATE TABLE `bang_tin` (
  `id` int(11) NOT NULL,
  `tieu_de` text DEFAULT NULL,
  `info` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `bang_tin` (`id`, `tieu_de`, `info`) VALUES
(0, 'Ngọc rồng TeeRex', 'Chào mừng cư dân đến với Ngọc Rồng TeeRex\r\n\r\n- Trò Chơi Trực Tuyến với cốt truyện xoay quanh bộ truyện tranh 7 viên Ngọc Rồng. Người chơi sẽ hóa thân thành một trong những anh hùng của 3 hành tinh: Trái Đất, Xayda, Namếc. Cùng luyện tập, tăng cường sức mạnh và kỹ năng. Đoàn kết cùng chiến đấu chống lại các thế lực hung ác. Cùng nhau tranh tài.\r\n- Thể loại hành động, nhập vai. Trực tiếp điều khiển nhân vật hành động. Dễ chơi, dễ điều khiển nhân vật. Đồ họa sắc nét. Có phiên bản đồ họa cao cho điện thoại mạnh và phiên bản đồ hoạc thấp cho máy cấu hình thấp.\r\n- Cốt truyện bám sát nguyên tác. Người chơi sẽ gặp tất cả nhân vật từ Bunma, Quy lão kame... cho đến Fide, Pic, Poc, Xên, Broly, đội Bojack.\r\n- Đặc điểm nổi bật nhất: Tham gia đánh doanh trại độc nhãn. Tham gia đại hội võ thuật. Tham gia săn lùng ngọc rồng để mang lại điều ước cho bản thân.\r\n- Tương thích tất cả các dòng máy trên thị trường hiện nay: Máy tính PC, Điện thoại di động Nokia Java, Android, iPhone, Windows Phone, và máy tính bảng Android, iPad.\r\n- Mọi thông tin chi tiết vui lòng truy cập trang web https://ngocrongteerex.online');

CREATE TABLE `history_tambao` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_player` bigint(20) NOT NULL,
  `key_item_id` int(11) NOT NULL,
  `item` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`item`)),
  `won_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `kham_ngoc` (
  `id` int(11) NOT NULL,
  `options` text NOT NULL DEFAULT '[{"level":0,"id":-1,"param":0,"tempid":-1,"max_value":0}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `kham_ngoc` (`id`, `options`) VALUES
(0, '[{\"level\":0,\"id\":0,\"param\":1000,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":6,\"param\":5000,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":7,\"param\":5000,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":5,\"param\":5,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":14,\"param\":3,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":14,\"param\":5,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000}]'),
(1, '[{\"level\":0,\"id\":47,\"param\":1000,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":47,\"param\":2000,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":47,\"param\":3000,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":47,\"param\":4000,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":47,\"param\":5000,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":47,\"param\":10000,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000},{\"level\":10,\"id\":100,\"param\":500,\"tempid\":457,\"max_value\":6000000},{\"level\":11,\"id\":100,\"param\":1000,\"tempid\":457,\"max_value\":7000000}]'),
(2, '[{\"level\":0,\"id\":50,\"param\":10,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":77,\"param\":10,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":103,\"param\":10,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":117,\"param\":2,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":95,\"param\":5,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":96,\"param\":5,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000}]'),
(3, '[{\"level\":0,\"id\":100,\"param\":50,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":100,\"param\":100,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":100,\"param\":200,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":101,\"param\":20,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":101,\"param\":30,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":101,\"param\":50,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000}]'),
(4, '[{\"level\":0,\"id\":108,\"param\":3,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":108,\"param\":5,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":108,\"param\":7,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":108,\"param\":8,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":108,\"param\":10,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":108,\"param\":15,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000}]'),
(5, '[{\"level\":0,\"id\":103,\"param\":20,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":117,\"param\":3,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":117,\"param\":5,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":5,\"param\":3,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":5,\"param\":5,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":156,\"param\":100,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000}]'),
(6, '[{\"level\":0,\"id\":50,\"param\":10,\"tempid\":14,\"max_value\":99},{\"level\":1,\"id\":77,\"param\":10,\"tempid\":14,\"max_value\":199},{\"level\":2,\"id\":103,\"param\":10,\"tempid\":14,\"max_value\":299},{\"level\":3,\"id\":50,\"param\":20,\"tempid\":14,\"max_value\":399},{\"level\":4,\"id\":77,\"param\":20,\"tempid\":14,\"max_value\":499},{\"level\":5,\"id\":103,\"param\":20,\"tempid\":14,\"max_value\":599},{\"level\":6,\"id\":5,\"param\":10,\"tempid\":457,\"max_value\":3000000},{\"level\":7,\"id\":77,\"param\":30,\"tempid\":457,\"max_value\":4000000},{\"level\":8,\"id\":103,\"param\":30,\"tempid\":457,\"max_value\":5000000},{\"level\":9,\"id\":101,\"param\":200,\"tempid\":457,\"max_value\":5000000}]');

CREATE TABLE `moc_vong_quay` (
  `id` int(11) NOT NULL,
  `max_value` int(11) NOT NULL DEFAULT 0,
  `item_id` int(11) NOT NULL DEFAULT -1,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `item_options` varchar(255) NOT NULL DEFAULT '[[73,1]]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `moc_vong_quay` (`id`, `max_value`, `item_id`, `quantity`, `item_options`) VALUES
(0, 10000, 1419, 5, '[[73,1]]'),
(1, 15000, 1420, 5, '[[73,1]]'),
(2, 20000, 1421, 5, '[[73,1]]'),
(3, 30000, 1422, 5, '[[73,1]]'),
(4, 50000, 1423, 4, '[[73,1]]'),
(5, 60000, 1460, 50, '[[73,1]]'),
(6, 70000, 698, 20, '[[73,1]]'),
(7, 90000, 592, 1, '[[50,500],[77,500],[103,500],[117,20],[101,1000],[156,100],[106,1],[116,1],[33,1]]'),
(8, 100000, 619, 1, '[[50,700],[77,700],[103,700],[117,20],[5,10],[101,1000],[156,100],[106,1],[116,1],[33,1]]'),
(9, 300000, 620, 1, '[[50,1000],[77,1000],[103,1000],[117,20],[5,20],[101,1000],[156,100],[106,1],[116,1],[33,1]]'),
(10, 500000, 2012, 1, '[[50,1500],[77,1500],[103,1500],[117,20],[5,50],[101,1000],[156,150],[106,1],[116,1],[33,1]]'),
(11, 700000, 884, 1, '[[50,1700],[77,1700],[103,1700],[117,100],[5,150],[101,1000],[156,250],[106,1],[116,1],[33,1]]');

CREATE TABLE `phong_thi_nghiem` (
  `id` int(11) NOT NULL,
  `name_tab` text DEFAULT NULL,
  `name_binh` text DEFAULT NULL,
  `items` text NOT NULL DEFAULT '\'[{"tempid":-1,"quantity":0}]\'',
  `thoi_gian` int(11) NOT NULL DEFAULT 0,
  `item_nhan` int(11) NOT NULL DEFAULT 0,
  `info` text DEFAULT NULL,
  `color` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `phong_thi_nghiem` (`id`, `name_tab`, `name_binh`, `items`, `thoi_gian`, `item_nhan`, `info`, `color`) VALUES
(0, 'Sinh lực', 'Bình Sinh Lực', '[{\"tempid\":14,\"quantity\":30},{\"tempid\":15,\"quantity\":50},{\"tempid\":16,\"quantity\":90}]', 10, 1100, 'Chế tạo Bình Sinh Lực sẽ nhận được Item tăng 500% HP trong 10 phút', 1),
(1, 'Năng lượng', 'Bình Năng Lượng', '[{\"tempid\":14,\"quantity\":30},{\"tempid\":15,\"quantity\":50},{\"tempid\":16,\"quantity\":90}]', 1, 1101, 'Chế tạo Bình Năng Lượng sẽ nhận được Item tăng 500% KI trong 10 phút', 0),
(2, 'Sức mạnh', 'Bình Sức Mạnh', '[{\"tempid\":14,\"quantity\":30},{\"tempid\":15,\"quantity\":50},{\"tempid\":16,\"quantity\":90}]', 80, 1099, 'Chế tạo Bình Sức Mạnh sẽ nhận được Item tăng 500% Sức đánh trong 10 phút', 2),
(3, 'May mắn', 'Bình May Mắn', '[{\"tempid\":14,\"quantity\":30},{\"tempid\":15,\"quantity\":50},{\"tempid\":16,\"quantity\":90}]', 120, 579, 'Chế tạo Bình May Mắn sẽ nhận được Item tăng x2 TNSM trong 10 phút', 3);

CREATE TABLE `qua_dang_nhap` (
  `id` int(11) NOT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `day` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `qua_dang_nhap` (`id`, `items`, `day`) VALUES
(1, '[{\"quantity\":200,\"options\":[{\"param\":1,\"id\":30}],\"id\":457},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":699},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":700},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":701}]', 1),
(2, '[{\"quantity\":200,\"options\":[{\"param\":1,\"id\":30}],\"id\":457},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":1296},{\"quantity\":50,\"options\":[],\"id\":447},{\"quantity\":1,\"options\":[{\"param\":333,\"id\":0},{\"param\":4444,\"id\":48},{\"param\":60,\"id\":50},{\"param\":15,\"id\":77},{\"param\":15,\"id\":103},{\"param\":1111,\"id\":101},{\"param\":5,\"id\":117},{\"param\":1,\"id\":30},{\"param\":3,\"id\":93}],\"id\":448}]', 2),
(3, '[{\"quantity\":200,\"options\":[{\"param\":1,\"id\":30}],\"id\":457},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":14},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":15},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":16}]', 3),
(4, '[{\"quantity\":300,\"options\":[{\"param\":1,\"id\":30}],\"id\":457},{\"quantity\":5,\"options\":[{\"param\":1,\"id\":30}],\"id\":1526},{\"quantity\":100,\"options\":[{\"param\":1,\"id\":30}],\"id\":1535},{\"quantity\":100,\"options\":[{\"param\":1,\"id\":30}],\"id\":1567}]', 4),
(5, '[{\"quantity\":50,\"options\":[{\"param\":1,\"id\":30}],\"id\":1100},{\"quantity\":50,\"options\":[{\"param\":1,\"id\":30}],\"id\":1099},{\"quantity\":50,\"options\":[{\"param\":1,\"id\":30}],\"id\":1101},{\"quantity\":50,\"options\":[{\"param\":1,\"id\":30}],\"id\":1102}]', 5),
(6, '[{\"quantity\":1,\"options\":[{\"param\":333,\"id\":0},{\"param\":4444,\"id\":48},{\"param\":70,\"id\":50},{\"param\":15,\"id\":77},{\"param\":15,\"id\":103},{\"param\":1111,\"id\":101},{\"param\":5,\"id\":117},{\"param\":1,\"id\":30},{\"param\":3,\"id\":93}],\"id\":452},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":699},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":700},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":701}]', 6),
(7, '[{\"quantity\":15,\"options\":[{\"param\":1,\"id\":30}],\"id\":1445},{\"quantity\":10,\"options\":[{\"param\":1,\"id\":30}],\"id\":1526},{\"quantity\":200,\"options\":[{\"param\":1,\"id\":30}],\"id\":1567},{\"quantity\":200,\"options\":[{\"param\":1,\"id\":30}],\"id\":1535}]', 7);

CREATE TABLE `qua_dang_nhap_history` (
  `id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `date_received` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `day` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `ruong_suu_tam` (
  `id` int(11) NOT NULL,
  `type` int(11) NOT NULL,
  `id_item` int(11) NOT NULL,
  `option_id` int(11) NOT NULL,
  `param` int(11) NOT NULL,
  `name` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `ruong_suu_tam` (`id`, `type`, `id_item`, `option_id`, `param`, `name`) VALUES
(0, 0, 1041, 0, 10000, 'Cải trang Thỏ'),
(1, 0, 1042, 6, 100000, 'Cải trang Thỏ'),
(2, 0, 1043, 7, 100000, 'Cải trang Thỏ'),
(3, 0, 423, 0, 5000, 'Cải trang Boss trái đất'),
(4, 0, 424, 0, 5000, 'Cải trang Boss trái đất'),
(5, 0, 425, 0, 5000, 'Cải trang Boss trái đất'),
(6, 0, 426, 0, 5000, 'Cải trang Boss trái đất'),
(7, 0, 427, 0, 5000, 'Cải trang Boss trái đất'),
(8, 0, 428, 0, 5000, 'Cải trang Boss trái đất'),
(9, 0, 985, 77, 10, 'Cải trang Chill'),
(10, 0, 986, 77, 10, 'Cải trang Chill 2'),
(11, 0, 878, 77, 10, 'Cải trang Cooler gold'),
(12, 0, 2009, 50, 10, 'Cải trang bill'),
(13, 0, 2008, 50, 10, 'Cải trang whis'),
(14, 0, 2010, 50, 10, 'Cải trang champa'),
(15, 0, 730, 103, 10, 'Cải trang'),
(16, 0, 731, 103, 10, 'Cải trang'),
(17, 0, 732, 103, 10, 'Cải trang'),
(18, 0, 2011, 50, 10, 'Cải trang vados');

CREATE TABLE `tambao_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `key_item_id` int(11) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `item_options` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `tile_trung_thuong` smallint(5) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Permille (0..1000). Dùng với Util.isTrue(tile, 1000)',
  `des` text DEFAULT NULL,
  `start_at` datetime DEFAULT NULL,
  `end_at` datetime DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `tambao_items` (`id`, `key_item_id`, `item_id`, `quantity`, `item_options`, `tile_trung_thuong`, `des`, `start_at`, `end_at`, `enabled`, `created_at`, `updated_at`) VALUES
(1, 1778, 711, 1, '50-20,77-20,103-20', 1, 'Cai trang', NULL, NULL, 1, '2025-09-29 03:17:45', '2025-10-02 19:36:11'),
(2, 1778, 1783, 1, '50-20,77-20,103-20', 1, 'Pet', NULL, NULL, 1, '2025-10-02 19:09:45', '2025-10-02 19:12:20'),
(3, 1778, 1419, 1, '73-1', 1, 'Đá cường hoá 15', NULL, NULL, 1, '2025-10-02 19:29:59', '2025-10-02 19:36:11'),
(4, 1778, 220, 200, '73-1', 1, 'Đá nâng cấp', NULL, NULL, 1, '2025-10-02 19:30:27', '2025-10-02 19:33:16'),
(5, 1778, 220, 100, '73-1', 1, 'Đá nâng cấp', NULL, NULL, 1, '2025-10-02 19:30:33', '2025-10-02 19:33:16'),
(6, 1778, 221, 100, '73-1', 1, 'Đá nâng cấp', NULL, NULL, 1, '2025-10-02 19:30:33', '2025-10-02 19:33:16'),
(7, 1778, 222, 100, '73-1', 1, 'Đá nâng cấp', NULL, NULL, 1, '2025-10-02 19:30:33', '2025-10-02 19:33:16'),
(8, 1778, 223, 100, '73-1', 1, 'Đá nâng cấp', NULL, NULL, 1, '2025-10-02 19:30:33', '2025-10-02 19:33:16'),
(9, 1778, 224, 100, '73-1', 1, 'Đá nâng cấp', NULL, NULL, 1, '2025-10-02 19:30:33', '2025-10-02 19:33:16');ALTER TABLE `account` ADD COLUMN `tongnap_7ngay` bigint(20) NOT NULL DEFAULT 0;
