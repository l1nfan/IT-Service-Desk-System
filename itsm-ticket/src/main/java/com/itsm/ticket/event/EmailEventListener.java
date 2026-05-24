package com.itsm.ticket.event;

import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Component;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.transaction.event.TransactionalEventListener;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.itsm.common.core.domain.entity.SysUser;
import com.itsm.ticket.domain.ticket.ItNotification;
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.service.email.IEmailService;
import com.itsm.ticket.service.ticket.IItNotificationService;
import com.itsm.system.service.ISysUserService;

@Component
public class EmailEventListener
{
    private static final Logger log = LoggerFactory.getLogger(EmailEventListener.class);

    @Autowired
    private IEmailService emailService;

    @Autowired
    private IItNotificationService notificationService;

    @Autowired
    private ISysUserService userService;

    @Async
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    public void handleTicketEvent(TicketEvent event)
    {
        ItTicket ticket = event.getTicket();
        String action = event.getAction();

        if ("ASSIGN".equals(action))
        {
            sendAssignEmail(ticket, event);
        }
        else if ("RESOLVE".equals(action))
        {
            sendResolveEmail(ticket, event);
        }
        else if ("COMMENT".equals(action))
        {
            sendCommentEmail(ticket, event);
        }
        else if ("EVALUATE".equals(action))
        {
            sendEvaluateEmail(ticket, event);
        }
        else if ("REJECT".equals(action))
        {
            sendRejectEmail(ticket, event);
        }
        else if ("CLOSE".equals(action))
        {
            sendCloseEmail(ticket, event);
        }
    }

