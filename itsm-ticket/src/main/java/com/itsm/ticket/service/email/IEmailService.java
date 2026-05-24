package com.itsm.ticket.service.email;

import java.util.Map;

public interface IEmailService
{
    void sendHtmlMail(String to, String subject, String templateName, Map<String, Object> context);

    void sendSimpleMail(String to, String subject, String text);
}
