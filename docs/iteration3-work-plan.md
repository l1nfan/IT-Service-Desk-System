# IT运维工单管理系统 — 迭代3工作计划

> 项目名称：IT运维工单管理系统（毕业设计）
> 基础框架：ITSM-Desk 3.9.2
> 编制日期：2026-05-18
> 文档版本：V1.0
> 迭代状态：⏳ 未启动

---

## 文档变更记录

| 版本 | 日期 | 变更内容 | 变更人 |
|------|------|----------|--------|
| V1.0 | 2026-05-18 | 初始版本，基于迭代2验收结果编制 | 项目组 |

---

## 一、迭代3概述

### 1.1 迭代定位

迭代3是项目的**业务增强阶段**，在迭代2（流程/SLA/通知）已完成的基础上，补充邮件通知、工单评论、验收评价、知识库、对象存储、变更追踪六大业务能力，使系统从"流程可跑"升级为"业务闭环"。

### 1.2 与整体项目的关系

```
迭代0 ✅ → 迭代1 ✅ → 迭代2 ✅ → 【迭代3 ⏳】 → 迭代4 ⏳ → 收尾 ⏳
  环境/规范    工单CRUD    流程/SLA/通知   邮件/知识库/评价   统计/报表/设计器   测试/文档/答辩
```

| 阶段 | 状态 | 完成度 | 关键交付 |
|------|------|--------|----------|
| 迭代0 | ✅ | 100% | 环境、模块、数据库、规范 |
| 迭代1 | ✅ | 100% | 工单CRUD、分类、附件、状态机、50测试 |
| 迭代2 | ✅ | 100% | 工作流、SLA、WebSocket、通知中心、103测试 |
| **迭代3** | **⏳** | **0%** | **邮件、评论、评价、知识库、MinIO、变更追踪** |
| 迭代4 | ⏳ | 0% | 统计仪表盘、报表、流程设计器、安全加固 |
| 收尾 | ⏳ | 0% | 回归测试、部署文档、论文、答辩 |

### 1.3 迭代3目标

| 目标维度 | 具体目标 | 关联需求 |
|----------|----------|----------|
| 邮件通知 | 基于迭代2事件总线，发送工单分配、解决、SLA预警邮件 | FR-NTF-002 |
| 评论沟通 | 工单评论、回复、内部备注 | FR-TK-003（补充） |
| 验收评价 | 提交人验收解决方案并进行满意度评价 | FR-TK-004（补充）、FR-TK-005 |
| 知识库 | 文章管理、审核发布、标签分类、全文搜索 | FR-KB-001、FR-KB-002 |
| 对象存储 | MinIO实现IStorageService，保留本地存储兜底 | NFR-SEC-010 |
| 变更追踪 | 工单关键字段变更记录和对比 | 审计需求 |

---

## 二、前置条件与依赖

### 2.1 迭代2已完成基础设施（可复用）

| 组件 | 状态 | 复用方式 |
|------|------|----------|
| Spring ApplicationEvent 事件总线 | ✅ 已完成 | 新增EmailEventListener监听TicketEvent |
| it_notification 表 | ✅ 已完成 | notification_type已支持EMAIL/SMS值 |
| TicketEventListener | ✅ 已完成 | 扩展邮件发送逻辑或新增独立监听器 |
| WebSocketPushService | ✅ 已完成 | 邮件与WebSocket并行推送 |
| SlaMonitorJob (Quartz) | ✅ 已完成 | SLA预警邮件集成点 |
| ItTicketServiceImpl | ✅ 已完成 | 评论/评价/变更追踪集成点 |
| 附件上传 (本地存储) | ✅ 已完成 | MinIO替换本地存储实现 |
| 前端通知中心 | ✅ 已完成 | 邮件发送状态可展示 |

### 2.2 迭代3零代码状态

| 功能模块 | 后端代码 | 前端代码 | SQL脚本 | 说明 |
|----------|----------|----------|---------|------|
| 邮件服务 | ❌ 无 | ❌ 无 | ❌ 无 | 无spring-boot-starter-mail依赖、无SMTP配置、无EmailService |
| 工单评论 | ❌ 无 | ❌ 无 | ❌ 无 | 无it_ticket_comment表、无实体/服务/控制器 |
| 验收评价 | ❌ 无 | ❌ 无 | ❌ 无 | 无it_ticket_evaluation表、无实体/服务/控制器 |
| 知识库 | ❌ 无 | ❌ 无 | ❌ 无 | 无it_knowledge表、无实体/服务/控制器/页面 |
| MinIO存储 | ❌ 无 | ❌ 无 | N/A | 无minio依赖、无MinioStorageServiceImpl |
| 变更追踪 | ❌ 无 | ❌ 无 | ❌ 无 | 无it_ticket_change_log表、无实体/服务 |

### 2.3 外部依赖

| 依赖 | 用途 | 获取方式 | 风险 |
|------|------|----------|------|
| SMTP邮件服务器 | 邮件发送 | 开发环境可用QQ邮箱SMTP / 生产环境需企业邮箱 | 低：QQ邮箱SMTP免费可用 |
| MinIO服务 | 对象存储 | Docker本地部署 | 中：需Docker环境，开发阶段可延后 |
| MySQL FULLTEXT/ngram | 知识库搜索 | MySQL 8.x内置 | 低：无需额外安装 |

---

## 三、任务分解与排期

### 3.1 总体里程碑

