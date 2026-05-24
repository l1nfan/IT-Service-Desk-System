-- 迭代3补丁：注册邮件重试定时任务
-- 每10分钟扫描FAILED状态邮件通知，自动重试发送（最多3次）

INSERT INTO `sys_job` VALUES (5, '邮件重试任务', 'DEFAULT', 'emailRetryJob.retryFailedEmails()', '0 0/10 * * * ?', '3', '1', '0', 'admin', '2026-05-23 00:00:00', '', NULL, '每10分钟扫描失败邮件通知，自动重试发送');

-- 添加模板上下文字段，用于邮件重试时恢复模板变量
ALTER TABLE `it_notification`
    ADD COLUMN `template_context` text DEFAULT NULL COMMENT '邮件模板上下文JSON' AFTER `template_name`;
