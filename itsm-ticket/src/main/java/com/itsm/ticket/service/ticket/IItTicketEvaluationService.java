package com.itsm.ticket.service.ticket;

import java.util.List;
import com.itsm.ticket.domain.ticket.ItTicketEvaluation;

public interface IItTicketEvaluationService
{
    ItTicketEvaluation selectEvaluationById(Long evaluationId);

    ItTicketEvaluation selectEvaluationByTicketId(Long ticketId);

    List<ItTicketEvaluation> selectEvaluationList(ItTicketEvaluation evaluation);

    int insertEvaluation(ItTicketEvaluation evaluation);

    int deleteEvaluationById(Long evaluationId);
}
