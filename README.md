# PR0M3N4DE

**简体中文 | [English](README.en.md)**

> **一场穿行于建筑推理之中的漫游。**

建筑不是一眼望尽的。它在移动中展开，在序列中显现，在门槛、回返与修订之间，慢慢说出自己。PR0M3N4DE 把这份体悟带回落笔之前：设计的推理，也应当沿着一条可见的路径徐徐展开。

**设计不是一个答案，而是一连串决策。**

**机器负责秩序，人负责意义。**

**先可追溯，才谈得上信任。**

PR0M3N4DE 不试图替代建筑师的决策，它要保存的，是让决策得以被理解、被追问、并被接续下去的那条路径。

**最终方案不等于整个设计，演化过程本身就是设计的一部分。**

> **版本与命名说明。** 当前公开包版本为 **`0.5.0`**，仓库内实现的 Skill 标识仍保持为 `architectural-concept-design`（见 [`dist/architectural-concept-design-0.5.0.zip`](dist/architectural-concept-design-0.5.0.zip) 与其 `.sha256` 校验和）。`PR0M3N4DE` 是本项目的公开产品身份；本 README 不对既有契约、包标识符或历史发布记录作静默重命名。旧版全仓静态文件哈希清单（`PUBLIC-DISTRIBUTION-MANIFEST.json`）及重复中文副本（`README.zh-CN.md`）已废止，后续版本校验和统一随 GitHub Releases 发布。

---

## 为什么叫这个名字

`PR0M3N4DE` 取自建筑学中的 *promenade architecturale*（建筑漫步）：一栋建筑不是靠一张静止的图像被理解的，而是通过移动、序列、视点的转换、门槛与时间被慢慢读懂。名称中以 `0`、`3`、`4` 替代 `O`、`E`、`A`，让它在数字世界里一眼可辨，又不至于滑进千篇一律的 AI 命名套路。

同一个隐喻指引着这件工具的脾气：设计不该从一句提示词直接跳向一个黑盒形式，而应在状态、理由、空间操作、取舍与修订之间，一步步走成可看的序列：

```text
状态 → 操作 → 状态 → 操作 → 状态
```

PR0M3N4DE 是一个独立的开源项目，与勒·柯布西耶、Fondation Le Corbusier 以及任何建筑软件厂商均无关联。

---

## v0.5.0：回到画图桌边，让每一次修改都算数

很长一段时间里，AI 介入建筑前期只有两种样子：要么吐出一张漂亮却经不起尺子量一下的效果图，要么塞给你一份冗长却落不到平面上的分析报告。

在 **`v0.5.0`** 中，PR0M3N4DE 试着走第三条路——**从自然语言轻装起步，把草图画在可复算的米制平面上，并且让下一轮修改真正接着上一轮走。**

你不再需要先填完十三张表格才能开口。你可以从一句“我拿到了任务书，但还不知道从哪下手”开始，也可以只读一个案例、准备一次场地踏勘，或者在一个给定的矩形布局容器里，先长出两套空间组织截然不同的单层小型公共建筑 D1 草案。当你说：

> 「保留方案 A 的入口并锁住前厅轮廓，借用方案 B 的阅览组织，把活动室再放宽一点，其余先待定。」

它不会像抽卡一样把整张图推倒重来，而是守住你显式锁定的几何轮廓，沿着同一份可编辑 SVG 几何源重新核算面积、越界、重叠与交通接续；一旦发现硬条件冲突，它会停下来把选择权交还给你，同时保留上一版可回返的路。

---

## 从此刻的问题出发：8 个独立入口

这些不是必须按顺序打卡的关卡，而是对应建筑师日常工作的 **8 个独立切入点**，覆盖**新建、改造与混合项目**（详细路由见 [`SKILL.md`](skills/architectural-concept-design/SKILL.md)）：

