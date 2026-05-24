package com.itsm.ticket.service.knowledge;

import java.util.List;
import com.itsm.ticket.domain.knowledge.ItKnowledgeTag;

public interface IItKnowledgeTagService
{
    List<ItKnowledgeTag> selectTagsByKnowledgeId(Long knowledgeId);

    List<String> selectTagNamesByKnowledgeId(Long knowledgeId);

    void saveTags(Long knowledgeId, List<String> tagNames);
}
