-- IT运维工单管理系统 - 工单变更记录表（迭代3）
-- 依赖：it_ticket 表已存在

-- =====================================================================
-- 工单变更记录表
-- =====================================================================
DROP TABLE IF EXISTS `it_ticket_change_log`;
CREATE TABLE `it_ticket_change_log`
(
    `change_id`   bigint(20)   NOT NULL AUTO_INCREMENT COMMENT '变更ID',
    `ticket_id`   bigint(20)   NOT NULL COMMENT '工单ID',
    `field_name`  varchar(100) NOT NULL COMMENT '变更字段名',
    `field_label` varchar(100) NOT NULL COMMENT '字段中文名',
    `old_value`   text                  DEFAULT NULL COMMENT '变更前值',
    `new_value`   text                  DEFAULT NULL COMMENT '变更后值',
    `change_type` varchar(20)  NOT NULL DEFAULT 'UPDATE' COMMENT '变更类型（UPDATE/ADD/REMOVE）',
    `change_by`   varchar(64)  NOT NULL COMMENT '变更人',
    `change_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '变更时间',
    PRIMARY KEY (`change_id`),
    INDEX `idx_ticket_id` (`ticket_id`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 100
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_general_ci COMMENT ='工单变更记录表';
