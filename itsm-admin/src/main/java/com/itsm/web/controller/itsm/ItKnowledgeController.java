package com.itsm.web.controller.itsm;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.itsm.common.annotation.Log;
import com.itsm.common.core.controller.BaseController;
import com.itsm.common.core.domain.AjaxResult;
import com.itsm.common.core.page.TableDataInfo;
import com.itsm.common.enums.BusinessType;
import com.itsm.ticket.domain.knowledge.ItKnowledge;
import com.itsm.ticket.service.knowledge.IItKnowledgeService;

@RestController
@RequestMapping("/itsm/knowledge")
public class ItKnowledgeController extends BaseController
{
    @Autowired
    private IItKnowledgeService knowledgeService;

    @PreAuthorize("@ss.hasPermi('itsm:knowledge:list')")
    @GetMapping("/list")
    public TableDataInfo list(ItKnowledge knowledge)
    {
        startPage();
        List<ItKnowledge> list = knowledgeService.selectKnowledgeList(knowledge);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('itsm:knowledge:query')")
    @GetMapping(value = "/{knowledgeId}")
    public AjaxResult getInfo(@PathVariable Long knowledgeId)
    {
        return success(knowledgeService.selectKnowledgeById(knowledgeId));
    }

    @PreAuthorize("@ss.hasPermi('itsm:knowledge:query')")
    @GetMapping(value = "/view/{knowledgeId}")
    public AjaxResult view(@PathVariable Long knowledgeId)
    {
        knowledgeService.incrementViewCount(knowledgeId);
        return success(knowledgeService.selectKnowledgeById(knowledgeId));
    }

    @Log(title = "知识库", businessType = BusinessType.INSERT)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:add')")
    @PostMapping
    public AjaxResult add(@Validated @RequestBody ItKnowledge knowledge)
    {
        return toAjax(knowledgeService.insertKnowledge(knowledge));
    }

    @Log(title = "知识库", businessType = BusinessType.UPDATE)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:edit')")
    @PutMapping
    public AjaxResult edit(@RequestBody ItKnowledge knowledge)
    {
        return toAjax(knowledgeService.updateKnowledge(knowledge));
    }

    @Log(title = "知识库", businessType = BusinessType.DELETE)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:remove')")
    @DeleteMapping("/{knowledgeIds}")
    public AjaxResult remove(@PathVariable Long[] knowledgeIds)
    {
        int rows = 0;
        for (Long id : knowledgeIds)
        {
            rows += knowledgeService.deleteKnowledgeById(id);
        }
        return toAjax(rows);
    }

    @Log(title = "知识库", businessType = BusinessType.UPDATE)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:review')")
    @PutMapping("/submit-review/{knowledgeId}")
    public AjaxResult submitForReview(@PathVariable Long knowledgeId)
    {
        return toAjax(knowledgeService.submitForReview(knowledgeId));
    }

    @Log(title = "知识库", businessType = BusinessType.UPDATE)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:review')")
    @PutMapping("/approve/{knowledgeId}")
    public AjaxResult approve(@PathVariable Long knowledgeId)
    {
        return toAjax(knowledgeService.approve(knowledgeId));
    }

    @Log(title = "知识库", businessType = BusinessType.UPDATE)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:publish')")
    @PutMapping("/publish/{knowledgeId}")
    public AjaxResult publish(@PathVariable Long knowledgeId)
    {
        return toAjax(knowledgeService.publish(knowledgeId));
    }

    @Log(title = "知识库", businessType = BusinessType.UPDATE)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:edit')")
    @PutMapping("/archive/{knowledgeId}")
    public AjaxResult archive(@PathVariable Long knowledgeId)
    {
        return toAjax(knowledgeService.archive(knowledgeId));
    }

    @PreAuthorize("@ss.hasPermi('itsm:knowledge:query')")
    @GetMapping("/search")
    public TableDataInfo search(@RequestParam String keyword)
    {
        startPage();
        List<ItKnowledge> list = knowledgeService.searchByKeyword(keyword);
        return getDataTable(list);
    }

    @Log(title = "知识库", businessType = BusinessType.INSERT)
    @PreAuthorize("@ss.hasPermi('itsm:knowledge:add')")
    @PostMapping("/generate-from-ticket/{ticketId}")
    public AjaxResult generateFromTicket(@PathVariable Long ticketId)
    {
        return success(knowledgeService.generateFromTicket(ticketId));
    }
}
