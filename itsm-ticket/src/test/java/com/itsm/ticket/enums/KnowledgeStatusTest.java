package com.itsm.ticket.enums;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

@DisplayName("KnowledgeStatus枚举测试")
class KnowledgeStatusTest
{
    @Test
    @DisplayName("枚举值数量")
    void should_HaveFourValues() {
        assertEquals(4, KnowledgeStatus.values().length);
    }

    @Test
    @DisplayName("fromCode正确解析")
    void fromCode_ValidCode_ReturnsEnum() {
        assertEquals(KnowledgeStatus.DRAFT, KnowledgeStatus.fromCode("DRAFT"));
        assertEquals(KnowledgeStatus.PUBLISHED, KnowledgeStatus.fromCode("PUBLISHED"));
        assertEquals(KnowledgeStatus.ARCHIVED, KnowledgeStatus.fromCode("ARCHIVED"));
    }

    @Test
    @DisplayName("fromCode非法值返回DRAFT")
    void fromCode_InvalidCode_ReturnsDraft() {
        assertEquals(KnowledgeStatus.DRAFT, KnowledgeStatus.fromCode("INVALID"));
        assertEquals(KnowledgeStatus.DRAFT, KnowledgeStatus.fromCode(null));
    }
}
