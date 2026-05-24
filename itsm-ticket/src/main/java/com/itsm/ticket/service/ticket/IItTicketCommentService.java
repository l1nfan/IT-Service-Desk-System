package com.itsm.ticket.service.ticket;

import java.util.List;
import com.itsm.ticket.domain.ticket.ItTicketComment;

public interface IItTicketCommentService
{
    ItTicketComment selectCommentById(Long commentId);

    List<ItTicketComment> selectCommentList(ItTicketComment comment);

    int insertComment(ItTicketComment comment);

    int deleteCommentById(Long commentId);
}
