package com.itsm.ticket.enums;

public enum ChangeType
{
    UPDATE("UPDATE", "修改"),
    CREATE("CREATE", "创建"),
    DELETE("DELETE", "删除");

    private final String code;
    private final String desc;

    ChangeType(String code, String desc)
    {
        this.code = code;
        this.desc = desc;
    }

    public String getCode() { return code; }
    public String getDesc() { return desc; }

    public static ChangeType fromCode(String code)
    {
        for (ChangeType t : values())
        {
            if (t.code.equals(code)) return t;
        }
        return UPDATE;
    }
}
