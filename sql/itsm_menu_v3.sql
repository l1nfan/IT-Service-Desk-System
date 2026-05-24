-- IT运维工单管理系统 - 迭代3菜单与权限数据
-- 新增：知识库管理、工单评论/评价权限
-- 依赖：迭代1/2菜单数据已存在

-- 获取IT运维工单一级菜单ID
SET @itsm_parent_id = (SELECT `menu_id` FROM `sys_menu` WHERE `menu_name` = 'IT运维工单' AND `parent_id` = 0 LIMIT 1);

-- =====================================================================
-- 知识库管理
-- =====================================================================
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
                        `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`,
                        `create_time`)
VALUES ('知识库', @itsm_parent_id, 7, 'knowledge', 'itsm/knowledge/index', NULL, 'ItsmKnowledge', 1, 0, 'C', '0', '0',
        'itsm:knowledge:list', 'notebook', 'admin', NOW());

SET @knowledge_menu_id = LAST_INSERT_ID();

INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
                        `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`,
                        `create_time`)
VALUES ('知识查询', @knowledge_menu_id, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:query', '#',
        'admin', NOW()),
       ('知识新增', @knowledge_menu_id, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:add', '#',
        'admin', NOW()),
       ('知识修改', @knowledge_menu_id, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:edit', '#',
        'admin', NOW()),
       ('知识删除', @knowledge_menu_id, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:remove', '#',
        'admin', NOW()),
       ('知识审核', @knowledge_menu_id, 5, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:review', '#',
        'admin', NOW()),
       ('知识发布', @knowledge_menu_id, 6, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:publish', '#',
        'admin', NOW());

-- =====================================================================
-- 工单评论权限（按钮级，在工单详情页使用）
-- =====================================================================
-- 获取工单管理菜单ID
SET @ticket_menu_id = (SELECT `menu_id` FROM `sys_menu` WHERE `menu_name` = '工单管理' AND `parent_id` = @itsm_parent_id LIMIT 1);

INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
                        `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`,
                        `create_time`)
VALUES ('评论列表', @ticket_menu_id, 10, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:list', '#',
        'admin', NOW()),
       ('评论新增', @ticket_menu_id, 11, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:add', '#',
        'admin', NOW()),
       ('评论删除', @ticket_menu_id, 12, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:remove', '#',
        'admin', NOW());

-- =====================================================================
-- 工单评价权限（按钮级，在工单详情页使用）
-- =====================================================================
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
                        `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`,
                        `create_time`)
VALUES ('评价列表', @ticket_menu_id, 13, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:list', '#',
        'admin', NOW()),
       ('评价新增', @ticket_menu_id, 14, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:add', '#',
        'admin', NOW()),
       ('评价查询', @ticket_menu_id, 15, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:query', '#',
        'admin', NOW());

-- =====================================================================
-- 迭代3新增字典数据
-- =====================================================================

-- 知识文章状态
INSERT INTO `sys_dict_type` (`dict_name`, `dict_type`, `status`, `create_by`, `create_time`)
VALUES ('知识文章状态', 'itsm_knowledge_status', '0', 'admin', NOW());

SET @knowledge_status_type_id = LAST_INSERT_ID();

INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`,
                             `is_default`, `status`, `create_by`, `create_time`)
VALUES (1, '草稿', 'DRAFT', 'itsm_knowledge_status', '', 'default', 'N', '0', 'admin', NOW()),
       (2, '待审核', 'PENDING_REVIEW', 'itsm_knowledge_status', '', 'warning', 'N', '0', 'admin', NOW()),
       (3, '已发布', 'PUBLISHED', 'itsm_knowledge_status', '', 'success', 'N', '0', 'admin', NOW()),
       (4, '已归档', 'ARCHIVED', 'itsm_knowledge_status', '', 'info', 'N', '0', 'admin', NOW());

-- =====================================================================
-- 迭代3缺陷修复 - 通知表增加重试次数字段和模板名字段
-- =====================================================================

ALTER TABLE `it_notification` ADD COLUMN `retry_count` int NOT NULL DEFAULT 0 COMMENT '重试次数' AFTER `create_time`;
ALTER TABLE `it_notification` ADD COLUMN `template_name` varchar(100) DEFAULT NULL COMMENT '邮件模板名称' AFTER `retry_count`;
