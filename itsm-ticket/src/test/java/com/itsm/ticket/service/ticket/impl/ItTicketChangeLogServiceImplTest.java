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
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.domain.ticket.ItTicketChangeLog;
import com.itsm.ticket.mapper.ticket.ItTicketChangeLogMapper;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@DisplayName("工单变更追踪服务测试")
class ItTicketChangeLogServiceImplTest
{
    @Mock
    private ItTicketChangeLogMapper changeLogMapper;

    @InjectMocks
    private ItTicketChangeLogServiceImpl changeLogService;

    @Test
    @DisplayName("字段变更检测并记录")
    void detectAndRecordChanges_FieldsChanged_RecordsChanges()
    {
        ItTicket oldTicket = new ItTicket();
        oldTicket.setTicketId(1L);
        oldTicket.setPriority(3);
        oldTicket.setTitle("旧标题");

        ItTicket newTicket = new ItTicket();
        newTicket.setTicketId(1L);
        newTicket.setPriority(1);
        newTicket.setTitle("新标题");

        when(changeLogMapper.insertChangeLog(any())).thenReturn(1);

        changeLogService.detectAndRecordChanges(oldTicket, newTicket, "admin");

        verify(changeLogMapper, atLeastOnce()).insertChangeLog(any(ItTicketChangeLog.class));
    }

    @Test
    @DisplayName("无变更不记录")
    void detectAndRecordChanges_NoChanges_NoRecords()
    {
        ItTicket oldTicket = new ItTicket();
        oldTicket.setTicketId(1L);
        oldTicket.setPriority(3);
        oldTicket.setTitle("相同标题");

        ItTicket newTicket = new ItTicket();
        newTicket.setTicketId(1L);
        newTicket.setPriority(3);
        newTicket.setTitle("相同标题");

        changeLogService.detectAndRecordChanges(oldTicket, newTicket, "admin");

        verify(changeLogMapper, never()).insertChangeLog(any());
    }
}
