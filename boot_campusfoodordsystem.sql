/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80036
 Source Host           : localhost:3306
 Source Schema         : boot_campusfoodordsystem

 Target Server Type    : MySQL
 Target Server Version : 80036
 File Encoding         : 65001

 Date: 05/04/2025 17:26:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for caipin
-- ----------------------------
DROP TABLE IF EXISTS `caipin`;
CREATE TABLE `caipin`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `mingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '名称',
  `leixing` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型',
  `tupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  `kouwei` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '口味',
  `jiage` int(0) NOT NULL COMMENT '价格',
  `shangjiabianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商家编号',
  `shangjiamingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商家名称',
  `dizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地址',
  `caipinjieshao` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '菜品介绍',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1714056754039 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '菜品' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of caipin
-- ----------------------------
INSERT INTO `caipin` VALUES (1, '2026-01-25 22:52:33', '薯条', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg', '111', 222, '1', '李彪霸', '111', '<p>');
INSERT INTO `caipin` VALUES (2, '2026-01-25 22:52:33', '拌面', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c1.jpeg', '111', 222, '2', '淳百味', '大学城', '<p>好吃！！！</p>');
INSERT INTO `caipin` VALUES (3, '2026-01-25 22:52:33', '饭团', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '111', 222, '3', '饭饭', '111', '好吃！！！');
INSERT INTO `caipin` VALUES (4, '2026-01-25 22:52:33', '猪脚饭', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '111', 222, '4', '猪脚饭', '111', '好吃！！！');
INSERT INTO `caipin` VALUES (5, '2026-01-25 22:52:33', '汉堡', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '111', 222, '1', '李彪霸', '111', '好吃！！！');
INSERT INTO `caipin` VALUES (6, '2026-01-25 22:52:33', '扁肉', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg', '111', 222, '2', '淳百味', '111', '好吃！！！');
INSERT INTO `caipin` VALUES (7, '2026-01-25 22:52:33', '鸡排饭', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c3.jpeg', '111', 222, '2', '淳百味', '111', '好吃！！！');
INSERT INTO `caipin` VALUES (8, '2026-01-25 22:52:33', '鸡腿饭', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c4.jpeg', '111', 222, '2', '淳百味', '111', '好吃！！！');

-- ----------------------------
-- Table structure for caipinfenlei
-- ----------------------------
DROP TABLE IF EXISTS `caipinfenlei`;
CREATE TABLE `caipinfenlei`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `leixing` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1713517739489 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '菜品分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of caipinfenlei
-- ----------------------------
INSERT INTO `caipinfenlei` VALUES (1, '2026-01-19 17:07:44', '主食');
INSERT INTO `caipinfenlei` VALUES (2, '2026-01-19 17:07:55', '汉堡');
INSERT INTO `caipinfenlei` VALUES (3, '2026-01-19 17:08:51', ' 水果');
INSERT INTO `caipinfenlei` VALUES (4, '2026-01-19 17:08:59', '零食');

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `userid` bigint(0) NULL DEFAULT NULL COMMENT '用户id',
  `thingid` bigint(0) NULL DEFAULT NULL COMMENT '对象id',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '内容',
  `addtime` datetime(0) NULL DEFAULT NULL COMMENT '时间',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (18, 1, 2, '133', '2026-01-06 13:45:51', 'caipin');
INSERT INTO `comment` VALUES (19, 1, 1, '好吃', '2026-01-06 14:00:31', 'caipin');
INSERT INTO `comment` VALUES (20, 11, 7, '666', '2026-01-07 16:43:54', 'caipin');
INSERT INTO `comment` VALUES (22, 11, 2, '3', '2026-01-08 15:42:13', 'caipin');
INSERT INTO `comment` VALUES (23, 11, 2, '2', '2026-01-08 15:52:52', 'caipin');
INSERT INTO `comment` VALUES (24, 11, 2, '稍等', '2026-01-08 15:57:14', 'caipin');
INSERT INTO `comment` VALUES (25, 11, 2, '阿萨德', '2026-01-08 15:57:35', 'shangjia');
INSERT INTO `comment` VALUES (26, 1, 1, '66', '2026-01-10 10:47:06', 'caipin');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '轮播图' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'http://localhost:8080/campusfoodordsystem/upload/1.jpeg');
INSERT INTO `config` VALUES (2, 'picture2', 'http://localhost:8080/campusfoodordsystem/upload/2.png');
INSERT INTO `config` VALUES (3, 'picture3', 'http://localhost:8080/campusfoodordsystem/upload/3.jpeg');

-- ----------------------------
-- Table structure for dingdan
-- ----------------------------
DROP TABLE IF EXISTS `dingdan`;
CREATE TABLE `dingdan`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `mingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '名称',
  `leixing` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型',
  `tupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  `jiage` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '价格',
  `goumaishuliang` int(0) NULL DEFAULT NULL COMMENT '购买数量',
  `zongjiage` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '总价格',
  `shangjiabianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商家编号',
  `shangjiamingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商家名称',
  `zhanghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '账号',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  `qishoushouyi` int(0) NULL DEFAULT NULL COMMENT '骑手收益',
  `xiadanshijian` datetime(0) NULL DEFAULT NULL COMMENT '下单时间',
  `beizhu` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  `sfsh` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  `ispay` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '未支付' COMMENT '是否支付',
  `longitude` float NULL DEFAULT NULL COMMENT '经度',
  `latitude` float NULL DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '订单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dingdan