| 里程碑 | 内容 | 预计工期 | 验收重点 |
|--------|------|----------|----------|
| M3-A 邮件可达 | 邮件服务 + 模板 + 事件集成 | 2.5天 | 邮件可发送、失败可重试、模板渲染正确 |
| M3-B 工单互动 | 评论 + 评价 + 变更追踪 | 4.5天 | 评论/回复/备注可用、评价闭环、变更可追溯 |
| M3-C 知识沉淀 | 知识库建模 + CRUD + 搜索 + 工单关联 | 4天 | 文章可发布/搜索/关联工单 |
| M3-D 存储升级 | MinIO + 存储接口抽象 | 2天 | MinIO/本地存储可配置切换 |
| M3-E 集成验收 | 全流程联调 + 测试 + 文档 | 2.5天 | 6项验收标准全部通过 |

**迭代3总工期：约15.5天**

### 3.2 Phase 0：迭代2遗留确认与环境准备

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 |
|------|------|------|--------|--------|--------|--------|
| 3.0.1 | 迭代2遗留项确认 | SLA状态展示、Quartz cron配置、Domain审计字段 | 0.5天 | 修复记录 | 后端 | P0 |
| 3.0.2 | 数据库脚本规划 | 确认it_ticket_comment、it_ticket_evaluation、it_ticket_change_log、it_knowledge、it_knowledge_tag表结构 | 0.5天 | SQL设计草案 | 后端 | P0 |
| 3.0.3 | SMTP环境搭建 | QQ邮箱SMTP配置 + spring-boot-starter-mail依赖引入 + application.yml配置 | 0.5天 | 邮件可发送 | 后端 | P1 |
| 3.0.4 | MinIO Docker部署 | docker-compose.yml编写、MinIO控制台验证 | 0.5天 | MinIO可访问 | 运维 | P2 |

**Phase 0验收标准**：
- 迭代2遗留SLA展示问题已修复
- 5张新表的DDL脚本已评审通过
- SMTP邮件可手动发送测试通过
- MinIO Docker实例可访问（可延后至Phase 4）

---

### 3.3 Phase 1：邮件通知（M3-A）

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.1.1 | 邮件服务核心 | EmailService接口 + EmailServiceImpl（JavaMailSender + MimeMessage），支持HTML邮件、附件、异步发送 | 1天 | EmailService | 后端 | P0 | 3.0.3 |
| 3.1.2 | 邮件模板 | Thymeleaf模板：工单分配通知、工单解决通知、SLA预警通知、SLA超时通知 | 1天 | 4个HTML模板 | 后端 | P0 | 3.1.1 |
| 3.1.3 | 邮件事件集成 | 新增EmailEventListener监听TicketEvent，根据事件类型选择模板发送邮件；SlaMonitorJob集成邮件发送 | 0.5天 | 事件监听器 | 后端 | P0 | 3.1.1, 3.1.2 |
| 3.1.4 | 邮件发送日志 | 复用it_notification表（notification_type=EMAIL），记录发送状态PENDING/SENT/FAILED | 0.5天 | 日志记录 | 后端 | P1 | 3.1.1 |
| 3.1.5 | 邮件重试Job | Quartz Job扫描FAILED状态通知，定时重试发送（最多3次） | 0.5天 | 重试Job | 后端 | P2 | 3.1.4 |
| 3.1.6 | 邮件配置页面 | 前端邮件参数配置（SMTP开关、发件人名称、签名等） | 0.5天 | 配置页面 | 前端 | P2 | 3.1.1 |

**Phase 1验收标准**：
- 工单分配时自动发送邮件通知处理人
- 工单解决时自动发送邮件通知提交人
- SLA预警/超时时自动发送邮件通知相关人员
- 邮件内容使用模板渲染，包含工单详情链接
- 邮件发送失败时记录FAILED状态，重试Job可自动重试
- 邮件发送与站内通知并行，互不影响

**技术要点**：
- `spring-boot-starter-mail` 依赖添加到 `itsm-ticket/pom.xml`
- `spring-boot-starter-thymeleaf` 依赖添加到 `itsm-ticket/pom.xml`
- SMTP配置放在 `application.yml`，使用profile区分开发/生产
- 异步发送使用 `@Async`，避免阻塞事件总线线程
- 邮件发送失败时捕获异常，更新notification.send_status为FAILED
- 参考迭代2教训：**通知收件人必须动态解析，禁止硬编码**

---

### 3.4 Phase 2：工单互动（M3-B）

#### 3.4.1 工单评论

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.2.1 | 评论表设计 | it_ticket_comment表DDL + 菜单权限数据 | 0.5天 | SQL脚本 | 后端 | P0 | 3.0.2 |
| 3.2.2 | 评论领域对象 | ItTicketComment实体 + ItTicketCommentMapper + XML + IItTicketCommentService + Impl | 1天 | 代码骨架 | 后端 | P0 | 3.2.1 |
| 3.2.3 | 评论API | ItTicketCommentController：添加评论、回复评论、内部备注、评论列表、删除评论 | 0.5天 | REST API | 后端 | P0 | 3.2.2 |
| 3.2.4 | 评论前端组件 | 工单详情页评论区域：评论列表、回复框、内部备注切换、附件关联 | 1天 | Vue组件 | 前端 | P0 | 3.2.3 |
| 3.2.5 | 评论事件集成 | 新评论触发TicketEvent(COMMENT)，生成站内通知 + WebSocket推送 | 0.5天 | 事件集成 | 后端 | P1 | 3.2.2 |

**评论表设计**（基于项目规划文档5.2.5节）：

