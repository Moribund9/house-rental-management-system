/*
Navicat MySQL Data Transfer

Source Server         : db
Source Server Version : 50623
Source Host           : localhost:3306
Source Database       : rent2

Target Server Type    : MYSQL
Target Server Version : 50623
File Encoding         : 65001

Date: 2023-03-29 22:28:01
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for contract
-- ----------------------------
DROP TABLE IF EXISTS `contract`;
CREATE TABLE `contract` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `customer_id` int(10) DEFAULT NULL,
  `houses_id` int(10) DEFAULT NULL,
  `qzrq` datetime DEFAULT NULL COMMENT '起租日期',
  `kfrq` datetime DEFAULT NULL COMMENT '退租日期',
  `tzrq` datetime DEFAULT NULL,
  `money` double(8,2) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  `rent_id` char(10) DEFAULT NULL,
  `payrent` varchar(20) DEFAULT NULL COMMENT '付款日',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=36 DEFAULT CHARSET=utf8 COMMENT='合同信息表';

-- ----------------------------
-- Records of contract
-- ----------------------------
CREATE TABLE `customer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identity` varchar(20) DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL,
  `custname` varchar(20) DEFAULT NULL,
  `sex` varchar(20) DEFAULT NULL COMMENT '0 代表女\r\n            1 代表男',
  `address` varchar(120) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `career` varchar(20) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=1011 DEFAULT CHARSET=utf8 COMMENT='租户信息表';

-- ----------------------------
-- Records of customer
-- ----------------------------

-- ----------------------------
-- Table structure for dept
-- ----------------------------
DROP TABLE IF EXISTS `dept`;
CREATE TABLE `dept` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(20) DEFAULT NULL,
  `name` varchar(20) DEFAULT NULL,
  `type` int(10) DEFAULT NULL,
  `sort` int(10) DEFAULT NULL COMMENT '0 代表女\r\n            1 代表男',
  `status` int(10) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='部门信息表';

-- ----------------------------
-- Records of dept
-- ----------------------------

-- ----------------------------
-- Table structure for houses
-- ----------------------------
DROP TABLE IF EXISTS `houses`;
CREATE TABLE `houses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numbers` varchar(20) DEFAULT NULL,
  `owner_id` int(10) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `type` double(5,2) DEFAULT NULL,
  `imgs` varchar(200) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `city` varchar(20) DEFAULT NULL,
  `county` varchar(20) DEFAULT NULL,
  `sort` double(5,2) DEFAULT NULL,
  `status` int(10) DEFAULT NULL COMMENT '0 未出租\r\n            1 出租中\r\n            2 已退租',
  `remarks` varchar(200) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `area` double(10,2) DEFAULT NULL COMMENT '面积',
  `price` double(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=utf8 COMMENT='房屋信息管理';

-- ----------------------------
-- Records of houses
-- ----------------------------

-- ----------------------------
-- Table structure for lookhouse
-- ----------------------------
DROP TABLE IF EXISTS `lookhouse`;
CREATE TABLE `lookhouse` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `houses_id` int(10) DEFAULT NULL,
  `customer_id` int(10) DEFAULT NULL,
  `look_date` datetime DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  `stutas` int(2) DEFAULT NULL COMMENT '0 未看房           1 看房拒绝租赁',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2027 DEFAULT CHARSET=utf8 COMMENT='看房信息表';

-- ----------------------------
-- Records of lookhouse
-- ----------------------------
CREATE TABLE `menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) DEFAULT NULL,
  `name` varchar(20) DEFAULT NULL,
  `type` int(10) DEFAULT NULL,
  `sort` int(10) DEFAULT NULL COMMENT '0 代表女\r\n            1 代表男',
  `status` int(10) DEFAULT NULL,
  `url` varchar(20) DEFAULT NULL,
  `permission` varchar(20) DEFAULT NULL,
  `icon` varchar(20) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='菜单信息表';

-- ----------------------------
-- Records of menu
-- ----------------------------

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `content` varchar(200) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=utf8 COMMENT='公告信息表 公布最新优质房源';

-- ----------------------------
-- Records of notice
-- ----------------------------

-- ----------------------------
-- Table structure for owner
-- ----------------------------
DROP TABLE IF EXISTS `owner`;
CREATE TABLE `owner` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `identity` varchar(20) DEFAULT NULL,
  `custname` varchar(20) DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL,
  `sex` varchar(20) DEFAULT NULL COMMENT '0 代表女\r\n            1 代表男',
  `address` varchar(120) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `career` varchar(20) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=25 DEFAULT CHARSET=utf8 COMMENT='房东信息表';

-- ----------------------------
-- Records of owner
-- ----------------------------

-- ----------------------------
-- Table structure for rentals
-- ----------------------------
DROP TABLE IF EXISTS `rentals`;
CREATE TABLE `rentals` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `houses_id` int(10) DEFAULT NULL,
  `customer_id` int(10) DEFAULT NULL,
  `money` int(5) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `jzrq` datetime DEFAULT NULL COMMENT '截至日期',
  `jfr` varchar(200) DEFAULT NULL COMMENT '交租人',
  `remarks` varchar(200) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  `ksrq` datetime DEFAULT NULL COMMENT '开始日期',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10020 DEFAULT CHARSET=utf8 COMMENT='收租信息表';

-- ----------------------------
-- Records of rentals
-- ----------------------------
CREATE TABLE `rentinfo` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `houses_id` int(10) DEFAULT NULL,
  `owner_id` int(10) DEFAULT NULL,
  `customer_id` int(10) DEFAULT NULL,
  `contract_id` int(10) DEFAULT NULL,
  `address` char(10) DEFAULT NULL,
  `remarks` char(10) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  `status` int(10) DEFAULT NULL COMMENT '0未退租\r\n1 退租\r\n',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2027 DEFAULT CHARSET=utf8 COMMENT='租赁信息表';

-- ----------------------------
-- Records of rentinfo
-- ----------------------------

-- ----------------------------
-- Table structure for repair
-- ----------------------------
DROP TABLE IF EXISTS `repair`;
CREATE TABLE `repair` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `houses_id` int(10) DEFAULT NULL,
  `customer_id` int(10) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `djr` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `xgr` varchar(20) DEFAULT NULL,
  `status` int(2) DEFAULT NULL COMMENT '0 未修复\r\n            1 已经修',
  `name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=218 DEFAULT CHARSET=utf8 COMMENT='报修信息表';

-- ----------------------------
-- Records of repair
-- ----------------------------

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) DEFAULT NULL,
  `name` varchar(20) DEFAULT NULL,
  `type` int(10) DEFAULT NULL,
  `sort` int(10) DEFAULT NULL COMMENT '0 代表女\r\n            1 代表男',
  `status` int(10) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='角色信息表';

-- ----------------------------
-- Records of role
-- ----------------------------

-- ----------------------------
-- Table structure for role_menu
-- ----------------------------
DROP TABLE IF EXISTS `role_menu`;
CREATE TABLE `role_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menu_id` int(10) DEFAULT NULL,
  `role_id` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='角色菜单关联表';

-- ----------------------------
-- Records of role_menu
-- ----------------------------

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dept_id` int(10) DEFAULT NULL,
  `username` varchar(20) DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL COMMENT '0 代表女\r\n            1 代表男',
  `realname` varchar(120) DEFAULT NULL,
  `sex` varchar(20) DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `email` varchar(20) DEFAULT NULL,
  `avatar` varchar(20) DEFAULT NULL,
  `job_title` varchar(20) DEFAULT NULL,
  `status` int(10) DEFAULT NULL,
  `sort` int(10) DEFAULT NULL,
  `del_flag` int(11) DEFAULT NULL,
  `create_by` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=utf8 COMMENT='用户信息表';

-- ----------------------------
-- Records of user
-- ----------------------------
CREATE TABLE `user_role` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) DEFAULT NULL,
  `role_id` int(10) DEFAULT NULL,
  `create_by` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='用户角色关联表';

-- ----------------------------
-- Records of user_role
-- ----------------------------
