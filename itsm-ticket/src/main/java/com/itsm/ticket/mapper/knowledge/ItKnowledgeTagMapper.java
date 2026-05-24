package com.itsm.ticket.mapper.knowledge;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.itsm.ticket.domain.knowledge.ItKnowledgeTag;

@Mapper
public interface ItKnowledgeTagMapper
{
    List<ItKnowledgeTag> selectTagsByKnowledgeId(Long knowledgeId);

    int insertTag(ItKnowledgeTag tag);

    int deleteTagsByKnowledgeId(Long knowledgeId);

    List<String> selectTagNamesByKnowledgeId(Long knowledgeId);
}