```sql
CREATE TABLE it_ticket_comment (
  comment_id    BIGINT(20)   NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  ticket_id     BIGINT(20)   NOT NULL COMMENT '工单ID',
  content       TEXT         NOT NULL COMMENT '评论内容',
  comment_type  TINYINT(1)   NOT NULL DEFAULT 1 COMMENT '类型（1普通 2内部备注）',
  parent_id     BIGINT(20)   DEFAULT NULL COMMENT '父评论ID（支持回复）',
  create_by     VARCHAR(64)  DEFAULT '' COMMENT '评论人',
  create_time   DATETIME     DEFAULT NULL COMMENT '评论时间',
  update_by     VARCHAR(64)  DEFAULT '' COMMENT '更新人',
  update_time   DATETIME     DEFAULT NULL COMMENT '更新时间',
  del_flag      CHAR(1)      DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  PRIMARY KEY (comment_id),
  KEY idx_ticket_id (ticket_id),
  KEY idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工单评论表';
```

#### 3.4.2 验收评价

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.3.1 | 评价表设计 | it_ticket_evaluation表DDL + 菜单权限数据 | 0.5天 | SQL脚本 | 后端 | P0 | 3.0.2 |
| 3.3.2 | 评价领域对象 | ItTicketEvaluation实体 + Mapper + XML + Service + Impl | 1天 | 代码骨架 | 后端 | P0 | 3.3.1 |
| 3.3.3 | 评价API | ItTicketEvaluationController：提交评价、查询评价、评价统计 | 0.5天 | REST API | 后端 | P0 | 3.3.2 |
| 3.3.4 | 评价业务逻辑 | 工单CLOSED状态后可评价、一单一评、1-2星触发主管通知、评价不可修改 | 0.5天 | 业务逻辑 | 后端 | P0 | 3.3.2 |
| 3.3.5 | 评价前端组件 | 工单详情页评价区域：星级评分、多维评价（响应速度/服务态度/解决质量）、评价内容、评价展示 | 1天 | Vue组件 | 前端 | P0 | 3.3.3 |
| 3.3.6 | 评价事件集成 | 评价提交触发TicketEvent(EVALUATE)，1-2星自动通知主管 | 0.5天 | 事件集成 | 后端 | P1 | 3.3.4 |

**评价表设计**（基于项目规划文档5.2.6节）：

```sql
CREATE TABLE it_ticket_evaluation (
  evaluation_id   BIGINT(20)   NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  ticket_id       BIGINT(20)   NOT NULL COMMENT '工单ID',
  satisfaction    TINYINT(1)   NOT NULL COMMENT '满意度（1-5星）',
  response_speed  TINYINT(1)   DEFAULT NULL COMMENT '响应速度评分',
  service_attitude TINYINT(1)  DEFAULT NULL COMMENT '服务态度评分',
  resolve_quality TINYINT(1)   DEFAULT NULL COMMENT '解决质量评分',
  content         VARCHAR(500) DEFAULT NULL COMMENT '评价内容',
  evaluator_id    BIGINT(20)   NOT NULL COMMENT '评价人ID',
  evaluate_time   DATETIME     NOT NULL COMMENT '评价时间',
  create_by       VARCHAR(64)  DEFAULT '' COMMENT '创建人',
  create_time     DATETIME     DEFAULT NULL COMMENT '创建时间',
  update_by       VARCHAR(64)  DEFAULT '' COMMENT '更新人',
  update_time     DATETIME     DEFAULT NULL COMMENT '更新时间',
  del_flag        CHAR(1)      DEFAULT '0' COMMENT '删除标志',
  PRIMARY KEY (evaluation_id),
  UNIQUE KEY uk_ticket_id (ticket_id),
  KEY idx_evaluator_id (evaluator_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工单评价表';
```

#### 3.4.3 变更追踪

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.4.1 | 变更记录表设计 | it_ticket_change_log表DDL | 0.5天 | SQL脚本 | 后端 | P1 | 3.0.2 |
| 3.4.2 | 变更追踪服务 | ItTicketChangeLog实体 + Mapper + XML + Service + Impl；ItTicketServiceImpl.updateTicket中对比字段变更并记录 | 1天 | 变更服务 | 后端 | P1 | 3.4.1 |
| 3.4.3 | 变更记录API | ItTicketChangeLogController：查询工单变更历史 | 0.5天 | REST API | 后端 | P1 | 3.4.2 |
| 3.4.4 | 变更记录前端 | 工单详情页变更历史Tab：字段名、变更前/后值、变更人、变更时间 | 0.5天 | Vue组件 | 前端 | P1 | 3.4.3 |

**变更记录表设计**（基于项目规划文档5.2.7节）：

```sql
CREATE TABLE it_ticket_change_log (
  change_id    BIGINT(20)    NOT NULL AUTO_INCREMENT COMMENT '变更ID',
  ticket_id    BIGINT(20)    NOT NULL COMMENT '工单ID',
  field_name   VARCHAR(100)  NOT NULL COMMENT '变更字段名',
  field_label  VARCHAR(100)  NOT NULL COMMENT '字段中文名',
  old_value    TEXT          DEFAULT NULL COMMENT '变更前值',
  new_value    TEXT          DEFAULT NULL COMMENT '变更后值',
  change_type  VARCHAR(20)   NOT NULL COMMENT '变更类型（UPDATE/ADD/REMOVE）',
  change_by    VARCHAR(64)   NOT NULL COMMENT '变更人',
  change_time  DATETIME      NOT NULL COMMENT '变更时间',
  PRIMARY KEY (change_id),
  KEY idx_ticket_id (ticket_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工单变更记录表';
```

