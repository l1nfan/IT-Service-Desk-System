package com.itsm.web.controller.itsm;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.itsm.common.core.controller.BaseController;
import com.itsm.common.core.page.TableDataInfo;
import com.itsm.common.exception.ServiceException;
import com.itsm.ticket.domain.ticket.ItTicketChangeLog;
import com.itsm.ticket.service.ticket.IItTicketChangeLogService;

@RestController
@RequestMapping("/itsm/change-log")
public class ItTicketChangeLogController extends BaseController
{
    @Autowired
    private IItTicketChangeLogService changeLogService;

    @PreAuthorize("@ss.hasPermi('itsm:ticket:query')")
    @GetMapping("/list")
    public TableDataInfo list(ItTicketChangeLog changeLog)
    {
        if (changeLog.getTicketId() == null)
        {
            throw new ServiceException("ticketId参数不能为空");
        }
        startPage();
        List<ItTicketChangeLog> list = changeLogService.selectChangeLogList(changeLog);
        return getDataTable(list);
    }
}
