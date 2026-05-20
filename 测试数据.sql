-- 测试数据

-- 开发环境，暂时解除约束
SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO category (category_name, category_alias, create_user, create_time, update_time)
VALUES
-- 用户1
('技术杂谈', 'tech', 1, NOW(), NOW()),
('生活感悟', 'life', 1, NOW(), NOW()),
('学习笔记', 'study', 1, NOW(), NOW()),
('职场经验', 'work', 1, NOW(), NOW()),
('美食分享', 'food', 1, NOW(), NOW()),
('旅行游记', 'travel', 1, NOW(), NOW()),
-- 用户2
('前端开发', 'frontend', 2, NOW(), NOW()),
('后端架构', 'backend', 2, NOW(), NOW()),
('数据库', 'db', 2, NOW(), NOW()),
('云服务', 'cloud', 2, NOW(), NOW()),
('容器技术', 'docker', 2, NOW(), NOW()),
('微服务', 'micro', 2, NOW(), NOW()),
-- 用户3
('影视评论', 'movie', 3, NOW(), NOW()),
('音乐推荐', 'music', 3, NOW(), NOW()),
('书籍读后感', 'book', 3, NOW(), NOW()),
('游戏攻略', 'game', 3, NOW(), NOW()),
('动漫杂谈', 'anime', 3, NOW(), NOW()),
('摄影技巧', 'photo', 3, NOW(), NOW()),
-- 用户4
('健康养生', 'health', 4, NOW(), NOW()),
('运动健身', 'sport', 4, NOW(), NOW()),
('饮食调理', 'diet', 4, NOW(), NOW()),
('睡眠改善', 'sleep', 4, NOW(), NOW()),
('心理调节', 'mind', 4, NOW(), NOW()),
('中医常识', 'tcm', 4, NOW(), NOW()),
-- 用户5
('投资理财', 'money', 5, NOW(), NOW()),
('基金股票', 'fund', 5, NOW(), NOW()),
('保险规划', 'insurance', 5, NOW(), NOW()),
('房产知识', 'house', 5, NOW(), NOW()),
('创业经验', 'business', 5, NOW(), NOW()),
('经济观察', 'economy', 5, NOW(), NOW());

