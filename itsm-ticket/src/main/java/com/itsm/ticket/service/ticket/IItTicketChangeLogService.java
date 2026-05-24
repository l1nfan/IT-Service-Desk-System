package com.itsm.ticket.service.ticket;

import java.util.List;
import com.itsm.ticket.domain.ticket.ItTicketChangeLog;
import com.itsm.ticket.domain.ticket.ItTicket;

public interface IItTicketChangeLogService
{
    ItTicketChangeLog selectChangeLogById(Long changeId);

    List<ItTicketChangeLog> selectChangeLogList(ItTicketChangeLog changeLog);

    void recordChange(Long ticketId, String fieldName, String fieldLabel,
                      String oldValue, String newValue, String changeBy);

    void detectAndRecordChanges(ItTicket oldTicket, ItTicket newTicket, String changeBy);
}