| 你此刻想做的事 | 对应参考依据 | 可直接带走的阶段成果 |
| --- | --- | --- |
| 读懂任务书，找到第一步 | [`brief-analysis.md`](skills/architectural-concept-design/references/brief-analysis.md) | 建筑语言拆解、影响后续的缺项清单、可立刻动笔的小切口 |
| 拆解一个你提供的案例 | [`concept-options-and-decisions.md`](skills/architectural-concept-design/references/concept-options-and-decisions.md) | 空间操作提炼、来源与解读分层、迁移条件与代价 |
| 准备场地踏勘或整理调研记录 | [`site-context-analysis.md`](skills/architectural-concept-design/references/site-context-analysis.md) | 可执行的踏勘清单，或可追溯的场地制约与待补项 |
| 梳理功能、面积与交通流线 | [`program-area-and-circulation.md`](skills/architectural-concept-design/references/program-area-and-circulation.md) | 经脚本复算的面积表、邻接关系与动静流线组织 |
| 生成或深化概念与结构假设 | [`concept-options-and-decisions.md`](skills/architectural-concept-design/references/concept-options-and-decisions.md) · [`grid-core-height-hypotheses.md`](skills/architectural-concept-design/references/grid-core-height-hypotheses.md) | 可绘制的空间关系、可比较的柱网／核心筒／层高假设与取舍 |
| 多案比较、局部采用与修订 | [`option-comparison-decision-handoff.md`](skills/architectural-concept-design/references/option-comparison-decision-handoff.md) | 实质差异对照、只采用指定局部并在深化前复核冲突 |
| 绘制并续改单层 D1 功能块草案 | [`working-design-context.md`](skills/architectural-concept-design/references/working-design-context.md) · [`concept-layout-checks.md`](skills/architectural-concept-design/references/concept-layout-checks.md) | 米制可编辑 SVG、同源面积与几何校验、同版续改与回退 |
| 记住你明确确认的长期习惯 | [`project-preferences.md`](skills/architectural-concept-design/references/project-preferences.md) | 项目内隔离、可随时纠正／停用／彻底遗忘的工作偏好 |

> 对改造与混合项目， Skill 会区分既有构件、保留要求的出处与确定性、候选干预方式及新旧界面——标成“新建”并不会抹去一条真实存在的保留约束。

---

## v0.5.0 的四根支柱

### 1. 单层 D1 矩形功能块草案与同源几何校验

面向单层小型公共建筑这一首批支持切片，模型在给定矩形容器内自主推演具有明确单位、位置、尺寸与面积的矩形功能块及交通预留，并生成双轨可追溯图面（可编辑源 `*.editable.svg` 与编译字形路径输出 `*.compiled.svg`；见 [`svg-dual-asset-pipeline.md`](skills/architectural-concept-design/references/svg-dual-asset-pipeline.md)）。

同一份 SVG 几何源驱动图纸、面积表与修订说明，并可由只读确定性脚本独立复核（不修改原图、不充当黑盒求解器）：

```bash
python skills/architectural-concept-design/scripts/check_concept_layout.py \
  <project>/revision.svg --width 24 --depth 18 --required S-001,S-002
```

检查器核验必要功能覆盖、容器边界、正面积零重叠、各功能块与真实交通块的正长度共边接续、由几何直接导出的面积汇总，以及通过 `--expect-sha256` 绑定的源文件哈希与属性级显式锁定。

### 2. 让记忆留在项目里，不越界，也不失忆

- **`DESIGN-CONTEXT.md`（共同的设计依据）**：像一张压在硫酸纸下面的底稿索引，按需维护当前有效版本、事实依据、**“采用的空间关系”** 与 **“显式锁定的几何属性”**，把图纸与当次检查哈希绑定在同一版上。旧检查不能冒名挂到新图上；外部手改尚未回读时，绝不冒称已同步。
- **`DESIGN-PREFERENCES.md`（经确认的项目习惯）**：只有当你明确说出“以后都这样”时，才在当前授权项目内记下一条持续工作习惯。当下指令永远优先于历史偏好；单次尺寸或几何锁定留在设计上下文，不混入偏好。支持随时读取、纠正、停用、忘记与删除，不从隐藏副本暗中复活，不跨项目窥探画像，也绝不进入公开 Skill 发布包。

### 3. 五级证据纪律与建筑学的具体性

PR0M3N4DE 刻意避开不产生空间后果的陈词滥调。“回应场地”“营造丰富的空间层次”“与自然共生”都只是愿望，还不足以检验一个设计动作。每当描述一次空间操作，都应在证据允许的范围内接上这条具体链条：

```text
证据 → 约束 → 操作 → 后果
```