INSERT INTO article (title, content, cover_img, state, category_id, create_user, create_time, update_time)
VALUES
-- 用户1
('Java基础入门', 'Java是一门面向对象编程语言，跨平台、安全稳定，广泛用于企业开发。', 'https://picsum.photos/id/6/800/450', '已发布', 1, 1, NOW(), NOW()),
('SpringBoot实战', 'SpringBoot简化开发，自动配置、内嵌容器，快速构建微服务项目。', 'https://picsum.photos/id/180/800/450', '已发布', 1, 1, NOW(), NOW()),
('生活小确幸', '记录生活中的温暖瞬间，感受平凡日子里的美好。', 'https://picsum.photos/id/106/800/450', '草稿', 2, 1, NOW(), NOW()),
('高效学习方法', '科学学习方法，提升效率，快速掌握新知识与技能。', 'https://picsum.photos/id/24/800/450', '已发布', 3, 1, NOW(), NOW()),
('职场沟通技巧', '职场沟通核心技巧，提升协作效率与人际关系。', 'https://picsum.photos/id/328/800/450', '草稿', 4, 1, NOW(), NOW()),
('家常菜做法', '简单易做家常菜，健康美味，厨房小白也能轻松上手。', 'https://picsum.photos/id/292/800/450', '已发布', 5, 1, NOW(), NOW()),
-- 用户2
('HTML5新特性', 'HTML5新增语义化标签、本地存储、音视频等强大功能。', 'https://picsum.photos/id/239/800/450', '已发布', 7, 2, NOW(), NOW()),
('MySQL优化', '数据库索引、SQL调优、配置优化，提升查询性能。', 'https://picsum.photos/id/160/800/450', '草稿', 9, 2, NOW(), NOW()),
('Docker部署', '容器化打包部署，环境一致，快速上线。', 'https://picsum.photos/id/114/800/450', '已发布', 11, 2, NOW(), NOW()),
('微服务设计', '微服务架构拆分、通信、容错设计思路。', 'https://picsum.photos/id/188/800/450', '草稿', 12, 2, NOW(), NOW()),
('Vue3入门', 'Vue3组合式API、响应式原理，快速上手前端框架。', 'https://picsum.photos/id/133/800/450', '已发布', 7, 2, NOW(), NOW()),
('Redis缓存', 'Redis高性能缓存，使用场景与数据结构详解。', 'https://picsum.photos/id/169/800/450', '草稿', 9, 2, NOW(), NOW()),
-- 用户3
('最新电影推荐', '2026热门高分电影盘点，剧情、特效、看点解析。', 'https://picsum.photos/id/96/800/450', '已发布', 13, 3, NOW(), NOW()),
('经典老歌分享', '那些陪伴青春的经典老歌，百听不厌。', 'https://picsum.photos/id/102/800/450', '草稿', 14, 3, NOW(), NOW()),
('读书心得', '读完一本好书的感悟与思考，收获成长。', 'https://picsum.photos/id/240/800/450', '已发布', 15, 3, NOW(), NOW()),
('游戏通关攻略', '热门游戏全流程攻略，快速通关不迷路。', 'https://picsum.photos/id/125/800/450', '草稿', 16, 3, NOW(), NOW()),
('摄影构图技巧', '掌握构图法则，手机也能拍出大片。', 'https://picsum.photos/id/167/800/450', '已发布', 18, 3, NOW(), NOW()),
('动漫剧情分析', '热门动漫深度解析，人物、剧情、世界观。', 'https://picsum.photos/id/150/800/450', '草稿', 17, 3, NOW(), NOW()),
-- 用户4
('健康饮食指南', '科学搭配饮食，保持身体健康，远离亚健康。', 'https://picsum.photos/id/225/800/450', '已发布', 19, 4, NOW(), NOW()),
('居家健身动作', '无需器械，在家就能练的高效健身动作。', 'https://picsum.photos/id/176/800/450', '草稿', 20, 4, NOW(), NOW()),
('改善睡眠质量', '助眠小技巧，告别失眠，一觉睡到天亮。', 'https://picsum.photos/id/103/800/450', '已发布', 22, 4, NOW(), NOW()),
('情绪管理技巧', '学会调节情绪，保持心态平和积极。', 'https://picsum.photos/id/104/800/450', '草稿', 23, 4, NOW(), NOW()),
('中医养生常识', '传统中医养生知识，日常保健小妙招。', 'https://picsum.photos/id/105/800/450', '已发布', 24, 4, NOW(), NOW()),
('日常保健方法', '简单实用保健技巧，守护全家健康。', 'https://picsum.photos/id/107/800/450', '草稿', 19, 4, NOW(), NOW()),
-- 用户5
('基金投资入门', '新手基金理财入门，选基、配置、止盈指南。', 'https://picsum.photos/id/181/800/450', '已发布', 25, 5, NOW(), NOW()),
('股票基础知识', '股票市场基础概念，看懂行情与交易规则。', 'https://picsum.photos/id/182/800/450', '草稿', 26, 5, NOW(), NOW()),
('保险怎么买', '家庭保险配置方案，重疾、医疗、意外全覆盖。', 'https://picsum.photos/id/183/800/450', '已发布', 27, 5, NOW(), NOW()),
('买房注意事项', '购房避坑全攻略，选房、贷款、签约要点。', 'https://picsum.photos/id/184/800/450', '草稿', 28, 5, NOW(), NOW()),
('创业经验分享', '创业实战经验，避坑、融资、运营心得。', 'https://picsum.photos/id/185/800/450', '已发布', 29, 5, NOW(), NOW()),
('经济趋势分析', '当前经济形势解读，投资与生活参考。', 'https://picsum.photos/id/186/800/450', '草稿', 30, 5, NOW(), NOW());

-- 恢复约束
SET FOREIGN_KEY_CHECKS = 1;