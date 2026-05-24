package com.itsm.web.controller.itsm;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.itsm.common.annotation.Log;
import com.itsm.common.core.controller.BaseController;
import com.itsm.common.core.domain.AjaxResult;
import com.itsm.common.core.page.TableDataInfo;
import com.itsm.common.enums.BusinessType;
import com.itsm.ticket.domain.ticket.ItTicketEvaluation;
import com.itsm.ticket.service.ticket.IItTicketEvaluationService;

@RestController
@RequestMapping("/itsm/evaluation")
public class ItTicketEvaluationController extends BaseController
{
    @Autowired
    private IItTicketEvaluationService evaluationService;

    @PreAuthorize("@ss.hasPermi('itsm:evaluation:list')")
    @GetMapping("/list")
    public TableDataInfo list(ItTicketEvaluation evaluation)
    {
        startPage();
        List<ItTicketEvaluation> list = evaluationService.selectEvaluationList(evaluation);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('itsm:evaluation:query')")
    @GetMapping(value = "/{evaluationId}")
    public AjaxResult getInfo(@PathVariable Long evaluationId)
    {
        return success(evaluationService.selectEvaluationById(evaluationId));
    }

    @PreAuthorize("@ss.hasPermi('itsm:evaluation:query')")
    @GetMapping(value = "/ticket/{ticketId}")
    public AjaxResult getByTicket(@PathVariable Long ticketId)
    {
        return success(evaluationService.selectEvaluationByTicketId(ticketId));
    }

    @Log(title = "工单评价", businessType = BusinessType.INSERT)
    @PreAuthorize("@ss.hasPermi('itsm:evaluation:add')")
    @PostMapping
    public AjaxResult add(@Validated @RequestBody ItTicketEvaluation evaluation)
    {
        return toAjax(evaluationService.insertEvaluation(evaluation));
    }
}