所有记录在语意或结构上区分五个层级：**`PROVIDED`（项目提供）**、**`VERIFIED`（已核实）**、**`INFERRED`（推断）**、**`ASSUMED`（假设）** 与 **`PROPOSED`（提议）**（见 [`brief-and-evidence.md`](skills/architectural-concept-design/references/brief-and-evidence.md) 与 [`evidence.schema.json`](skills/architectural-concept-design/references/evidence.schema.json)）。缺失的红线退界或层高宁可留白，也不会被静默改写成事实。

### 4. 按需启用的正式纪律（不挡在日常落笔之前）

除轻量自然语言工作流外，仓库依然完整保留了经确定性脚本与 Schema 约束的正式路径，仅在你明确需要时启用：

| 正式／可选能力 | 用途与边界 | 对应入口 |
| --- | --- | --- |
| 十三字段规范化任务书台账 | 把松散输入整理为显式标注 `PROVIDED / UNKNOWN / MISSING` 的结构化台账，不替人凭空设计 | [`normalized-brief-ledger.md`](skills/architectural-concept-design/references/normalized-brief-ledger.md) · [`normalize_project_brief.py`](skills/architectural-concept-design/scripts/normalize_project_brief.py) |
| 正式项目状态包与失效传播 | 装配并校验已由人撰写核心章节的状态包，追踪依赖与下游过期状态 | [`project-state-assembly.md`](skills/architectural-concept-design/references/project-state-assembly.md) · [`assemble_project_state.py`](skills/architectural-concept-design/scripts/assemble_project_state.py) · [`validate_state.py`](skills/architectural-concept-design/scripts/validate_state.py) |
| 面积表独立复算 | 对显式面积表做确定性加总与核对 | [`check_area_schedule.py`](skills/architectural-concept-design/scripts/check_area_schedule.py) |
| 教学引导路径 | 面向指定教学场景的阶段卡片与确认式选择路由，不作为所有日常设计的默认门禁 | [`student-workflow-routing.md`](skills/architectural-concept-design/references/student-workflow-routing.md) |
| 受控来源访问边界 | 本地来源注册表、预算与遭拒即停纪律（未登记域名默认拦截，禁止绕过反爬） | [`source-access-registry.json`](skills/architectural-concept-design/references/source-access-registry.json) · [`runtime-source-access-gate.md`](skills/architectural-concept-design/references/runtime-source-access-gate.md) |
| 可选实验演示交接 | 仅作可选实验路径，不作为常规建筑工作的前置条件或发布阻塞项 | [`state-only-presentation-handoff.md`](skills/architectural-concept-design/references/state-only-presentation-handoff.md) |

---

## 它刻意保持诚实的地方

在建筑里，克制比喧哗更难。PR0M3N4DE 刻意为自己划下几道绝不越过的线：

- **共边只是接续的意图，不是一扇已被证明的门。** 几何检查通过，只说明支持的矩形块未越界、未重叠且与交通预留存在正长度共边；它**不构成**建筑规范、规划许可、消防疏散、无障碍、采光声学、结构安全、造价或施工可行性结论。
- **单层矩形 D1 只是当前可复算的支持切片，不是建筑学的全部。** 场地边界不等于获批建筑退界，净功能块分配不等于总建筑面积；更复杂的地形、多层竖向交通与精细建构仍需建筑师在专业工具中推进。
- **被人类采用的 AI 草案，依然诚实保留 AI 草案的身份。** PR0M3N4DE 不会替你拍板，也不会把 AI 起草的内容伪装成人工创作来通过任何正式声明。
- **如实披露当前的验证范围。** `v0.5.0` 的 D1 几何检查、连续修订约束与纯净安装已通过工程与样例验证，但**独立建筑专业同伴评阅仍待开展**，相对 `v0.4.0` 的真实用户有效完成率与省时收益尚未经统计验证，**真实人类试点尚未执行（`HUMAN_PILOT_RESULT=not-performed`）**；PPT／WPS 往返保持可选实验状态，不宣称 Microsoft PowerPoint 或 Qwen Office 兼容性。
- **不越界的网络与隐私边界。** 不自由抓取网页、不绕过访问控制或反爬机制、不将私有项目材料或第三方媒体混入公开包。

---

## 写给谁

PR0M3N4DE 不是为缺乏判断力的人准备的一键出图器。它想做的，是把你本就拥有的建筑判断力擦亮、放大、留痕：

