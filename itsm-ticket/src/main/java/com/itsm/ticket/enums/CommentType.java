package com.itsm.ticket.enums;

public enum CommentType
{
    PUBLIC(1, "普通评论"),
    INTERNAL(2, "内部备注");

    private final Integer code;
    private final String desc;

    CommentType(Integer code, String desc)
    {
        this.code = code;
        this.desc = desc;
    }

    public Integer getCode() { return code; }
    public String getDesc() { return desc; }

    public static CommentType fromCode(Integer code)
    {
        for (CommentType t : values())
        {
            if (t.code.equals(code)) return t;
        }
        return PUBLIC;
    }
}
