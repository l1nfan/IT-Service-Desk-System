package com.itsm.ticket.service.ticket.impl;

import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.itsm.common.exception.ServiceException;
import com.itsm.common.utils.SecurityUtils;
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.domain.ticket.ItTicketComment;
import com.itsm.ticket.mapper.ticket.ItTicketCommentMapper;
import com.itsm.ticket.mapper.ticket.ItTicketMapper;
import com.itsm.ticket.service.ticket.IItTicketCommentService;
import com.itsm.ticket.event.TicketEvent;
import com.itsm.ticket.enums.TicketStatus;

@Service
public class ItTicketCommentServiceImpl implements IItTicketCommentService
{
    @Autowired
    private ItTicketCommentMapper commentMapper;

    @Autowired
    private ItTicketMapper ticketMapper;

    @Autowired
    private ApplicationEventPublisher eventPublisher;

    @Override
    public ItTicketComment selectCommentById(Long commentId)
    {
        return commentMapper.selectCommentById(commentId);
    }

    @Override
    public List<ItTicketComment> selectCommentList(ItTicketComment comment)
    {
        return commentMapper.selectCommentList(comment);
    }

    @Transactional
    @Override
    public int insertComment(ItTicketComment comment)
    {
        ItTicket ticket = ticketMapper.selectTicketById(comment.getTicketId());
        if (ticket == null)
        {
            throw new ServiceException("工单不存在");
        }
        if (TicketStatus.CLOSED.getCode().equals(ticket.getStatus())
            || TicketStatus.CANCELLED.getCode().equals(ticket.getStatus()))
        {
            throw new ServiceException("已关闭或已取消的工单不能评论");
        }
        comment.setCreateBy(SecurityUtils.getUsername());
        comment.setCreateTime(new Date());
        int rows = commentMapper.insertComment(comment);

        if (rows > 0)
        {
            if (ticket != null)
            {
                eventPublisher.publishEvent(new TicketEvent(this, ticket, "COMMENT",
                        ticket.getStatus(), ticket.getStatus(),
                        SecurityUtils.getUserId(), SecurityUtils.getUsername()));
            }
        }
        return rows;
    }

    @Override
    public int deleteCommentById(Long commentId)
    {
        ItTicketComment existing = commentMapper.selectCommentById(commentId);
        if (existing == null)
        {
            throw new ServiceException("评论不存在");
        }
        String currentUser = SecurityUtils.getUsername();
        if (!currentUser.equals(existing.getCreateBy()) && !SecurityUtils.isAdmin())
        {
            throw new ServiceException("只能删除自己的评论");
        }
        return commentMapper.deleteCommentById(commentId);
    }
}
