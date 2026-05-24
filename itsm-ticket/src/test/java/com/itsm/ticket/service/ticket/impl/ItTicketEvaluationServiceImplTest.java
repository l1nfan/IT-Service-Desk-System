package com.itsm.ticket.service.ticket.impl;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockedStatic;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;
import com.itsm.common.exception.ServiceException;
import com.itsm.common.utils.SecurityUtils;
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.domain.ticket.ItTicketEvaluation;
import com.itsm.ticket.enums.TicketStatus;
import com.itsm.ticket.mapper.ticket.ItTicketEvaluationMapper;
import com.itsm.ticket.mapper.ticket.ItTicketMapper;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@DisplayName("工单评价服务测试")
class ItTicketEvaluationServiceImplTest
{
    @Mock
    private ItTicketEvaluationMapper evaluationMapper;

    @Mock
    private ItTicketMapper ticketMapper;

    @Mock
    private ApplicationEventPublisher eventPublisher;

    @InjectMocks
    private ItTicketEvaluationServiceImpl evaluationService;

    private ItTicket closedTicket;
    private ItTicketEvaluation evaluation;

    @BeforeEach
    void setUp()
    {
        closedTicket = new ItTicket();
        closedTicket.setTicketId(1L);
        closedTicket.setStatus(TicketStatus.CLOSED.getCode());

        evaluation = new ItTicketEvaluation();
        evaluation.setTicketId(1L);
        evaluation.setSatisfaction(4);
        evaluation.setContent("满意");
    }

    @Test
    @DisplayName("已关闭工单可评价")
    void insertEvaluation_ClosedTicket_Success()
    {
        try (MockedStatic<SecurityUtils> securityMock = mockStatic(SecurityUtils.class))
        {
            securityMock.when(SecurityUtils::getUserId).thenReturn(1L);
            securityMock.when(SecurityUtils::getUsername).thenReturn("admin");

            when(ticketMapper.selectTicketById(1L)).thenReturn(closedTicket);
            when(evaluationMapper.selectEvaluationByTicketId(1L)).thenReturn(null);
            when(evaluationMapper.insertEvaluation(any())).thenReturn(1);

            int rows = evaluationService.insertEvaluation(evaluation);
            assertEquals(1, rows);
        }
    }

    @Test
    @DisplayName("非已关闭工单评价抛异常")
    void insertEvaluation_NotClosed_ThrowsException()
    {
        ItTicket draftTicket = new ItTicket();
        draftTicket.setTicketId(2L);
        draftTicket.setStatus(TicketStatus.DRAFT.getCode());
        when(ticketMapper.selectTicketById(2L)).thenReturn(draftTicket);
        evaluation.setTicketId(2L);

        assertThrows(ServiceException.class, () -> evaluationService.insertEvaluation(evaluation));
    }

    @Test
    @DisplayName("重复评价抛异常")
    void insertEvaluation_Duplicate_ThrowsException()
    {
        when(ticketMapper.selectTicketById(1L)).thenReturn(closedTicket);
        when(evaluationMapper.selectEvaluationByTicketId(1L)).thenReturn(evaluation);

        assertThrows(ServiceException.class, () -> evaluationService.insertEvaluation(evaluation));
    }
}
