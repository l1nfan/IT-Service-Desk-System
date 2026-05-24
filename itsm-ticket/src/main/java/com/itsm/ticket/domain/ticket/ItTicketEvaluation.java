package com.itsm.ticket.domain.ticket;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.itsm.common.core.domain.BaseEntity;
import java.util.Date;

public class ItTicketEvaluation extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    private Long evaluationId;
    private Long ticketId;
    private Integer satisfaction;
    private Integer responseSpeed;
    private Integer serviceAttitude;
    private Integer resolveQuality;
    private String content;
    private Long evaluatorId;
    private Date evaluateTime;
    private String delFlag;

    private String evaluatorName;

    public Long getEvaluationId() { return evaluationId; }
    public void setEvaluationId(Long evaluationId) { this.evaluationId = evaluationId; }
    public Long getTicketId() { return ticketId; }
    public void setTicketId(Long ticketId) { this.ticketId = ticketId; }
    public Integer getSatisfaction() { return satisfaction; }
    public void setSatisfaction(Integer satisfaction) { this.satisfaction = satisfaction; }
    public Integer getResponseSpeed() { return responseSpeed; }
    public void setResponseSpeed(Integer responseSpeed) { this.responseSpeed = responseSpeed; }
    public Integer getServiceAttitude() { return serviceAttitude; }
    public void setServiceAttitude(Integer serviceAttitude) { this.serviceAttitude = serviceAttitude; }
    public Integer getResolveQuality() { return resolveQuality; }
    public void setResolveQuality(Integer resolveQuality) { this.resolveQuality = resolveQuality; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public Long getEvaluatorId() { return evaluatorId; }
    public void setEvaluatorId(Long evaluatorId) { this.evaluatorId = evaluatorId; }
    public Date getEvaluateTime() { return evaluateTime; }
    public void setEvaluateTime(Date evaluateTime) { this.evaluateTime = evaluateTime; }
    public String getDelFlag() { return delFlag; }
    public void setDelFlag(String delFlag) { this.delFlag = delFlag; }
    public String getEvaluatorName() { return evaluatorName; }
    public void setEvaluatorName(String evaluatorName) { this.evaluatorName = evaluatorName; }
}
