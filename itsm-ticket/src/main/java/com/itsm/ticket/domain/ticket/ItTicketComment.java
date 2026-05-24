package com.itsm.ticket.domain.ticket;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.itsm.common.core.domain.BaseEntity;
import java.util.Date;

public class ItTicketComment extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    private Long commentId;
    private Long ticketId;
    private String content;
    private Integer commentType;
    private Long parentId;
    private String delFlag;

    private String createByName;

    public Long getCommentId() { return commentId; }
    public void setCommentId(Long commentId) { this.commentId = commentId; }
    public Long getTicketId() { return ticketId; }
    public void setTicketId(Long ticketId) { this.ticketId = ticketId; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public Integer getCommentType() { return commentType; }
    public void setCommentType(Integer commentType) { this.commentType = commentType; }
    public Long getParentId() { return parentId; }
    public void setParentId(Long parentId) { this.parentId = parentId; }
    public String getDelFlag() { return delFlag; }
    public void setDelFlag(String delFlag) { this.delFlag = delFlag; }
    public String getCreateByName() { return createByName; }
    public void setCreateByName(String createByName) { this.createByName = createByName; }
}
