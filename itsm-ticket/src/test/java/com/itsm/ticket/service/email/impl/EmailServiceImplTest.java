package com.itsm.ticket.service.email.impl;

import java.lang.reflect.Field;
import java.util.Map;
import jakarta.mail.internet.MimeMessage;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.mail.javamail.JavaMailSender;
import org.thymeleaf.TemplateEngine;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class EmailServiceImplTest
{
    @Mock
    private JavaMailSender mailSender;

    @Mock
    private TemplateEngine templateEngine;

    @InjectMocks
    private EmailServiceImpl emailService;

    @Test
    @DisplayName("sendHtmlMail - mailSender不为null时成功发送HTML邮件")
    void sendHtmlMail_success() throws Exception
    {
        MimeMessage mimeMessage = mock(MimeMessage.class);
        when(mailSender.createMimeMessage()).thenReturn(mimeMessage);
        when(templateEngine.process(eq("email/test-template"), any())).thenReturn("<html>content</html>");

        Map<String, Object> context = Map.of("name", "test");
        emailService.sendHtmlMail("test@example.com", "测试主题", "test-template", context);

        verify(mailSender).send(mimeMessage);
    }

    @Test
    @DisplayName("sendSimpleMail - mailSender不为null时成功发送简单邮件")
    void sendSimpleMail_success() throws Exception
    {
        MimeMessage mimeMessage = mock(MimeMessage.class);
        when(mailSender.createMimeMessage()).thenReturn(mimeMessage);

        emailService.sendSimpleMail("test@example.com", "测试主题", "邮件正文");

        verify(mailSender).send(mimeMessage);
    }

    @Test
    @DisplayName("sendHtmlMail - mailSender为null时不抛异常直接返回")
    void sendHtmlMail_mailSenderNull_skips() throws Exception
    {
        setMailSenderNull();

        emailService.sendHtmlMail("test@example.com", "测试主题", "test-template", Map.of());

        verify(mailSender, never()).send(any(MimeMessage.class));
    }

    @Test
    @DisplayName("sendSimpleMail - mailSender为null时不抛异常直接返回")
    void sendSimpleMail_mailSenderNull_skips() throws Exception
    {
        setMailSenderNull();

        emailService.sendSimpleMail("test@example.com", "测试主题", "邮件正文");

        verify(mailSender, never()).send(any(MimeMessage.class));
    }

    private void setMailSenderNull() throws Exception
    {
        Field field = EmailServiceImpl.class.getDeclaredField("mailSender");
        field.setAccessible(true);
        field.set(emailService, null);
    }
}
