package com.itsm.ticket.service.knowledge.impl;

import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.itsm.common.exception.ServiceException;
import com.itsm.common.utils.SecurityUtils;
import com.itsm.ticket.domain.knowledge.ItKnowledge;
import com.itsm.ticket.domain.ticket.ItTicket;
import com.itsm.ticket.enums.KnowledgeStatus;
import com.itsm.ticket.enums.TicketStatus;
import com.itsm.ticket.mapper.knowledge.ItKnowledgeMapper;
import com.itsm.ticket.service.knowledge.IItKnowledgeService;
import com.itsm.ticket.service.knowledge.IItKnowledgeTagService;
import com.itsm.ticket.service.ticket.IItTicketService;

@Service
public class ItKnowledgeServiceImpl implements IItKnowledgeService
{
    @Autowired
    private ItKnowledgeMapper knowledgeMapper;

    @Autowired
    private IItKnowledgeTagService tagService;

    @Autowired
    private IItTicketService ticketService;

    @Override
    public ItKnowledge selectKnowledgeById(Long knowledgeId)
    {
        ItKnowledge k = knowledgeMapper.selectKnowledgeById(knowledgeId);
        if (k != null)
        {
            k.setTags(tagService.selectTagNamesByKnowledgeId(knowledgeId));
        }
        return k;
    }

    @Override
    public List<ItKnowledge> selectKnowledgeList(ItKnowledge knowledge)
    {
        List<ItKnowledge> list = knowledgeMapper.selectKnowledgeList(knowledge);
        for (ItKnowledge k : list)
        {
            k.setTags(tagService.selectTagNamesByKnowledgeId(k.getKnowledgeId()));
        }
        return list;
    }

    @Override
    public List<ItKnowledge> searchByKeyword(String keyword)
    {
        List<ItKnowledge> list = knowledgeMapper.searchByKeyword(keyword, KnowledgeStatus.PUBLISHED.getCode());
        for (ItKnowledge k : list)
        {
            k.setTags(tagService.selectTagNamesByKnowledgeId(k.getKnowledgeId()));
        }
        return list;
    }

    @Transactional
    @Override
    public int insertKnowledge(ItKnowledge knowledge)
    {
        knowledge.setAuthorId(SecurityUtils.getUserId());
        knowledge.setStatus(KnowledgeStatus.DRAFT.getCode());
        knowledge.setViewCount(0);
        knowledge.setLikeCount(0);
        knowledge.setIsTop("0");
        knowledge.setCreateBy(SecurityUtils.getUsername());
        knowledge.setCreateTime(new Date());
        int rows = knowledgeMapper.insertKnowledge(knowledge);
        if (rows > 0 && knowledge.getTags() != null)
        {
            tagService.saveTags(knowledge.getKnowledgeId(), knowledge.getTags());
        }
        return rows;
    }

    @Transactional
    @Override
    public int updateKnowledge(ItKnowledge knowledge)
    {
        ItKnowledge existing = knowledgeMapper.selectKnowledgeById(knowledge.getKnowledgeId());
        if (existing == null)
        {
            throw new ServiceException("文章不存在");
        }
        if (!KnowledgeStatus.DRAFT.getCode().equals(existing.getStatus())
            && !KnowledgeStatus.PENDING_REVIEW.getCode().equals(existing.getStatus()))
        {
            throw new ServiceException("只有草稿或待审核状态的文章才能编辑");
        }
        knowledge.setUpdateBy(SecurityUtils.getUsername());
        int rows = knowledgeMapper.updateKnowledge(knowledge);
        if (rows > 0 && knowledge.getTags() != null)
        {
            tagService.saveTags(knowledge.getKnowledgeId(), knowledge.getTags());
        }
        return rows;
    }

    @Override
    public int deleteKnowledgeById(Long knowledgeId)
    {
        return knowledgeMapper.deleteKnowledgeById(knowledgeId);
    }

