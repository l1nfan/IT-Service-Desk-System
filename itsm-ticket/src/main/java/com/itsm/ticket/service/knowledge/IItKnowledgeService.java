package com.itsm.ticket.service.knowledge;

import java.util.List;
import com.itsm.ticket.domain.knowledge.ItKnowledge;

public interface IItKnowledgeService
{
    ItKnowledge selectKnowledgeById(Long knowledgeId);

    List<ItKnowledge> selectKnowledgeList(ItKnowledge knowledge);

    List<ItKnowledge> searchByKeyword(String keyword);

    int insertKnowledge(ItKnowledge knowledge);

    int updateKnowledge(ItKnowledge knowledge);

    int deleteKnowledgeById(Long knowledgeId);

    int submitForReview(Long knowledgeId);

    int approve(Long knowledgeId);

    int publish(Long knowledgeId);

    int archive(Long knowledgeId);

    int incrementViewCount(Long knowledgeId);

    ItKnowledge generateFromTicket(Long ticketId);
}