```text
建筑系学生   → 让直觉背后的空间推理显形，改图有据可依
青年建筑师   → 加速前期任务书拆解、多案比较与局部迭代
资深建筑师   → 守住项目上下文记忆、一致性复算与决策轨迹
```

一件好的设计工具，应当随着使用者眼光变高而越来越顺手，而不是相反。

---

## 更远的漫步：未来方向（尚未实现）

公开愿景指向一片更清澈的建筑推理工作场域，以下方向属于长期演进蓝图，**不代表当前版本已经实现**：

```text
Architecture State
        ↓
Design Grammar
        ↓
Hypotheses
        ↓
Design Operations
        ↓
Options
        ↓
Human Decision
        ↓
Geometry Operations
        ↓
SketchUp / Rhino / CAD / BIM
```

- **设计语法（Design Grammar）与通用设计操作（Design Operations）**：让每一次切削（`Carve`）、退台（`Terrace`）或轴线重组，都能以结构化操作历史记录动因、后果与受影响系统；
- **面向特定建筑类型的领域包（Domain Packs）**：坚持**先做深、再做广**，先把一个建筑类型打透，再逐步扩展，绝不在工作流未定型前盲目微调模型；
- **克制、守边界的几何与外部工具协同**：未来在保留同一套证据纪律与人类决策权的前提下，探索更可读的可视化工作界面以及受控的 SketchUp / Rhino / CAD / BIM 协同。

上述每一项都需要独立的需求审定、契约、测试与评审；写在这里，不构成当前版本的支持承诺。

---

## 安装、使用与项目地图

你可以直接获取公开包 [`dist/architectural-concept-design-0.5.0.zip`](dist/architectural-concept-design-0.5.0.zip)（校验和见 [`dist/architectural-concept-design-0.5.0.zip.sha256`](dist/architectural-concept-design-0.5.0.zip.sha256)，安装与验证细则见 [`release-installation.md`](skills/architectural-concept-design/references/release-installation.md)），或直接把 `skills/architectural-concept-design/` 加载到支持 Skill 的 AI 编码／协作客户端中。

日常协作无需检出完整源码；如需在本地运行确定性校验脚本，使用 Python 3.13（或 `uv` 锁定环境）：

```bash
uv sync --project skills/architectural-concept-design --frozen

# 校验单层 D1 矩形工作 SVG 并复算面积与边界
uv run --project skills/architectural-concept-design --frozen --no-sync python \
  skills/architectural-concept-design/scripts/check_concept_layout.py \
  <project>/revision.svg --width 24 --depth 18 --required S-001,S-002

# 独立复算面积表
uv run --project skills/architectural-concept-design --frozen --no-sync python \
  skills/architectural-concept-design/scripts/check_area_schedule.py \
  <area-schedule.json>
```

### 公开包目录结构

```text
LICENSE                                     # Apache-2.0 开源许可证
NOTICE                                      # 公开包声明文件
CONTRIBUTING.md                             # 参与贡献与单人维护者合并说明
.gitattributes                              # 自动统一 UTF-8 / LF 换行
dist/
├── architectural-concept-design-0.5.0.zip         # 可直接安装的 v0.5.0 Skill 归档
└── architectural-concept-design-0.5.0.zip.sha256  # 归档 SHA-256 校验和
skills/architectural-concept-design/
├── SKILL.md                                # 核心自然语言工作流与 8 入口路由
├── references/                             # 建筑学指导、证据契约、D1 校验与上下文规范
├── scripts/                                # 只读几何检查、面积复算、双轨 SVG 与打包脚本
├── assets/                                 # 可打包的本地静态模板与资产
├── pyproject.toml           # 锁定版本的 Python 运行时元数据（0.5.0）
└── uv.lock                                 # 锁定的运行时依赖
```

> **许可与隐私边界**：本公开包中的源码采用 [Apache-2.0](LICENSE) 许可证；该许可不授予对任何被排除的第三方内容、用户项目输入或生成交付物的权利。公开分发严格排除私有项目文件、用户偏好记录、凭据、开发夹具与一切第三方来源媒体。

---

PR0M3N4DE 是一处让建筑推理显形的地方：不是让建筑师退场，而是让每一次落笔、锁定与回返，都能被清楚地看见、被认真地质询、被稳妥地接续下去。

**不只关心建筑最终成为了什么，也关心它如何、为何成为了这样。**