    @Transactional
    @Override
    public int submitForReview(Long knowledgeId)
    {
        ItKnowledge existing = knowledgeMapper.selectKnowledgeById(knowledgeId);
        if (existing == null) throw new ServiceException("文章不存在");
        if (!KnowledgeStatus.DRAFT.getCode().equals(existing.getStatus()))
        {
            throw new ServiceException("只有草稿状态的文章才能提交审核");
        }
        ItKnowledge update = new ItKnowledge();
        update.setKnowledgeId(knowledgeId);
        update.setStatus(KnowledgeStatus.PENDING_REVIEW.getCode());
        update.setUpdateBy(SecurityUtils.getUsername());
        return knowledgeMapper.updateKnowledge(update);
    }

    @Transactional
    @Override
    public int approve(Long knowledgeId)
    {
        ItKnowledge existing = knowledgeMapper.selectKnowledgeById(knowledgeId);
        if (existing == null) throw new ServiceException("文章不存在");
        if (!KnowledgeStatus.PENDING_REVIEW.getCode().equals(existing.getStatus()))
        {
            throw new ServiceException("只有待审核状态的文章才能审核");
        }
        ItKnowledge update = new ItKnowledge();
        update.setKnowledgeId(knowledgeId);
        update.setStatus(KnowledgeStatus.PUBLISHED.getCode());
        update.setReviewerId(SecurityUtils.getUserId());
        update.setPublishTime(new Date());
        update.setUpdateBy(SecurityUtils.getUsername());
        return knowledgeMapper.updateKnowledge(update);
    }

    @Transactional
    @Override
    public int publish(Long knowledgeId)
    {
        ItKnowledge existing = knowledgeMapper.selectKnowledgeById(knowledgeId);
        if (existing == null) throw new ServiceException("文章不存在");
        String currentStatus = existing.getStatus();
        if (!KnowledgeStatus.PENDING_REVIEW.getCode().equals(currentStatus)
            && !KnowledgeStatus.ARCHIVED.getCode().equals(currentStatus))
        {
            throw new ServiceException("只有待审核或已归档状态的文章才能发布");
        }
        ItKnowledge update = new ItKnowledge();
        update.setKnowledgeId(knowledgeId);
        update.setStatus(KnowledgeStatus.PUBLISHED.getCode());
        update.setPublishTime(new Date());
        update.setReviewerId(SecurityUtils.getUserId());
        update.setUpdateBy(SecurityUtils.getUsername());
        return knowledgeMapper.updateKnowledge(update);
    }

    @Transactional
    @Override
    public int archive(Long knowledgeId)
    {
        ItKnowledge existing = knowledgeMapper.selectKnowledgeById(knowledgeId);
        if (existing == null) throw new ServiceException("文章不存在");
        if (!KnowledgeStatus.PUBLISHED.getCode().equals(existing.getStatus()))
        {
            throw new ServiceException("只有已发布状态的文章才能归档");
        }
        ItKnowledge update = new ItKnowledge();
        update.setKnowledgeId(knowledgeId);
        update.setStatus(KnowledgeStatus.ARCHIVED.getCode());
        update.setUpdateBy(SecurityUtils.getUsername());
        return knowledgeMapper.updateKnowledge(update);
    }

    @Override
    public int incrementViewCount(Long knowledgeId)
    {
        return knowledgeMapper.incrementViewCount(knowledgeId);
    }

    @Transactional
    @Override
    public ItKnowledge generateFromTicket(Long ticketId)
    {
        ItTicket ticket = ticketService.selectTicketById(ticketId);
        if (ticket == null)
        {
            throw new ServiceException("工单不存在");
        }
        if (!TicketStatus.CLOSED.getCode().equals(ticket.getStatus()))
        {
            throw new ServiceException("只有已关闭的工单才能生成知识文章");
        }
        ItKnowledge knowledge = new ItKnowledge();
        knowledge.setTitle("[知识沉淀] " + ticket.getTitle());
        knowledge.setContent(ticket.getDescription() != null ? ticket.getDescription() : "");
        knowledge.setCategoryId(ticket.getCategoryId());
        knowledge.setSourceTicketId(ticketId);
        knowledge.setAuthorId(SecurityUtils.getUserId());
        knowledge.setStatus(KnowledgeStatus.DRAFT.getCode());
        knowledge.setViewCount(0);
        knowledge.setLikeCount(0);
        knowledge.setIsTop("0");
        knowledge.setCreateBy(SecurityUtils.getUsername());
        knowledge.setCreateTime(new Date());
        knowledgeMapper.insertKnowledge(knowledge);
        return knowledge;
    }
}