**追踪字段范围**：priority、assignee_id、category_id、status、title、description

**Phase 2验收标准**：
- 工单详情页可添加评论、回复评论、添加内部备注
- 内部备注仅运维人员可见，普通用户不可见
- 工单关闭后提交人可进行满意度评价（1-5星 + 三维评分 + 文字评价）
- 一单一评，评价后不可修改
- 1-2星评价自动触发主管通知
- 工单关键字段变更自动记录，变更历史可查询

---

### 3.5 Phase 3：知识库（M3-C）

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.5.1 | 知识库表设计 | it_knowledge + it_knowledge_tag表DDL + FULLTEXT索引 + 菜单权限数据 | 0.5天 | SQL脚本 | 后端 | P0 | 3.0.2 |
| 3.5.2 | 知识库领域对象 | ItKnowledge、ItKnowledgeTag实体 + Mapper + XML + Service + Impl | 1.5天 | 代码骨架 | 后端 | P0 | 3.5.1 |
| 3.5.3 | 知识库CRUD API | ItKnowledgeController：创建、编辑、审核、发布、下架、删除、详情、列表 | 1天 | REST API | 后端 | P0 | 3.5.2 |
| 3.5.4 | 知识库搜索 | MySQL FULLTEXT/ngram搜索 + 标签/分类过滤 + 相关度排序 | 1天 | 搜索API | 后端 | P0 | 3.5.2 |
| 3.5.5 | 工单生成知识 | 工单关闭后一键生成知识文章草稿（标题+内容从工单迁移） | 0.5天 | 关联API | 后端 | P1 | 3.5.2 |
| 3.5.6 | 知识库管理页面 | 文章列表（状态筛选）、创建/编辑表单（富文本+标签+分类）、审核发布流程 | 1.5天 | Vue页面 | 前端 | P0 | 3.5.3 |
| 3.5.7 | 知识库搜索页面 | 搜索框 + 结果列表（高亮关键词）+ 标签/分类过滤 + 热门文章 | 1天 | Vue页面 | 前端 | P0 | 3.5.4 |
| 3.5.8 | 工单-知识关联 | 工单详情页"生成知识文章"按钮 + 知识详情页"关联工单"展示 | 0.5天 | 关联组件 | 前端 | P1 | 3.5.5, 3.5.6 |

**知识库表设计**（基于项目规划文档5.2.16节）：

```sql
CREATE TABLE it_knowledge (
  knowledge_id     BIGINT(20)    NOT NULL AUTO_INCREMENT COMMENT '文章ID',
  title            VARCHAR(200)  NOT NULL COMMENT '标题',
  content          LONGTEXT      NOT NULL COMMENT '内容（富文本）',
  category_id      BIGINT(20)    NOT NULL COMMENT '分类ID',
  source_ticket_id BIGINT(20)    DEFAULT NULL COMMENT '来源工单ID',
  author_id        BIGINT(20)    NOT NULL COMMENT '作者ID',
  reviewer_id      BIGINT(20)    DEFAULT NULL COMMENT '审核人ID',
  status           VARCHAR(20)   NOT NULL DEFAULT 'DRAFT' COMMENT '状态（DRAFT/PENDING_REVIEW/PUBLISHED/ARCHIVED）',
  view_count       INT(4)        NOT NULL DEFAULT 0 COMMENT '浏览次数',
  like_count       INT(4)        NOT NULL DEFAULT 0 COMMENT '点赞次数',
  is_top           CHAR(1)       DEFAULT '0' COMMENT '是否置顶（0否 1是）',
  publish_time     DATETIME      DEFAULT NULL COMMENT '发布时间',
  del_flag         CHAR(1)       DEFAULT '0' COMMENT '删除标志',
  create_by        VARCHAR(64)   DEFAULT '' COMMENT '创建人',
  create_time      DATETIME      DEFAULT NULL COMMENT '创建时间',
  update_by        VARCHAR(64)   DEFAULT '' COMMENT '更新人',
  update_time      DATETIME      DEFAULT NULL COMMENT '更新时间',
  remark           VARCHAR(500)  DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (knowledge_id),
  KEY idx_category_id (category_id),
  KEY idx_author_id (author_id),
  KEY idx_status (status),
  FULLTEXT INDEX ft_knowledge_search (title, content) WITH PARSER ngram
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='知识文章表';

CREATE TABLE it_knowledge_tag (
  tag_id        BIGINT(20)    NOT NULL AUTO_INCREMENT COMMENT '标签ID',
  knowledge_id  BIGINT(20)    NOT NULL COMMENT '文章ID',
  tag_name      VARCHAR(50)   NOT NULL COMMENT '标签名称',
  create_time   DATETIME      DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (tag_id),
  KEY idx_knowledge_id (knowledge_id),
  KEY idx_tag_name (tag_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='知识文章标签表';
```

**知识库状态流转**：

```
DRAFT → PENDING_REVIEW → PUBLISHED → ARCHIVED
  ↑          ↓
  └── 驳回 ──┘
```

**Phase 3验收标准**：
- 知识文章可创建、编辑、提交审核、发布、下架
- 全文搜索支持中文分词，结果按相关度排序
- 标签和分类可过滤搜索结果
- 工单关闭后可一键生成知识文章草稿
- 知识文章详情页展示关联工单信息
- 浏览次数和点赞功能正常

