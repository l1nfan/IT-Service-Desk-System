package com.itsm.ticket.mapper.knowledge;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import com.itsm.ticket.domain.knowledge.ItKnowledge;

@Mapper
public interface ItKnowledgeMapper
{
    ItKnowledge selectKnowledgeById(Long knowledgeId);

    List<ItKnowledge> selectKnowledgeList(ItKnowledge knowledge);

    List<ItKnowledge> searchByKeyword(@Param("keyword") String keyword, @Param("status") String status);

    int insertKnowledge(ItKnowledge knowledge);

    int updateKnowledge(ItKnowledge knowledge);

    int deleteKnowledgeById(Long knowledgeId);

    int incrementViewCount(Long knowledgeId);
}
