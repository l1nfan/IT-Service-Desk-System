package com.itsm.web.controller.itsm;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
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
import com.itsm.ticket.domain.ticket.ItTicketComment;
import com.itsm.ticket.service.ticket.IItTicketCommentService;

@RestController
@RequestMapping("/itsm/comment")
public class ItTicketCommentController extends BaseController
{
    @Autowired
    private IItTicketCommentService commentService;

    @PreAuthorize("@ss.hasPermi('itsm:comment:list')")
    @GetMapping("/list")
    public TableDataInfo list(ItTicketComment comment)
    {
        startPage();
        List<ItTicketComment> list = commentService.selectCommentList(comment);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('itsm:comment:query')")
    @GetMapping(value = "/{commentId}")
    public AjaxResult getInfo(@PathVariable Long commentId)
    {
        return success(commentService.selectCommentById(commentId));
    }

    @Log(title = "工单评论", businessType = BusinessType.INSERT)
    @PreAuthorize("@ss.hasPermi('itsm:comment:add')")
    @PostMapping
    public AjaxResult add(@Validated @RequestBody ItTicketComment comment)
    {
        return toAjax(commentService.insertComment(comment));
    }

    @Log(title = "工单评论", businessType = BusinessType.DELETE)
    @PreAuthorize("@ss.hasPermi('itsm:comment:remove')")
    @DeleteMapping("/{commentIds}")
    public AjaxResult remove(@PathVariable Long[] commentIds)
    {
        int rows = 0;
        for (Long id : commentIds)
        {
            rows += commentService.deleteCommentById(id);
        }
        return toAjax(rows);
    }
}