**技术要点**：
- MySQL FULLTEXT索引使用ngram解析器，token_size=2（中文双字分词）
- 搜索SQL：`SELECT ... FROM it_knowledge WHERE MATCH(title, content) AGAINST(#{keyword} IN NATURAL LANGUAGE MODE) AND status = 'PUBLISHED' AND del_flag = '0'`
- LIKE兜底：当关键词长度 < 2（ngram最小token）时降级为LIKE搜索
- 参考迭代2教训：**Mapper接口参数名必须与XML绑定名一致**

---

### 3.6 Phase 4：对象存储升级（M3-D）

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.6.1 | 存储接口抽象 | IStorageService接口定义：upload、download、delete、getUrl | 0.5天 | 接口定义 | 后端 | P0 | 无 |
| 3.6.2 | 本地存储实现 | LocalStorageServiceImpl（基于现有附件逻辑重构） | 0.5天 | 本地实现 | 后端 | P0 | 3.6.1 |
| 3.6.3 | MinIO存储实现 | MinioStorageServiceImpl：bucket管理、文件上传/下载/删除、预签名URL | 1天 | MinIO实现 | 后端 | P1 | 3.6.1, 3.0.4 |
| 3.6.4 | 存储配置切换 | application.yml配置项 + @ConditionalOnProperty动态选择实现 | 0.5天 | 配置切换 | 后端 | P0 | 3.6.2, 3.6.3 |
| 3.6.5 | 附件服务改造 | ItTicketAttachmentServiceImpl改用IStorageService | 0.5天 | 服务改造 | 后端 | P0 | 3.6.1 |

**存储配置示例**：

```yaml
itsm:
  storage:
    type: local          # local 或 minio
    local:
      path: /data/itsm/upload
    minio:
      endpoint: http://localhost:9000
      access-key: minioadmin
      secret-key: minioadmin
      bucket: itsm-files
```

**Phase 4验收标准**：
- 配置 `itsm.storage.type=local` 时使用本地文件存储
- 配置 `itsm.storage.type=minio` 时使用MinIO对象存储
- 切换存储方式只需修改配置，无需修改代码
- 现有附件上传/下载功能不受影响

---

### 3.7 Phase 5：集成验收（M3-E）

| 序号 | 任务 | 内容 | 工作量 | 交付物 | 负责人 | 优先级 | 前置依赖 |
|------|------|------|--------|--------|--------|--------|----------|
| 3.7.1 | 全流程联调 | 创建→提交→审批→分配→评论→处理→解决→验证→评价→关闭→生成知识 | 1天 | 联调记录 | 全栈 | P0 | Phase 1-4 |
| 3.7.2 | 邮件联调 | 各事件邮件触发验证、模板渲染验证、重试机制验证 | 0.5天 | 邮件测试 | 后端 | P0 | 3.1.x |
| 3.7.3 | 权限与数据范围检查 | 评论/评价/知识库权限验证，内部备注可见性 | 0.5天 | 检查记录 | 全栈 | P0 | Phase 2-3 |
| 3.7.4 | 回归测试 | 迭代1-2功能不回归（工单CRUD、工作流、SLA、通知） | 0.5天 | 测试结果 | 全栈 | P0 | Phase 1-4 |
| 3.7.5 | 单元/集成测试 | 邮件、评论、评价、知识库、存储切换测试用例 | 1天 | 测试代码 | 后端 | P0 | Phase 1-4 |
| 3.7.6 | 文档更新 | 更新接口文档、表结构文档、AGENTS.md | 0.5天 | 文档 | 全栈 | P1 | 3.7.1 |

**Phase 5验收标准**：
- 迭代1-2所有功能正常运行，无回归
- 迭代3新增功能全部可用
- 单元测试数量 ≥ 30个（目标总测试数 ≥ 130）
- `mvn clean install` 通过
- `npm run build:prod` 通过

---

## 四、工作量汇总

| Phase | 内容 | 工作量 | 占比 |
|-------|------|--------|------|
| Phase 0 | 前置整理与环境准备 | 2天 | 12.9% |
| Phase 1 | 邮件通知 | 3.5天 | 22.6% |
| Phase 2 | 工单互动（评论+评价+变更追踪） | 5.5天 | 35.5% |
| Phase 3 | 知识库 | 5天 | 32.3% |
| Phase 4 | 对象存储升级 | 2天 | 12.9% |
| Phase 5 | 集成验收 | 2.5天 | 16.1% |
| **合计** | | **约15.5天** | |

> 注：Phase 4（MinIO）可与Phase 2/3并行开发，实际关键路径约13.5天。

### 关键路径

```
Phase 0 (2天) → Phase 1 (3.5天) → Phase 2 (5.5天) → Phase 3 (5天) → Phase 5 (2.5天)
                                                        ↑
                                        Phase 4 (2天) ──┘ (可与Phase 2/3并行)
```

---

## 五、验收标准

### 5.1 迭代3验收标准（6项）

| # | 验收标准 | 验证方式 | 关联Phase |
|---|----------|----------|-----------|
| 1 | 邮件通知可发送，失败可记录并重试 | 触发工单分配/解决/SLA预警事件，验证邮件收到；模拟SMTP故障，验证FAILED记录和重试 | Phase 1 |
| 2 | 工单评论、内部备注、回复功能正常 | 在工单详情页添加评论、回复、内部备注，验证列表展示和权限控制 | Phase 2 |
| 3 | 工单验收和评价流程闭环 | 工单关闭后提交评价，验证一单一评、多维评分、1-2星主管通知 | Phase 2 |
| 4 | 知识库文章可发布、搜索、关联工单 | 创建文章→审核→发布→搜索→关联工单，验证全流程 | Phase 3 |
| 5 | MinIO和本地存储可通过配置切换 | 修改配置项切换存储方式，验证上传/下载功能正常 | Phase 4 |
| 6 | 工单关键字段变更可追溯 | 修改工单优先级/处理人/分类，验证变更记录自动生成 | Phase 2 |

