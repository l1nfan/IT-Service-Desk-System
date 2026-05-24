-- IT运维工单管理系统 - 知识库模块初始化脚本（迭代3）

-- =====================================================================
-- 1. 知识文章表
-- =====================================================================
DROP TABLE IF EXISTS `it_knowledge`;
CREATE TABLE `it_knowledge`
(
    `knowledge_id`     bigint(20)   NOT NULL AUTO_INCREMENT COMMENT '文章ID',
    `title`            varchar(200) NOT NULL COMMENT '标题',
    `content`          longtext     NOT NULL COMMENT '内容（富文本）',
    `category_id`      bigint(20)   NOT NULL COMMENT '分类ID',
    `source_ticket_id` bigint(20)            DEFAULT NULL COMMENT '来源工单ID',
    `author_id`        bigint(20)   NOT NULL COMMENT '作者ID',
    `reviewer_id`      bigint(20)            DEFAULT NULL COMMENT '审核人ID',
    `status`           varchar(20)  NOT NULL DEFAULT 'DRAFT' COMMENT '状态（DRAFT/PENDING_REVIEW/PUBLISHED/ARCHIVED）',
    `view_count`       int(4)       NOT NULL DEFAULT 0 COMMENT '浏览次数',
    `like_count`       int(4)       NOT NULL DEFAULT 0 COMMENT '点赞次数',
    `is_top`           char(1)      NOT NULL DEFAULT '0' COMMENT '是否置顶（0否 1是）',
    `publish_time`     datetime              DEFAULT NULL COMMENT '发布时间',
    `del_flag`         char(1)      NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
    `create_by`        varchar(64)           DEFAULT '' COMMENT '创建人',
    `create_time`      datetime              DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_by`        varchar(64)           DEFAULT '' COMMENT '更新人',
    `update_time`      datetime              DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `remark`           varchar(500)          DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`knowledge_id`),
    INDEX `idx_category_id` (`category_id`),
    INDEX `idx_author_id` (`author_id`),
    INDEX `idx_status` (`status`),
    FULLTEXT INDEX `ft_knowledge_search` (`title`, `content`) WITH PARSER ngram
) ENGINE = InnoDB
  AUTO_INCREMENT = 100
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_general_ci COMMENT ='知识文章表';

-- =====================================================================
-- 2. 知识文章标签表
-- =====================================================================
DROP TABLE IF EXISTS `it_knowledge_tag`;
CREATE TABLE `it_knowledge_tag`
(
    `tag_id`       bigint(20)  NOT NULL AUTO_INCREMENT COMMENT '标签ID',
    `knowledge_id` bigint(20)  NOT NULL COMMENT '文章ID',
    `tag_name`     varchar(50) NOT NULL COMMENT '标签名称',
    `create_time`  datetime             DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`tag_id`),
    INDEX `idx_knowledge_id` (`knowledge_id`),
    INDEX `idx_tag_name` (`tag_name`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 100
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_general_ci COMMENT ='知识文章标签表';