-- ----------------------------
INSERT INTO `dingdan` VALUES (1, '2026-01-25 23:13:43', '汉堡', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '222', 1, '222', '1', '蟹堡王', '1', '13025558888', NULL, '2026-01-07 02:32:08', NULL, '否', NULL, '已支付', NULL, NULL, NULL);
INSERT INTO `dingdan` VALUES (2, '2026-01-25 23:19:30', '汉堡', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '222', 2, '444', '1', '蟹堡王', '1', '13025558888', NULL, '2026-01-07 02:32:08', NULL, '否', NULL, '已支付', NULL, NULL, NULL);
INSERT INTO `dingdan` VALUES (3, '2026-01-06 09:21:11', '汉堡', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '222', 1, '222', '1', '蟹堡王', '1', '13025558888', 1, '2026-01-07 02:32:08', '稍等', '否', NULL, '已支付', NULL, NULL, '水电费');
INSERT INTO `dingdan` VALUES (10, '2026-01-07 10:29:12', '薯条', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg', '222', 1, '222', '1', '李彪霸', '1', '123', 1, '2026-01-07 02:32:08', '111', '否', NULL, '已支付', NULL, NULL, '三星');
INSERT INTO `dingdan` VALUES (11, '2026-01-07 10:32:08', '薯条', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg', '222', 2, '444', '1', '李彪霸', '1', '123', 3, '2026-01-07 02:32:08', '2', '否', NULL, '已支付', NULL, NULL, '三星');
INSERT INTO `dingdan` VALUES (12, '2026-01-07 10:33:34', '薯条', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg', '222', 1, '222', '1', '李彪霸', '1', '123', 1, '2026-01-07 02:33:34', '1', '否', NULL, '未支付', NULL, NULL, '三星');
INSERT INTO `dingdan` VALUES (13, '2026-01-07 10:37:04', '拌面', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c1.jpeg', '222', 1, '222', '2', '淳百味', '1', '123', 1, '2026-01-07 10:37:05', '1', '否', NULL, '已支付', NULL, NULL, '三星');
INSERT INTO `dingdan` VALUES (14, '2026-01-07 16:43:50', '鸡排饭', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c3.jpeg', '222', 1, '222', '2', '淳百味', '3', '123', 2, '2026-01-07 16:43:50', '快点', '否', NULL, '未支付', NULL, NULL, '北向小区');
INSERT INTO `dingdan` VALUES (15, '2026-01-07 16:49:46', '拌面', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c1.jpeg', '222', 1, '222', '2', '淳百味', '1', '12322223332', 1, '2026-01-07 16:49:47', '1', '否', NULL, '未支付', NULL, NULL, '三星1');
INSERT INTO `dingdan` VALUES (16, '2026-01-07 16:51:50', '饭团', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '222', 1, '222', '3', '饭饭', '11', '123', 22, '2026-01-07 16:51:51', '快点', '否', NULL, '已支付', NULL, NULL, '北京和平区');
INSERT INTO `dingdan` VALUES (18, '2024-12-08 15:55:08', '扁肉', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg', '222', 1, '222', '2', '淳百味', '1', '12322223332', 1, '2024-12-08 15:55:09', '1', '否', NULL, '已支付', NULL, NULL, '三星1');
INSERT INTO `dingdan` VALUES (19, '2024-12-08 17:14:34', '猪脚饭', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '222', 2, '444', '4', '猪脚饭', '1', '12322223332', 22, '2024-12-08 17:14:34', '帅帅帅', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `dingdan` VALUES (20, '2024-12-08 17:17:44', '鸡排饭', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c3.jpeg', '222', 2, '444', '2', '淳百味', '1', '12322223332', 11, '2024-12-08 17:17:45', '快', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `dingdan` VALUES (21, '2024-12-08 17:25:21', '扁肉', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg', '222', 2, '444', '2', '淳百味', '1', '12322223332', 11, '2024-12-08 17:25:22', '1', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `dingdan` VALUES (22, '2024-12-17 19:32:32', '拌面', '简餐', 'http://localhost:8080/campusfoodordsystem/upload/c1.jpeg', '222', 0, '0', '2', '淳百味', '1', '12322223332', 11, '2024-12-17 19:32:32', '11', '否', NULL, '未支付', NULL, NULL, '三星12');
INSERT INTO `dingdan` VALUES (23, '2026-01-06 15:26:50', '汉堡', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '222', 1, '222', '1', '李彪霸', '1', '12322223332', 5, '2026-01-06 15:26:51', '1111', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `dingdan` VALUES (24, '2026-01-10 10:47:14', '薯条', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg', '222', 1, '222', '1', '李彪霸', '1', '12322223332', 1, '2026-01-10 10:47:15', NULL, '否', NULL, '未支付', NULL, NULL, '三星12');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `picture` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '新闻资讯' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (1, '2026-01-06 16:43:24', '大促销啦！！', NULL, '大促销啦！！大促销啦！！大促销啦！！');
INSERT INTO `news` VALUES (2, '2026-01-06 16:44:18', '平台更新啦！', NULL, '平台更新啦！');

-- ----------------------------
-- Table structure for peisongdan
-- ----------------------------
DROP TABLE IF EXISTS `peisongdan`;
CREATE TABLE `peisongdan`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `mingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '名称',
  `tupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  `goumaishuliang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '购买数量',
  `shangjiabianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商家编号',
  `zhanghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '账号',
  `beizhu` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  `qishoushouyi` int(0) NULL DEFAULT NULL COMMENT '骑手收益',
  `jiedanshijian` datetime(0) NULL DEFAULT NULL COMMENT '接单时间',
  `yonghuming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `qishouxingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '骑手姓名',
  `dianhua` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电话',
  `dingdanzhuangtai` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '订单状态',
  `sfsh` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  `ispay` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '未支付' COMMENT '是否支付',
  `longitude` float NULL DEFAULT NULL COMMENT '经度',
  `latitude` float NULL DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '配送单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of peisongdan
-- ----------------------------
INSERT INTO `peisongdan` VALUES (1, '2026-01-25 23:17:04', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '1', '1', '1', NULL, 2, '2026-01-24 16:00:00', '1', '张三', '12355558888', '已送达', '是', '112', '已支付', NULL, NULL, '2');
INSERT INTO `peisongdan` VALUES (2, '2026-01-06 09:23:41', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '1', '1', '1', '稍等', 1, '2026-01-06 01:23:38', '1', '张三', '12355558888', '已送达', '否', NULL, '已支付', NULL, NULL, '水电费');
INSERT INTO `peisongdan` VALUES (13, '2026-01-07 10:37:04', '拌面', 'http://localhost:8080/campusfoodordsystem/upload/c1.jpeg', NULL, '2', '1', '1', 1, '2026-01-07 16:28:35', '1', '张三', '12355558888', '已送达', '否', NULL, '已支付', NULL, NULL, '三星');
INSERT INTO `peisongdan` VALUES (16, '2026-01-07 16:51:50', '饭团', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '1', '3', '11', '快点', 22, '2026-01-07 16:52:37', '1', '张三', '12355558888', '配送中', '否', NULL, '已支付', NULL, NULL, '北京和平区');
INSERT INTO `peisongdan` VALUES (18, '2024-12-08 15:55:08', '扁肉', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg', '1', '2', '1', '1', 1, NULL, '1', '张三', '12355558888', '配送中', '否', NULL, '已支付', NULL, NULL, '三星1');
INSERT INTO `peisongdan` VALUES (19, '2024-12-08 17:14:34', '猪脚饭', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '2', '4', '1', '帅帅帅', 22, '2024-12-08 17:14:57', '1', '张三', '12355558888', '已送达', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `peisongdan` VALUES (20, '2024-12-08 17:17:44', '鸡排饭', 'http://localhost:8080/campusfoodordsystem/upload/c3.jpeg', '2', '2', '1', '快', 11, '2024-12-08 17:18:07', '1', '张三', '12355558888', '已送达', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `peisongdan` VALUES (21, '2024-12-08 17:25:21', '扁肉', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg', '2', '2', '1', '1', 11, '2026-01-10 10:47:59', '1', '张三', '12355558888', '配送中', '否', NULL, '已支付', NULL, NULL, '三星12');
INSERT INTO `peisongdan` VALUES (23, '2026-01-06 15:26:50', '汉堡', 'http://localhost:8080/campusfoodordsystem/upload/1.jpg', '1', '1', '1', '1111', 5, NULL, NULL, NULL, NULL, '等待接单', '否', NULL, '已支付', NULL, NULL, '三星12');

-- ----------------------------
-- Table structure for qishou
-- ----------------------------
DROP TABLE IF EXISTS `qishou`;
CREATE TABLE `qishou`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `yonghuming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `qishouxingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '骑手姓名',
  `xingbie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `dianhua` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `yonghuming`(`yonghuming`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '骑手' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qishou
-- ----------------------------
INSERT INTO `qishou` VALUES (1, '2026-01-19 16:13:58', '1', '1', '张三', '男', 'http://localhost:8080/campusfoodordsystem/upload/t1.jpeg', '12355558888');
INSERT INTO `qishou` VALUES (10, '2026-01-08 15:41:55', '2', '2', '2', NULL, '', '2');
INSERT INTO `qishou` VALUES (11, '2026-01-10 10:33:34', '111', '111', '111', NULL, 'http://localhost:8080/campusfoodordsystem/upload/', '12344445555');

-- ----------------------------
-- Table structure for shangjia
-- ----------------------------
DROP TABLE IF EXISTS `shangjia`;
CREATE TABLE `shangjia`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `shangjiabianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '商家编号',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `shangjiamingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商家名称',
  `tupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  `lianxiren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `lianxidianhua` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `tese` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '特色',
  `dizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地址',
  `jieshao` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '介绍',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shangjiabianhao`(`shangjiabianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1714056398118 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '商家' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shangjia
-- ----------------------------
INSERT INTO `shangjia` VALUES (1, '2026-01-25 22:46:38', '2', '1', '淳百味', 'http://localhost:8080/campusfoodordsystem/upload/a2.jpeg', '111', '13023825555', '111', '大学城', '百年老店，值得信赖！！');
INSERT INTO `shangjia` VALUES (2, '2026-01-25 22:46:38', '3', '1', '饭饭', 'http://localhost:8080/campusfoodordsystem/upload/a3.jpeg', '111', '13023825555', '111', '大学城', '百年老店，值得信赖！！');
INSERT INTO `shangjia` VALUES (3, '2026-01-25 22:46:38', '4', '1', '猪脚饭', 'http://localhost:8080/campusfoodordsystem/upload/a4.jpeg', '111', '13023825555', '111', '大学城', '百年老店，值得信赖！！');
INSERT INTO `shangjia` VALUES (4, '2026-01-25 22:46:38', '1', '1', '李彪霸', 'http://localhost:8080/campusfoodordsystem/upload/a1.jpeg', '111', '13023825555', '111', '大学城', '百年老店，值得信赖！！');

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `refid` bigint(0) NULL DEFAULT NULL COMMENT '收藏id',
  `tablename` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收藏名称',
  `picture` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收藏图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of storeup
-- ----------------------------
INSERT INTO `storeup` VALUES (18, '2026-01-06 22:03:48', 1, 6, 'caipin', '扁肉', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg');
INSERT INTO `storeup` VALUES (19, '2026-01-07 16:52:01', 12, 1, 'caipin', '薯条', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg');
INSERT INTO `storeup` VALUES (20, '2026-01-08 15:43:55', 11, 2, 'shangjia', '饭饭', 'http://localhost:8080/campusfoodordsystem/upload/a3.jpeg');
INSERT INTO `storeup` VALUES (30, '2024-12-08 17:16:10', 1, 8, 'capin', '淳百味', 'http://localhost:8080/campusfoodordsystem/upload/c4.jpeg');
INSERT INTO `storeup` VALUES (31, '2024-12-08 17:17:13', 1, 4, 'shangjia', '李彪霸', 'http://localhost:8080/campusfoodordsystem/upload/a1.jpeg');
INSERT INTO `storeup` VALUES (32, '2024-12-08 17:17:32', 1, 3, 'shangjia', '猪脚饭', 'http://localhost:8080/campusfoodordsystem/upload/a4.jpeg');
INSERT INTO `storeup` VALUES (33, '2024-12-08 17:25:16', 1, 6, 'capin', '淳百味', 'http://localhost:8080/campusfoodordsystem/upload/c2.jpg');
INSERT INTO `storeup` VALUES (34, '2026-01-10 10:47:29', 1, 1, 'caipin', '薯条', 'http://localhost:8080/campusfoodordsystem/upload/2.jpg');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '新增时间',
  `expiratedtime` timestamp(0) NULL DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'token表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, '1', 'yonghu', '用户', 'i7y8rnpe1ajgqqu6muyx9505yuy8r2t2', '2026-01-11 10:06:42', '2026-01-10 11:46:56');
INSERT INTO `token` VALUES (2, 1, '1', 'qishou', '骑手', 'yqa1kl75ccltbynw20emsbff2kbj0ybz', '2026-01-19 16:14:17', '2026-01-10 11:47:55');
INSERT INTO `token` VALUES (3, 1, 'admin', 'users', '管理员', 'jmle6xaswwctueum293kokcxocu2p1bd', '2026-01-19 17:00:13', '2026-01-10 11:48:26');
INSERT INTO `token` VALUES (4, 1, '2', 'shangjia', '商家', 'x58vttfclx2vmlepgebb3x2o7x80wwf0', '2026-01-25 22:46:50', '2026-01-10 11:20:28');
INSERT INTO `token` VALUES (5, 1, '1', 'yonghu', '用户', 'vzpkgo5j0496zgfkdvjwibez40o1sjoi', '2026-01-06 16:18:18', '2026-01-06 13:17:04');
INSERT INTO `token` VALUES (10, 10, '2', 'yonghu', '用户', 'h8492r2m8m1zipytqxi61pjgmw0uo7pv', '2026-01-07 16:39:12', '2026-01-07 17:39:13');
INSERT INTO `token` VALUES (11, 11, '3', 'yonghu', '用户', '5z61lei2hjqbwomn8lcq2qwipt366p9o', '2026-01-07 16:43:07', '2026-01-08 16:42:10');
INSERT INTO `token` VALUES (12, 12, '11', 'yonghu', '用户', 'opqr3o3iptk5318f7lmounh4iaozatrf', '2026-01-07 16:51:24', '2026-01-07 17:51:24');
INSERT INTO `token` VALUES (13, 4, '1', 'shangjia', '商家', 'ozytvayyvu0tscg5d6bbzfhfqai575bn', '2026-01-08 15:22:24', '2026-01-10 11:48:13');
INSERT INTO `token` VALUES (14, 10, '2', 'qishou', '骑手', 'd9po5zji3sq2nwcwg9m2nqrik1hd0f7l', '2026-01-10 10:29:24', '2026-01-10 11:30:22');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', 'admin', '管理员', '2026-01-11 09:28:12');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '时间',
  `zhanghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  `dizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `zhanghao`(`zhanghao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES (1, '2026-01-19 16:13:58', '1', '1', '珊珊', '女', 'http://localhost:8080/campusfoodordsystem/upload/moon.jpg', '12322223332', '三星12');
INSERT INTO `yonghu` VALUES (10, '2026-01-07 16:39:09', '2', '2', '2', NULL, 'http://localhost:8080/campusfoodordsystem/upload/2.jpg', '2', '2');
INSERT INTO `yonghu` VALUES (11, '2026-01-07 16:43:03', '3', '3', '孙尚香', NULL, 'http://localhost:8080/campusfoodordsystem/upload/3.jpg', '123', '北向小区');
INSERT INTO `yonghu` VALUES (12, '2026-01-07 16:51:21', '11', '11', '孙尚香', '女', 'http://localhost:8080/campusfoodordsystem/upload/4.jpg', '123', '北京和平区');

SET FOREIGN_KEY_CHECKS = 1;