    private void sendAssignEmail(ItTicket ticket, TicketEvent event)
    {
        if (ticket.getAssigneeId() == null) return;
        SysUser user = userService.selectUserById(ticket.getAssigneeId());
        if (user == null || user.getEmail() == null || user.getEmail().isEmpty()) return;

        String title = "工单分配通知: " + ticket.getTitle();
        Map<String, Object> ctx = new HashMap<>();
        ctx.put("ticket", ticket);
        ctx.put("userName", user.getUserName());
        ctx.put("operatorName", event.getOperatorName());

        try
        {
            emailService.sendHtmlMail(user.getEmail(), title, "ticket-assigned", ctx);
            recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-assigned", ctx);
        }
        catch (Exception e)
        {
            log.error("分配邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
            recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-assigned", ctx);
        }
    }

    private void sendResolveEmail(ItTicket ticket, TicketEvent event)
    {
        if (ticket.getCreatorId() == null) return;
        SysUser user = userService.selectUserById(ticket.getCreatorId());
        if (user == null || user.getEmail() == null || user.getEmail().isEmpty()) return;

        String title = "工单已解决: " + ticket.getTitle();
        Map<String, Object> ctx = new HashMap<>();
        ctx.put("ticket", ticket);
        ctx.put("userName", user.getUserName());
        ctx.put("operatorName", event.getOperatorName());

        try
        {
            emailService.sendHtmlMail(user.getEmail(), title, "ticket-resolved", ctx);
            recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-resolved", ctx);
        }
        catch (Exception e)
        {
            log.error("解决邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
            recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-resolved", ctx);
        }
    }

    private void recordEmailLog(ItTicket ticket, TicketEvent event, String to, String title, String status, String templateName, Map<String, Object> ctx)
    {
        ItNotification notification = new ItNotification();
        notification.setTitle(title);
        notification.setContent("收件人: " + to);
        notification.setNotificationType("EMAIL");
        notification.setBusinessId(ticket.getTicketId());
        notification.setBusinessType("TICKET");
        notification.setReceiverId(ticket.getAssigneeId() != null ? ticket.getAssigneeId() : ticket.getCreatorId());
        notification.setSenderId(event.getOperatorId());
        notification.setSendStatus(status);
        notification.setSendTime(new Date());
        notification.setTemplateName(templateName);
        if (ctx != null)
        {
            try
            {
                notification.setTemplateContext(new ObjectMapper().writeValueAsString(ctx));
            }
            catch (Exception e)
            {
                log.warn("序列化模板上下文失败", e);
            }
        }
        notificationService.insertNotification(notification);
    }

    private void sendCommentEmail(ItTicket ticket, TicketEvent event)
    {
        Long operatorId = event.getOperatorId();
        if (ticket.getAssigneeId() != null && !ticket.getAssigneeId().equals(operatorId))
        {
            SysUser user = userService.selectUserById(ticket.getAssigneeId());
            if (user != null && user.getEmail() != null && !user.getEmail().isEmpty())
            {
                String title = "工单有新评论: " + ticket.getTitle();
                Map<String, Object> ctx = new HashMap<>();
                ctx.put("ticket", ticket);
                ctx.put("userName", user.getUserName());
                ctx.put("operatorName", event.getOperatorName());
                try
                {
                    emailService.sendHtmlMail(user.getEmail(), title, "ticket-comment", ctx);
                    recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-comment", ctx);
                }
                catch (Exception e)
                {
                    log.error("评论邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
                    recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-comment", ctx);
                }
            }
        }
        if (ticket.getCreatorId() != null && !ticket.getCreatorId().equals(operatorId))
        {
            SysUser user = userService.selectUserById(ticket.getCreatorId());
            if (user != null && user.getEmail() != null && !user.getEmail().isEmpty())
            {
                String title = "您的工单有新评论: " + ticket.getTitle();
                Map<String, Object> ctx = new HashMap<>();
                ctx.put("ticket", ticket);
                ctx.put("userName", user.getUserName());
                ctx.put("operatorName", event.getOperatorName());
                try
                {
                    emailService.sendHtmlMail(user.getEmail(), title, "ticket-comment", ctx);
                    recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-comment", ctx);
                }
                catch (Exception e)
                {
                    log.error("评论邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
                    recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-comment", ctx);
                }
            }
        }
    }

    private void sendEvaluateEmail(ItTicket ticket, TicketEvent event)
    {
        Long receiverId = ticket.getAssigneeId();
        if (receiverId == null) return;
        SysUser user = userService.selectUserById(receiverId);
        if (user == null || user.getEmail() == null || user.getEmail().isEmpty()) return;

        String title = "低评分评价提醒: " + ticket.getTitle();
        Map<String, Object> ctx = new HashMap<>();
        ctx.put("ticket", ticket);
        ctx.put("userName", user.getUserName());
        ctx.put("operatorName", event.getOperatorName());
        try
        {
            emailService.sendHtmlMail(user.getEmail(), title, "ticket-evaluation", ctx);
            recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-evaluation", ctx);
        }
        catch (Exception e)
        {
            log.error("评价邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
            recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-evaluation", ctx);
        }
    }

    private void sendRejectEmail(ItTicket ticket, TicketEvent event)
    {
        if (ticket.getCreatorId() == null) return;
        SysUser user = userService.selectUserById(ticket.getCreatorId());
        if (user == null || user.getEmail() == null || user.getEmail().isEmpty()) return;

        String title = "工单已驳回: " + ticket.getTitle();
        Map<String, Object> ctx = new HashMap<>();
        ctx.put("ticket", ticket);
        ctx.put("userName", user.getUserName());
        ctx.put("operatorName", event.getOperatorName());
        try
        {
            emailService.sendHtmlMail(user.getEmail(), title, "ticket-rejected", ctx);
            recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-rejected", ctx);
        }
        catch (Exception e)
        {
            log.error("驳回邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
            recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-rejected", ctx);
        }
    }

    private void sendCloseEmail(ItTicket ticket, TicketEvent event)
    {
        if (ticket.getCreatorId() == null) return;
        SysUser user = userService.selectUserById(ticket.getCreatorId());
        if (user == null || user.getEmail() == null || user.getEmail().isEmpty()) return;

        String title = "工单已关闭: " + ticket.getTitle();
        Map<String, Object> ctx = new HashMap<>();
        ctx.put("ticket", ticket);
        ctx.put("userName", user.getUserName());
        ctx.put("operatorName", event.getOperatorName());
        try
        {
            emailService.sendHtmlMail(user.getEmail(), title, "ticket-closed", ctx);
            recordEmailLog(ticket, event, user.getEmail(), title, "SENT", "ticket-closed", ctx);
        }
        catch (Exception e)
        {
            log.error("关闭邮件发送失败: ticketId={}, to={}", ticket.getTicketId(), user.getEmail(), e);
            recordEmailLog(ticket, event, user.getEmail(), title, "FAILED", "ticket-closed", ctx);
        }
    }
}
