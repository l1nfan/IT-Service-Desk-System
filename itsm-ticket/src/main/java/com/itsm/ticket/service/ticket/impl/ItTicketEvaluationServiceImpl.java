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
import com.itsm.ticket.domain.ticket.ItTicketEvaluation;
import com.itsm.ticket.enums.TicketStatus;
import com.itsm.ticket.event.TicketEvent;
import com.itsm.ticket.mapper.ticket.ItTicketEvaluationMapper;
import com.itsm.ticket.mapper.ticket.ItTicketMapper;
import com.itsm.ticket.service.ticket.IItTicketEvaluationService;

@Service
public class ItTicketEvaluationServiceImpl implements IItTicketEvaluationService
{
    @Autowired
    private ItTicketEvaluationMapper evaluationMapper;

    @Autowired
    private ItTicketMapper ticketMapper;

    @Autowired
    private ApplicationEventPublisher eventPublisher;

    @Override
    public ItTicketEvaluation selectEvaluationById(Long evaluationId)
    {
        return evaluationMapper.selectEvaluationById(evaluationId);
    }

    @Override
    public ItTicketEvaluation selectEvaluationByTicketId(Long ticketId)
    {
        return evaluationMapper.selectEvaluationByTicketId(ticketId);
    }

    @Override
    public List<ItTicketEvaluation> selectEvaluationList(ItTicketEvaluation evaluation)
    {
        return evaluationMapper.selectEvaluationList(evaluation);
    }

    @Transactional
    @Override
    public int insertEvaluation(ItTicketEvaluation evaluation)
    {
        ItTicket ticket = ticketMapper.selectTicketById(evaluation.getTicketId());
        if (ticket == null)
        {
            throw new ServiceException("工单不存在");
        }
        if (!TicketStatus.CLOSED.getCode().equals(ticket.getStatus()))
        {
            throw new ServiceException("只有已关闭的工单才能评价");
        }
        if (!SecurityUtils.getUserId().equals(ticket.getCreatorId()))
        {
            throw new ServiceException("只有工单创建人才能评价");
        }
        ItTicketEvaluation existing = evaluationMapper.selectEvaluationByTicketId(evaluation.getTicketId());
        if (existing != null)
        {
            throw new ServiceException("该工单已评价，不可重复评价");
        }
        evaluation.setEvaluatorId(SecurityUtils.getUserId());
        evaluation.setEvaluateTime(new Date());
        evaluation.setCreateBy(SecurityUtils.getUsername());
        evaluation.setCreateTime(new Date());
        int rows = evaluationMapper.insertEvaluation(evaluation);

        if (rows > 0 && evaluation.getSatisfaction() != null && evaluation.getSatisfaction() <= 2)
        {
            eventPublisher.publishEvent(new TicketEvent(this, ticket, "EVALUATE",
                    ticket.getStatus(), ticket.getStatus(),
                    SecurityUtils.getUserId(), SecurityUtils.getUsername()));
        }
        return rows;
    }

    @Override
    public int deleteEvaluationById(Long evaluationId)
    {
        return evaluationMapper.deleteEvaluationById(evaluationId);
    }
}