### 5.2 质量门禁

| 门禁项 | 标准 |
|--------|------|
| 编译 | `mvn clean install -DskipTests` 通过 |
| 单元测试 | 新增 ≥ 30个测试，总数 ≥ 130，全部通过 |
| 权限 | 所有Controller方法保留 `@PreAuthorize` |
| 数据 | 所有查询过滤 `del_flag = '0'` |
| 前端 | `npm run build:prod` 通过 |
| 回归 | 迭代1-2功能无回归 |

---

## 六、资源需求

### 6.1 人力资源

| 角色 | 人员 | 职责 | 投入比例 |
|------|------|------|----------|
| 后端开发 | 开发者A | 邮件服务、评论、评价、变更追踪、知识库后端、存储接口 | 100% |
| 前端开发 | 开发者B | 评论组件、评价组件、知识库页面、搜索页面、存储配置 | 100% |
| 测试 | 开发者A+B | 单元测试、集成测试、回归测试 | 各20% |

### 6.2 技术资源

| 资源 | 用途 | 获取方式 |
|------|------|----------|
| spring-boot-starter-mail | 邮件发送 | Maven中央仓库 |
| spring-boot-starter-thymeleaf | 邮件模板渲染 | Maven中央仓库 |
| io.minio:minio | MinIO Java SDK | Maven中央仓库 |
| MySQL FULLTEXT + ngram | 知识库全文搜索 | MySQL 8.x内置 |
| SMTP服务器 | 邮件发送 | QQ邮箱SMTP（免费） |
| MinIO Docker | 对象存储 | Docker Hub |

### 6.3 新增Maven依赖

```xml
<!-- itsm-ticket/pom.xml -->
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-mail</artifactId>
</dependency>
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-thymeleaf</artifactId>
</dependency>
<dependency>
    <groupId>io.minio</groupId>
    <artifactId>minio</artifactId>
    <version>8.5.7</version>
</dependency>
```

### 6.4 新增前端依赖

无新增前端npm包。知识库页面使用现有Element Plus组件。

---

## 七、风险评估与应对

### 7.1 风险清单

| 编号 | 风险描述 | 概率 | 影响 | 等级 | 应对措施 |
|------|----------|------|------|------|----------|
| R3-01 | MySQL FULLTEXT中文搜索效果不佳，ngram分词粒度不合适 | 中 | 中 | 🟡 | 准备LIKE兜底方案；token_size=2覆盖大部分中文场景；搜索结果可叠加标签过滤提升精度 |
| R3-02 | SMTP邮件被识别为垃圾邮件 | 中 | 低 | 🟡 | 配置SPF/DKIM记录；使用企业邮箱SMTP；邮件内容避免触发垃圾邮件规则 |
| R3-03 | MinIO Docker环境搭建失败 | 低 | 中 | 🟡 | Phase 4可延后，本地存储兜底；MinIO非关键路径，可降级为迭代4 |
| R3-04 | 邮件模板渲染异常（Thymeleaf与现有视图冲突） | 低 | 高 | 🟡 | Thymeleaf配置为非WEB模式（`spring.thymeleaf.mode=HTML`），模板放在`resources/templates/email/`，不影响现有页面渲染 |
| R3-05 | 知识库审核流程与工作流引擎集成复杂 | 低 | 中 | 🟡 | 知识库审核使用简单状态流转（DRAFT→PENDING_REVIEW→PUBLISHED），不接入wf_*工作流引擎 |
| R3-06 | 迭代2遗留缺陷影响迭代3开发 | 中 | 高 | 🟠 | Phase 0优先处理迭代2遗留项；SLA状态展示缺失需在Phase 0修复 |
| R3-07 | 评论/评价功能引入新的安全风险（XSS、越权） | 中 | 高 | 🟠 | 评论内容经过XSS过滤；评价接口校验评价人身份；内部备注校验角色权限 |
| R3-08 | 新增表和功能导致菜单权限数据膨胀 | 低 | 低 | 🟢 | 按模块组织菜单；权限命名遵循`itsm:comment:*`、`itsm:evaluation:*`、`itsm:knowledge:*`规范 |

### 7.2 风险应对优先级

1. **R3-06（迭代2遗留）**：Phase 0必须完成，否则阻塞后续开发
2. **R3-07（安全风险）**：每个Phase验收时检查权限和XSS
3. **R3-01（搜索效果）**：LIKE兜底方案提前准备
4. **R3-03（MinIO）**：可降级，不影响核心功能

---

## 八、迭代2经验教训应用

基于迭代2的开发和验收过程，以下经验教训将直接应用于迭代3：

