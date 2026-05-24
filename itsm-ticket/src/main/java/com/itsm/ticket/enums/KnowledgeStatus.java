package com.itsm.ticket.enums;

public enum KnowledgeStatus
{
    DRAFT("DRAFT", "草稿"),
    PENDING_REVIEW("PENDING_REVIEW", "待审核"),
    PUBLISHED("PUBLISHED", "已发布"),
    ARCHIVED("ARCHIVED", "已归档");

    private final String code;
    private final String desc;

    KnowledgeStatus(String code, String desc)
    {
        this.code = code;
        this.desc = desc;
    }

    public String getCode() { return code; }
    public String getDesc() { return desc; }

    public static KnowledgeStatus fromCode(String code)
    {
        for (KnowledgeStatus s : values())
        {
            if (s.code.equals(code)) return s;
        }
        return DRAFT;
    }
}
