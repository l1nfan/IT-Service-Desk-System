package com.itsm.quartz.task;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.itsm.ticket.domain.ticket.ItNotification;
import com.itsm.ticket.service.email.IEmailService;
import com.itsm.ticket.service.ticket.IItNotificationService;

@Component("emailRetryJob")
public class EmailRetryJob
{
    private static final Logger log = LoggerFactory.getLogger(EmailRetryJob.class);
    private static final int MAX_RETRY_COUNT = 3;

    @Autowired
    private IItNotificationService notificationService;

    @Autowired(required = false)
    private IEmailService emailService;

    private final ObjectMapper objectMapper = new ObjectMapper();

    public void retryFailedEmails()
    {
        if (emailService == null)
        {
            return;
        }
        log.info("邮件重试任务开始执行...");
        ItNotification query = new ItNotification();
        query.setNotificationType("EMAIL");
        query.setSendStatus("FAILED");
        List<ItNotification> failedList = notificationService.selectNotificationList(query);
        int count = 0;
        for (ItNotification n : failedList)
        {
            if (n.getRetryCount() != null && n.getRetryCount() >= MAX_RETRY_COUNT)
            {
                continue;
            }
            if (count >= 10)
            {
                break;
            }
            try
            {
                String templateName = n.getTemplateName();
                String to = n.getContent() != null ? n.getContent().replace("收件人: ", "") : "";
                if (templateName != null && !templateName.isEmpty())
                {
                    Map<String, Object> ctx = deserializeContext(n.getTemplateContext());
                    if (ctx == null)
                    {
                        ctx = new HashMap<>();
                        ctx.put("ticketNo", n.getBusinessId());
                        ctx.put("retry", true);
                    }
                    else
                    {
                        ctx.put("retry", true);
                    }
                    emailService.sendHtmlMail(to, n.getTitle(), templateName, ctx);
                }
                else
                {
                    emailService.sendSimpleMail(
                        to,
                        n.getTitle(),
                        "此邮件为重试发送，请登录系统查看工单详情"
                    );
                }
                notificationService.updateNotificationStatus(n.getNotificationId(), "SENT");
                log.info("邮件重试成功: notificationId={}", n.getNotificationId());
                count++;
            }
            catch (Exception e)
            {
                log.warn("邮件重试失败: notificationId={}", n.getNotificationId(), e);
                notificationService.incrementRetryCount(n.getNotificationId());
            }
        }
        log.info("邮件重试任务完成, 处理数: {}", count);
    }

    @SuppressWarnings("unchecked")
    private Map<String, Object> deserializeContext(String json)
    {
        if (json == null || json.isEmpty())
        {
            return null;
        }
        try
        {
            return objectMapper.readValue(json, new TypeReference<Map<String, Object>>() {});
        }
        catch (Exception e)
        {
            log.warn("反序列化模板上下文失败: {}", json, e);
            return null;
        }
    }
}