| # | 经验教训 | 应用方式 |
|---|----------|----------|
| L2-01 | 新增状态转换需要全栈实现（枚举+API+SQL+前端+测试） | 每个新功能（评论、评价、知识库）按全栈清单逐项验证，避免遗漏 |
| L2-02 | v-hasPermi空数组时必须保持元素可见 | 新增前端权限指令时，else分支保持可见 |
| L2-03 | 通知收件人禁止硬编码 | 邮件收件人从工单数据动态解析（assignee_id、create_by） |
| L2-04 | 通知sendStatus需要PENDING/SENT/FAILED三态 | 邮件发送日志复用it_notification表，状态跟踪与站内通知一致 |
| L2-05 | WebSocket连接必须验证JWT过期 | 邮件发送也需验证收件人有效性 |
| L2-06 | SLA配置缺失应返回警告而非静默失败 | 知识库搜索无FULLTEXT索引时降级为LIKE并返回提示 |
| L2-07 | 修复可能引入新缺陷 | 每次修复后运行全量测试，不仅验证修复点 |
| L2-08 | Mapper接口与XML参数必须一致 | 代码评审时重点检查Mapper参数绑定 |
| L2-09 | WebSocket路径前后端必须一致 | 邮件模板中的链接路径与前端路由一致 |
| L2-10 | 骨架代码85%完成度不等于功能可用 | 每个Phase完成后进行功能验收，不仅看编译通过 |

---

## 九、Git分支策略

```
develop
  └── feature/itsm-iteration3
        ├── feature/email-notification     Phase 1: 邮件通知
        ├── feature/ticket-comment         Phase 2.1: 工单评论
        ├── feature/ticket-evaluation      Phase 2.2: 验收评价
        ├── feature/ticket-change-tracking Phase 2.3: 变更追踪
        ├── feature/knowledge-base         Phase 3: 知识库
        └── feature/minio-storage          Phase 4: MinIO存储
```

**提交格式**：`<type>(scope): <subject>`

示例：
```
feat(email): add EmailService with async sending
feat(email): add Thymeleaf email templates for ticket events
feat(comment): add ticket comment CRUD API
feat(evaluation): add ticket evaluation with multi-dimension rating
feat(knowledge): add knowledge base CRUD and full-text search
feat(storage): add IStorageService interface and MinIO implementation
test(email): add email service unit tests
fix(comment): fix comment type visibility check
```

---

## 十、数据库脚本规划

```
sql/
├── itsm_ticket_comment.sql        [新增] it_ticket_comment 表 + 菜单权限
├── itsm_ticket_evaluation.sql     [新增] it_ticket_evaluation 表 + 菜单权限
├── itsm_ticket_change_log.sql     [新增] it_ticket_change_log 表
├── itsm_knowledge.sql             [新增] it_knowledge + it_knowledge_tag 表 + FULLTEXT索引 + 菜单权限
└── itsm_menu_v3.sql               [新增] 迭代3菜单与权限数据
```

**菜单权限规划**：

| 权限标识 | 说明 | 类型 |
|----------|------|------|
| itsm:comment:list | 评论列表 | 按钮 |
| itsm:comment:add | 添加评论 | 按钮 |
| itsm:comment:remove | 删除评论 | 按钮 |
| itsm:evaluation:list | 评价列表 | 按钮 |
| itsm:evaluation:add | 提交评价 | 按钮 |
| itsm:evaluation:query | 查询评价 | 按钮 |
| itsm:knowledge:list | 知识库列表 | 菜单 |
| itsm:knowledge:query | 知识库搜索 | 按钮 |
| itsm:knowledge:add | 创建文章 | 按钮 |
| itsm:knowledge:edit | 编辑文章 | 按钮 |
| itsm:knowledge:remove | 删除文章 | 按钮 |
| itsm:knowledge:review | 审核文章 | 按钮 |
| itsm:knowledge:publish | 发布文章 | 按钮 |

---

## 十一、新增后端代码结构规划

```
itsm-ticket/src/main/java/com/itsm/ticket/
  domain/ticket/
    ItTicketComment.java
    ItTicketEvaluation.java
    ItTicketChangeLog.java
  domain/knowledge/
    ItKnowledge.java
    ItKnowledgeTag.java
  mapper/ticket/
    ItTicketCommentMapper.java
    ItTicketEvaluationMapper.java
    ItTicketChangeLogMapper.java
  mapper/knowledge/
    ItKnowledgeMapper.java
    ItKnowledgeTagMapper.java
  service/ticket/
    IItTicketCommentService.java
    IItTicketEvaluationService.java
    IItTicketChangeLogService.java
  service/ticket/impl/
    ItTicketCommentServiceImpl.java
    ItTicketEvaluationServiceImpl.java
    ItTicketChangeLogServiceImpl.java
  service/knowledge/
    IItKnowledgeService.java
    IItKnowledgeTagService.java
  service/knowledge/impl/
    ItKnowledgeServiceImpl.java
    ItKnowledgeTagServiceImpl.java
  service/email/
    IEmailService.java
    EmailServiceImpl.java
  service/storage/
    IStorageService.java
    LocalStorageServiceImpl.java
    MinioStorageServiceImpl.java
  event/
    EmailEventListener.java          (新增监听器)
  enums/
    KnowledgeStatus.java
    CommentType.java
    ChangeType.java

itsm-admin/src/main/java/com/itsm/web/controller/itsm/
  ItTicketCommentController.java
  ItTicketEvaluationController.java
  ItTicketChangeLogController.java
  ItKnowledgeController.java
  ItKnowledgeTagController.java

itsm-ticket/src/main/resources/
  mapper/ticket/
    ItTicketCommentMapper.xml
    ItTicketEvaluationMapper.xml
    ItTicketChangeLogMapper.xml
  mapper/knowledge/
    ItKnowledgeMapper.xml
    ItKnowledgeTagMapper.xml
  templates/email/
    ticket-assign.html
    ticket-resolve.html
    sla-warning.html
    sla-breach.html

itsm-ticket/src/test/java/com/itsm/ticket/
  EmailServiceTest.java
  ItTicketCommentServiceTest.java
  ItTicketEvaluationServiceTest.java
  ItTicketChangeLogServiceTest.java
  ItKnowledgeServiceTest.java
  StorageServiceTest.java
```

