CREATE TABLE `t_admin` (
  `userId` int(11) NOT NULL AUTO_INCREMENT,
  `userName` varchar(255) DEFAULT NULL,
  `userPw` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`userId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE `t_catelog` (
  `catelog_id` int(11) NOT NULL AUTO_INCREMENT,
  `catelog_name` varchar(255) DEFAULT NULL,
  `catelog_miaoshu` varchar(255) DEFAULT NULL,
  `catelog_del` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`catelog_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE `t_liuyan` (
  `liuyan_id` int(11) NOT NULL AUTO_INCREMENT,
  `liuyan_title` varchar(255) DEFAULT NULL,
  `liuyan_content` varchar(255) DEFAULT NULL,
  `liuyan_date` varchar(255) DEFAULT NULL,
  `liuyan_user` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`liuyan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

CREATE TABLE `t_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(255) DEFAULT NULL,
  `user_pw` varchar(255) DEFAULT NULL,
  `user_type` int(11) DEFAULT NULL,
  `user_realname` varchar(255) DEFAULT NULL,
  `user_address` varchar(255) DEFAULT NULL,
  `user_sex` varchar(255) DEFAULT NULL,
  `user_tel` varchar(255) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `user_qq` varchar(255) DEFAULT NULL,
  `user_man` varchar(255) DEFAULT NULL,
  `user_age` varchar(255) DEFAULT NULL,
  `user_birthday` varchar(255) DEFAULT NULL,
  `user_xueli` varchar(255) DEFAULT NULL,
  `user_del` varchar(255) DEFAULT NULL,
  `user_one1` varchar(255) DEFAULT NULL,
  `user_one2` varchar(255) DEFAULT NULL,
  `user_one3` varchar(255) DEFAULT NULL,
  `user_one4` varchar(255) DEFAULT NULL,
  `user_one5` varchar(255) DEFAULT NULL,
  `user_one6` int(11) DEFAULT NULL,
  `user_one7` int(11) DEFAULT NULL,
  `user_one8` int(11) DEFAULT NULL,
  `user_one9` date DEFAULT NULL,
  `user_one10` date DEFAULT NULL,
  `user_one11` int(11) DEFAULT NULL,
  `user_one12` int(11) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE `t_yinyue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `catelog_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `fujian` varchar(255) DEFAULT NULL,
  `fujianYuanshiming` varchar(255) DEFAULT NULL,
  `geshou` varchar(255) DEFAULT NULL,
  `shijian` varchar(255) DEFAULT NULL,
  `userId` varchar(255) DEFAULT NULL,
  `del` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;