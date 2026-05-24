package com.itsm.ticket.enums;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

@DisplayName("CommentType枚举测试")
class CommentTypeTest
{
    @Test
    @DisplayName("枚举值数量")
    void should_HaveTwoValues() {
        assertEquals(2, CommentType.values().length);
    }

    @Test
    @DisplayName("fromCode正确解析")
    void fromCode_ValidCode_ReturnsEnum() {
        assertEquals(CommentType.PUBLIC, CommentType.fromCode(1));
        assertEquals(CommentType.INTERNAL, CommentType.fromCode(2));
    }

    @Test
    @DisplayName("fromCode非法值返回PUBLIC")
    void fromCode_InvalidCode_ReturnsPublic() {
        assertEquals(CommentType.PUBLIC, CommentType.fromCode(999));
        assertEquals(CommentType.PUBLIC, CommentType.fromCode(null));
    }
}
