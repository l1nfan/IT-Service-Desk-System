package com.itsm.ticket.service.knowledge.impl;

import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.itsm.ticket.domain.knowledge.ItKnowledgeTag;
import com.itsm.ticket.mapper.knowledge.ItKnowledgeTagMapper;
import com.itsm.ticket.service.knowledge.IItKnowledgeTagService;

@Service
public class ItKnowledgeTagServiceImpl implements IItKnowledgeTagService
{
    @Autowired
    private ItKnowledgeTagMapper tagMapper;

    @Override
    public List<ItKnowledgeTag> selectTagsByKnowledgeId(Long knowledgeId)
    {
        return tagMapper.selectTagsByKnowledgeId(knowledgeId);
    }

    @Override
    public List<String> selectTagNamesByKnowledgeId(Long knowledgeId)
    {
        return tagMapper.selectTagNamesByKnowledgeId(knowledgeId);
    }

    @Transactional
    @Override
    public void saveTags(Long knowledgeId, List<String> tagNames)
    {
        tagMapper.deleteTagsByKnowledgeId(knowledgeId);
        if (tagNames != null)
        {
            for (String name : tagNames)
            {
                if (name != null && !name.trim().isEmpty())
                {
                    ItKnowledgeTag tag = new ItKnowledgeTag();
                    tag.setKnowledgeId(knowledgeId);
                    tag.setTagName(name.trim());
                    tag.setCreateTime(new Date());
                    tagMapper.insertTag(tag);
                }
            }
        }
    }
}
