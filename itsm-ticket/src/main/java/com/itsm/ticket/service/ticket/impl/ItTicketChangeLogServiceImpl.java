package com.itsm.ticket.service.ticket.impl;

import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.domain.ticket.ItTicketChangeLog;
import com.itsm.ticket.enums.ChangeType;
import com.itsm.ticket.mapper.ticket.ItTicketChangeLogMapper;
import com.itsm.ticket.service.ticket.IItTicketChangeLogService;

@Service
public class ItTicketChangeLogServiceImpl implements IItTicketChangeLogService
{
    private static final String[][] TRACKED_FIELDS = {
        {"priority", "优先级"},
        {"assigneeId", "处理人"},
        {"categoryId", "分类"},
        {"status", "状态"},
        {"title", "标题"},
        {"description", "描述"}
    };

    @Autowired
    private ItTicketChangeLogMapper changeLogMapper;

    @Override
    public ItTicketChangeLog selectChangeLogById(Long changeId)
    {
        return changeLogMapper.selectChangeLogById(changeId);
    }

    @Override
    public List<ItTicketChangeLog> selectChangeLogList(ItTicketChangeLog changeLog)
    {
        return changeLogMapper.selectChangeLogList(changeLog);
    }

    @Override
    public void recordChange(Long ticketId, String fieldName, String fieldLabel,
                             String oldValue, String newValue, String changeBy)
    {
        ItTicketChangeLog log = new ItTicketChangeLog();
        log.setTicketId(ticketId);
        log.setFieldName(fieldName);
        log.setFieldLabel(fieldLabel);
        log.setOldValue(oldValue);
        log.setNewValue(newValue);
        log.setChangeType(ChangeType.UPDATE.getCode());
        log.setChangeBy(changeBy);
        log.setChangeTime(new Date());
        changeLogMapper.insertChangeLog(log);
    }

    @Override
    public void detectAndRecordChanges(ItTicket oldTicket, ItTicket newTicket, String changeBy)
    {
        for (String[] field : TRACKED_FIELDS)
        {
            String fieldName = field[0];
            String fieldLabel = field[1];
            String oldValue = getFieldValue(oldTicket, fieldName);
            String newValue = getFieldValue(newTicket, fieldName);
            if (oldValue == null && newValue == null) continue;
            if (oldValue != null && oldValue.equals(newValue)) continue;
            recordChange(oldTicket.getTicketId(), fieldName, fieldLabel, oldValue, newValue, changeBy);
        }
    }

    private String getFieldValue(ItTicket ticket, String fieldName)
    {
        return switch (fieldName)
        {
            case "priority" -> ticket.getPriority() != null ? ticket.getPriority().toString() : null;
            case "assigneeId" -> ticket.getAssigneeId() != null ? ticket.getAssigneeId().toString() : null;
            case "categoryId" -> ticket.getCategoryId() != null ? ticket.getCategoryId().toString() : null;
            case "status" -> ticket.getStatus();
            case "title" -> ticket.getTitle();
            case "description" -> ticket.getDescription();
            default -> null;
        };
    }
}
