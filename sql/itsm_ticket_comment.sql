-- IT运维工单管理系统 - 工单评论表（迭代3）
-- 依赖：it_ticket 表已存在

-- =====================================================================
-- 工单评论表
-- =====================================================================
DROP TABLE IF EXISTS `it_ticket_comment`;
CREATE TABLE `it_ticket_comment`
(
    `comment_id`   bigint(20)   NOT NULL AUTO_INCREMENT COMMENT '评论ID',
    `ticket_id`    bigint(20)   NOT NULL COMMENT '工单ID',
    `content`      text         NOT NULL COMMENT '评论内容',
    `comment_type` tinyint(1)   NOT NULL DEFAULT 1 COMMENT '类型（1普通 2内部备注）',
    `parent_id`    bigint(20)            DEFAULT NULL COMMENT '父评论ID（支持回复）',
    `del_flag`     char(1)      NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
    `create_by`    varchar(64)           DEFAULT '' COMMENT '评论人',
    `create_time`  datetime              DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
    `update_by`    varchar(64)           DEFAULT '' COMMENT '更新人',
    `update_time`  datetime              DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `remark`       varchar(500)          DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`comment_id`),
    INDEX `idx_ticket_id` (`ticket_id`),
    INDEX `idx_parent_id` (`parent_id`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 100
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_general_ci COMMENT ='工单评论表';
