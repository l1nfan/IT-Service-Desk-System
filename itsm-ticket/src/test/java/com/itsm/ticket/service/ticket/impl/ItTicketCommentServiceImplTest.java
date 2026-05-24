package com.itsm.ticket.service.ticket.impl;

import java.util.Arrays;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import com.itsm.common.exception.ServiceException;
import com.itsm.ticket.domain.ticket.ItTicketComment;
import com.itsm.ticket.mapper.ticket.ItTicketCommentMapper;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@DisplayName("工单评论服务测试")
class ItTicketCommentServiceImplTest
{
    @Mock
    private ItTicketCommentMapper commentMapper;

    @InjectMocks
    private ItTicketCommentServiceImpl commentService;

    private ItTicketComment comment;

    @BeforeEach
    void setUp()
    {
        comment = new ItTicketComment();
        comment.setCommentId(1L);
        comment.setTicketId(100L);
        comment.setContent("测试评论");
        comment.setCommentType(1);
        comment.setCreateBy("admin");
    }

    @Test
    @DisplayName("查询评论列表")
    void selectCommentList_ReturnsList()
    {
        when(commentMapper.selectCommentList(any())).thenReturn(Arrays.asList(comment));
        List<ItTicketComment> list = commentService.selectCommentList(new ItTicketComment());
        assertEquals(1, list.size());
    }

    @Test
    @DisplayName("查询单个评论")
    void selectCommentById_ReturnsComment()
    {
        when(commentMapper.selectCommentById(1L)).thenReturn(comment);
        ItTicketComment result = commentService.selectCommentById(1L);
        assertNotNull(result);
        assertEquals("测试评论", result.getContent());
    }

    @Test
    @DisplayName("删除不存在的评论抛出异常")
    void deleteCommentById_NotFound_ThrowsException()
    {
        when(commentMapper.selectCommentById(999L)).thenReturn(null);
        assertThrows(ServiceException.class, () -> commentService.deleteCommentById(999L));
    }
}
