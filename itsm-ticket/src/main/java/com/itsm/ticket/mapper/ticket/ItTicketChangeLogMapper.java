package com.itsm.ticket.mapper.ticket;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.itsm.ticket.domain.ticket.ItTicketChangeLog;

@Mapper
public interface ItTicketChangeLogMapper
{
    ItTicketChangeLog selectChangeLogById(Long changeId);

    List<ItTicketChangeLog> selectChangeLogList(ItTicketChangeLog changeLog);

    int insertChangeLog(ItTicketChangeLog changeLog);
}