---

## 十二、新增前端代码结构规划

```
itsm-ui/src/views/itsm/
  comment/
    CommentSection.vue              (工单评论组件，嵌入详情页)
  evaluation/
    EvaluationForm.vue              (评价表单组件)
    EvaluationDisplay.vue           (评价展示组件)
  knowledge/
    index.vue                       (知识库列表/管理页)
    detail.vue                      (知识文章详情页)
    search.vue                      (知识库搜索页)
  storage/
    config.vue                      (存储配置页面，可选)

itsm-ui/src/api/itsm/
  comment.js                        (评论API)
  evaluation.js                     (评价API)
  knowledge.js                      (知识库API)
  changeLog.js                      (变更记录API)
```

---

## 十三、进度跟踪机制

### 13.1 每日检查项

| 检查项 | 标准 |
|--------|------|
| 编译 | `mvn clean install -DskipTests` 通过 |
| 测试 | `mvn test` 通过，无新增失败 |
| 前端 | `npm run build:prod` 通过 |
| 代码 | 无新增P0/P1缺陷 |

### 13.2 Phase里程碑检查

| 里程碑 | 检查时间 | 检查内容 |
|--------|----------|----------|
| M3-A | Phase 1完成时 | 邮件可发送、模板渲染正确、事件集成正常 |
| M3-B | Phase 2完成时 | 评论/评价/变更追踪功能可用、权限正确 |
| M3-C | Phase 3完成时 | 知识库CRUD+搜索+关联工单可用 |
| M3-D | Phase 4完成时 | MinIO/本地存储可切换 |
| M3-E | Phase 5完成时 | 6项验收标准全部通过、无回归 |

### 13.3 缺陷管理

| 级别 | 定义 | 处理策略 |
|------|------|----------|
| P0 阻塞 | 核心功能完全不可用 | 立即修复，阻塞后续开发 |
| P1 重要 | 功能部分可用或数据不正确 | 当日内修复 |
| P2 一般 | UI展示问题、体验优化 | Phase 5统一处理 |
| P3 次要 | 文案、样式微调 | 可延后至迭代4 |

---

## 十四、与迭代4的衔接

迭代3完成后，需确保以下迭代4前置条件已满足：

| 前置条件 | 说明 | 验证方式 |
|----------|------|----------|
| 评价数据可统计 | 评价数据结构支持满意度统计 | it_ticket_evaluation表可按维度聚合 |
| 知识库数据可统计 | 知识库文章数、浏览量可查询 | it_knowledge表支持COUNT和SUM查询 |
| 存储接口稳定 | IStorageService接口定义不变 | 接口无breaking change |
| 事件总线可扩展 | 新增统计事件不影响现有监听器 | Spring Event解耦 |
| 测试基线 | 迭代3测试全部通过 | mvn test ≥ 130个测试通过 |

---

## 附录A：关键决策记录

| 编号 | 决策 | 理由 | 日期 | 状态 |
|------|------|------|------|------|
| D3-01 | 邮件使用Spring Boot Mail + Thymeleaf模板 | 项目已用Spring Boot全家桶，Thymeleaf原生支持 | 2026-05-18 | 已确认 |
| D3-02 | 知识库搜索使用MySQL FULLTEXT/ngram，不引入Elasticsearch | 数据量可控，减少索引同步复杂度（D-003延续） | 2026-05-18 | 已确认 |
| D3-03 | 知识库审核使用简单状态流转，不接入wf_*工作流引擎 | 知识审核流程简单，接入工作流引擎过度设计 | 2026-05-18 | 已确认 |
| D3-04 | MinIO通过IStorageService接口抽象，本地存储兜底 | 迭代1已有本地存储，MinIO可渐进式替换（D-006延续） | 2026-05-18 | 已确认 |
| D3-05 | 邮件发送日志复用it_notification表 | 避免新建邮件日志表，notification_type=EMAIL已支持 | 2026-05-18 | 已确认 |
| D3-06 | 评论支持内部备注（仅运维可见） | 区分外部沟通和内部讨论，符合ITIL实践 | 2026-05-18 | 已确认 |
| D3-07 | 评价采用一单一评、不可修改 | 防止评价刷分，保证评价真实性 | 2026-05-18 | 已确认 |

## 附录B：迭代3需求跟踪矩阵

| 需求编号 | 需求名称 | 优先级 | 迭代3任务 | 验收标准 |
|----------|----------|--------|-----------|----------|
| FR-NTF-002 | 邮件通知 | P1 | 3.1.x | #1 |
| FR-TK-003 | 工单处理与跟踪（评论补充） | P0 | 3.2.x | #2 |
| FR-TK-004 | 工单验收与关闭（评价补充） | P0 | 3.3.x | #3 |
| FR-TK-005 | 工单评价与反馈 | P1 | 3.3.x | #3 |
| FR-KB-001 | 知识文章管理 | P1 | 3.5.x | #4 |
| FR-KB-002 | 知识搜索 | P1 | 3.5.4 | #4 |
| NFR-SEC-010 | 文件上传安全（存储接口） | P0 | 3.6.x | #5 |
| 审计需求 | 变更追踪 | P1 | 3.4.x | #6 |
