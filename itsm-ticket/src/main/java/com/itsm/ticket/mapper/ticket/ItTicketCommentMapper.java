package com.itsm.ticket.mapper.ticket;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.itsm.ticket.domain.ticket.ItTicketComment;

@Mapper
public interface ItTicketCommentMapper
{
    ItTicketComment selectCommentById(Long commentId);

    List<ItTicketComment> selectCommentList(ItTicketComment comment);

    int insertComment(ItTicketComment comment);

    int updateComment(ItTicketComment comment);

    int deleteCommentById(Long commentId);
}
