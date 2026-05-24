-- IT运维工单管理系统 - 工单评价表（迭代3）
-- 依赖：it_ticket 表已存在

-- =====================================================================
-- 工单评价表
-- =====================================================================
DROP TABLE IF EXISTS `it_ticket_evaluation`;
CREATE TABLE `it_ticket_evaluation`
(
    `evaluation_id`    bigint(20)   NOT NULL AUTO_INCREMENT COMMENT '评价ID',
    `ticket_id`        bigint(20)   NOT NULL COMMENT '工单ID',
    `satisfaction`     tinyint(1)   NOT NULL COMMENT '满意度（1-5星）',
    `response_speed`   tinyint(1)            DEFAULT NULL COMMENT '响应速度评分',
    `service_attitude` tinyint(1)            DEFAULT NULL COMMENT '服务态度评分',
    `resolve_quality`  tinyint(1)            DEFAULT NULL COMMENT '解决质量评分',
    `content`          varchar(500)          DEFAULT NULL COMMENT '评价内容',
    `evaluator_id`     bigint(20)   NOT NULL COMMENT '评价人ID',
    `evaluate_time`    datetime     NOT NULL COMMENT '评价时间',
    `del_flag`         char(1)      NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
    `create_by`        varchar(64)           DEFAULT '' COMMENT '创建人',
    `create_time`      datetime              DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_by`        varchar(64)           DEFAULT '' COMMENT '更新人',
    `update_time`      datetime              DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `remark`           varchar(500)          DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`evaluation_id`),
    UNIQUE INDEX `uk_ticket_id` (`ticket_id`),
    INDEX `idx_evaluator_id` (`evaluator_id`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 100
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_general_ci COMMENT ='工单评价表';
