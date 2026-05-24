package com.itsm.ticket.service.knowledge.impl;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockedStatic;
import org.mockito.junit.jupiter.MockitoExtension;
import com.itsm.common.exception.ServiceException;
import com.itsm.common.utils.SecurityUtils;
import com.itsm.ticket.domain.knowledge.ItKnowledge;
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.enums.KnowledgeStatus;
import com.itsm.ticket.enums.TicketStatus;
import com.itsm.ticket.mapper.knowledge.ItKnowledgeMapper;
import com.itsm.ticket.service.knowledge.IItKnowledgeTagService;
import com.itsm.ticket.service.ticket.IItTicketService;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@DisplayName("知识库服务测试")
class ItKnowledgeServiceImplTest
{
    @Mock
    private ItKnowledgeMapper knowledgeMapper;

    @Mock
    private IItKnowledgeTagService tagService;

    @Mock
    private IItTicketService ticketService;

    @InjectMocks
    private ItKnowledgeServiceImpl knowledgeService;

    private ItKnowledge draftKnowledge;

    @BeforeEach
    void setUp()
    {
        draftKnowledge = new ItKnowledge();
        draftKnowledge.setKnowledgeId(1L);
        draftKnowledge.setTitle("测试文章");
        draftKnowledge.setStatus(KnowledgeStatus.DRAFT.getCode());
    }

    @Test
    @DisplayName("草稿可提交审核")
    void submitForReview_Draft_Success()
    {
        try (MockedStatic<SecurityUtils> securityMock = mockStatic(SecurityUtils.class))
        {
            securityMock.when(SecurityUtils::getUsername).thenReturn("admin");
            when(knowledgeMapper.selectKnowledgeById(1L)).thenReturn(draftKnowledge);
            when(knowledgeMapper.updateKnowledge(any())).thenReturn(1);

            int rows = knowledgeService.submitForReview(1L);
            assertEquals(1, rows);
        }
    }

    @Test
    @DisplayName("非草稿提交审核抛异常")
    void submitForReview_NotDraft_ThrowsException()
    {
        ItKnowledge published = new ItKnowledge();
        published.setKnowledgeId(2L);
        published.setStatus(KnowledgeStatus.PUBLISHED.getCode());
        when(knowledgeMapper.selectKnowledgeById(2L)).thenReturn(published);

        assertThrows(ServiceException.class, () -> knowledgeService.submitForReview(2L));
    }

    @Test
    @DisplayName("待审核可发布")
    void publish_PendingReview_Success()
    {
        try (MockedStatic<SecurityUtils> securityMock = mockStatic(SecurityUtils.class))
        {
            securityMock.when(SecurityUtils::getUserId).thenReturn(1L);
            securityMock.when(SecurityUtils::getUsername).thenReturn("admin");
            ItKnowledge pending = new ItKnowledge();
            pending.setKnowledgeId(1L);
            pending.setStatus(KnowledgeStatus.PENDING_REVIEW.getCode());
            when(knowledgeMapper.selectKnowledgeById(1L)).thenReturn(pending);
            when(knowledgeMapper.updateKnowledge(any())).thenReturn(1);

            int rows = knowledgeService.publish(1L);
            assertEquals(1, rows);
        }
    }

    @Test
    @DisplayName("已发布可归档")
    void archive_Published_Success()
    {
        try (MockedStatic<SecurityUtils> securityMock = mockStatic(SecurityUtils.class))
        {
            securityMock.when(SecurityUtils::getUsername).thenReturn("admin");
            ItKnowledge published = new ItKnowledge();
            published.setKnowledgeId(1L);
            published.setStatus(KnowledgeStatus.PUBLISHED.getCode());
            when(knowledgeMapper.selectKnowledgeById(1L)).thenReturn(published);
            when(knowledgeMapper.updateKnowledge(any())).thenReturn(1);

            int rows = knowledgeService.archive(1L);
            assertEquals(1, rows);
        }
    }

    @Test
    @DisplayName("已发布不可重复发布")
    void publish_AlreadyPublished_ThrowsException()
    {
        ItKnowledge published = new ItKnowledge();
        published.setKnowledgeId(1L);
        published.setStatus(KnowledgeStatus.PUBLISHED.getCode());
        when(knowledgeMapper.selectKnowledgeById(1L)).thenReturn(published);

        assertThrows(ServiceException.class, () -> knowledgeService.publish(1L));
    }

    @Test
    @DisplayName("从已关闭工单生成知识文章")
    void generateFromTicket_ClosedTicket_Success()
    {
        try (MockedStatic<SecurityUtils> securityMock = mockStatic(SecurityUtils.class))
        {
            securityMock.when(SecurityUtils::getUserId).thenReturn(1L);
            securityMock.when(SecurityUtils::getUsername).thenReturn("admin");
            ItTicket ticket = new ItTicket();
            ticket.setTicketId(100L);
            ticket.setTitle("网络故障修复");
            ticket.setDescription("网络连接异常，已修复路由配置");
            ticket.setCategoryId(1L);
            ticket.setStatus(TicketStatus.CLOSED.getCode());
            when(ticketService.selectTicketById(100L)).thenReturn(ticket);
            when(knowledgeMapper.insertKnowledge(any())).thenReturn(1);

            ItKnowledge result = knowledgeService.generateFromTicket(100L);
            assertNotNull(result);
            assertEquals("[知识沉淀] 网络故障修复", result.getTitle());
            assertEquals("网络连接异常，已修复路由配置", result.getContent());
            assertEquals(KnowledgeStatus.DRAFT.getCode(), result.getStatus());
            assertEquals(100L, result.getSourceTicketId());
        }
    }

    @Test
    @DisplayName("非关闭工单生成知识文章抛异常")
    void generateFromTicket_NotClosed_ThrowsException()
    {
        ItTicket ticket = new ItTicket();
        ticket.setTicketId(100L);
        ticket.setStatus(TicketStatus.PROCESSING.getCode());
        when(ticketService.selectTicketById(100L)).thenReturn(ticket);

        assertThrows(ServiceException.class, () -> knowledgeService.generateFromTicket(100L));
    }

    @Test
    @DisplayName("不存在工单生成知识文章抛异常")
    void generateFromTicket_NotFound_ThrowsException()
    {
        when(ticketService.selectTicketById(999L)).thenReturn(null);
        assertThrows(ServiceException.class, () -> knowledgeService.generateFromTicket(999L));
    }
}
