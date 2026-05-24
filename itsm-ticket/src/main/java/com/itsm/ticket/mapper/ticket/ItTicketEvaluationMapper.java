package com.itsm.ticket.mapper.ticket;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.itsm.ticket.domain.ticket.ItTicketEvaluation;

@Mapper
public interface ItTicketEvaluationMapper
{
    ItTicketEvaluation selectEvaluationById(Long evaluationId);

    ItTicketEvaluation selectEvaluationByTicketId(Long ticketId);

    List<ItTicketEvaluation> selectEvaluationList(ItTicketEvaluation evaluation);

    int insertEvaluation(ItTicketEvaluation evaluation);

    int updateEvaluation(ItTicketEvaluation evaluation);

    int deleteEvaluationById(Long evaluationId);
}
