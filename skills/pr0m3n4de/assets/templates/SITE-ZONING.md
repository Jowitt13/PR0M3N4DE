# 从场地依据到分区确认

对新委托，先用 `pr0m3n4de.exe zoning start <项目目录>` 建立项目停点。所有项目输入、模型、派生图和状态保存在同一个项目目录或其子目录。重开先运行 `zoning status <项目目录>`，并阅读项目里的 DESIGN-MEMORY.md。命令退出码 2 时，把具体原因和需要的材料告诉设计者。宿主不能运行 EXE 时保留待核状态。

## 先问清研究范围

核对设计或改造的对象、使用者、保留范围和未答事项。请设计者指出用哪张底图、哪个边界、哪些对象允许先比较。把选定的 PDF、CAD 或测绘图按可靠标尺导出为正北朝上的 PNG/JPEG。保留原件，记录图号、版本、方向、校准所用的控制尺寸与图上位置。按米录入图像的西、南、东、北坐标和研究边界多边形。图像上下分别是北与南。比例、边界或许可范围待定时停下来询问。

`assets/minimal-project/zoning/proposal.json` 是可复制的合成样例。实际项目换成自己的资料。可先只填写 `project`、`object`、`base`，把边界与底图交给设计者核对。收到实际答复后运行：

```text
pr0m3n4de.exe zoning boundary <项目目录> proposal.json --by "<确认者>" --reply "<原话与适用范围>"
```

## 依据怎样落到图上

围绕使用者的一天核对六项材料。地形决定坡向、可达高差或保留台地；周边环境决定界面、对景和噪声回避；气候影响朝向、遮蔽与室外停留；交通影响访客、服务与消防接口；文化习俗影响使用时段和空间尺度；使用活动决定相邻关系与动静分区。每项写明项目实际来源、观察、设计后果、落图位置和核验方法。缺资料就填 `unknown`，指出缺什么、哪项决定暂按假设比较、怎样验证。空泛的地区印象不能代替本案资料。

在同一张底图试排至少两个方向，例如比较低层沿街与叠层靠院的入口、房屋、公共活动场与运维线。每个对象使用稳定编号。入口须接到流线，步行线须联系入口与房屋或活动空间，服务线须联系场地边界或入口与服务目的地。引擎按平面 0.10 米容差核对连续性；门洞、净宽和高差在深化阶段复核。标清每栋的用途、占地轮廓和假定层数。米制基底 × 层数给出逐栋粗建筑面积；面积口径、层间轮廓变化与经营净面积留待深化核实。

```text
pr0m3n4de.exe zoning review <项目目录> proposal.json
```

把返回的 HTML 给设计者看，说明两种布局怎样回应上述依据、各栋粗面积和仍待核的条件。页面使用实际图像、研究边界和编号叠图。把 review 摘要一起保存。此时等待设计者，可以接受、局部采纳、要求重画或暂缓。要求重画时保留历史锁，修改候选并重新 review。

## 收到局部答复

从真人原话中确定**方案与对象编号**。只选已获准的对象。若只确认 P 栋用途，传 `--only P:use`；若只确认层数、轮廓或入口位置，可分别选 `P:floors`、`P:polygon`、`G:point`。未选属性可以在下一轮调整。不要把“入口不错”推断为同意整案。下面命令中的文字均须替换为实际答复。

```text
pr0m3n4de.exe zoning adopt <项目目录> --review <摘要> --option <方案编号> --only <已选对象编号> --by "<确认者>" --reply "<真人原话>"
pr0m3n4de.exe zoning status <项目目录>
```

逐项回读 locks 和 history，复述哪些已采纳、哪些仍待答。接受多个对象时在 --only 后逐项列编号。换底图或编辑当前提案后先重审。若设计者明确撤回某项，运行 `zoning release <项目目录> --review <摘要> --only <对象编号> --by "<确认者>" --reply "<撤回原话>"`。已有锁与新方向冲突时先请人决定。

B 批交接逐项附上已确认对象、对应审阅摘要、剩余决定与核查项。状态 ZONING_CONFIRMED 只表示分区对象已被选定；CHECKS_PENDING 表示仍有宏观依据待核。受管项目从以下入口进入已确认栋号的体量深化。

## 按确认范围深化体量

运行 `zoning status`。在当前审阅版本达到 `ZONING_CONFIRMED` 后，把本轮拟深化的栋号和逐层体量写入项目内的 JSON。审阅摘要和方案编号取自项目状态。以下数值演示南案接待房的一层体量，层高属于拟议值。设计者只批准分区时，送审说明仍需区分已锁分区与拟议层高、退台和地下层用途。

```json
{
  "review": "<替换为本次审阅的64位摘要>",
  "option": "south",
  "buildings": {
    "P": [
      {"level":"F1","base_m":0,"height_m":4,"polygon":[[12,9],[24,9],[24,17],[12,17]]}
    ]
  }
}
```

```text
pr0m3n4de.exe zoning detail <项目目录> storeys.json --target study
```

按栋号读取已锁用途、层数与轮廓。层数按本轮锁定的总层数核对，含地下层。分区提案在对应栋号填写 `below_grade_floors` 并重新审阅、采纳后，才可放行该数量的地下层。历史提案省略此项时，地下空间仍待确认。若原审阅口径不清，先问设计者并回到分区审阅。沿用底图坐标与米制尺寸。地上首层的零点轮廓与已锁基底相符，其余层可在基底内退台。整栋全地下时按地下各层轮廓的投影并集核对已锁基底，最上层顶面允许低于地面。各层标高须连续。改变地下层数或超出基底时，回到设计者确认。

### 从建筑核查到出图

1. 在 `storeys.json` 的 `brief` 填入项目内相对路径 `file`、原件的 `sha256` 和图号、条款或页码 `reference`。先运行下方 `check` 命令取得 `scope_sha256`。
2. 按 [建筑核查输入](DETAIL-ARCHITECTURE.md) 在 `architecture` 录入同范围的统计边界、房间、门窗、到达线路、连廊端点、实排座位与通道。核查返回各项判断、对象与实测数值。列出未核项向设计者核实。若有失败项，用 `study` 留存诊断和工作图，修正后再出图。
3. 在 `sheet_requirements` 填写任务书的图幅、比例、覆盖范围与剖切要求。例如南案的 A2 图纸要求可写为 `{"paper":"A2","scales":{"site":200,"plan":100},"required_volumes":["P:F1","Q:F1"],"sections":[{"id":"P-Q","volume":"P:F1","start":[0,13],"end":[55,13],"required_volumes":["Q:F1"],"required_rooms":["P-Hall","Q-Shop"]}],"board_count":{"min":2,"max":3}}`。纸幅可填 A3、A2、A1 或 A0，比例填写分母。展板为 A1，张数取本案任务书。换项目时替换栋层编号、剖切线、目标房间和图幅要求。运行 `sheets` 后打开指定纸幅 SVG，以 100% 打印并校尺。返回的覆盖清单列出各层平面、实际命中对象、四向立面和展板数。各图另附磁盘回读摘要。
4. 用 `sync` 逐端生成同版成果。向设计者同时报告已确认范围、面积、待核项与各端磁盘回读结果。设计者移动入口或改用途时，先 release 受影响的锁、重新审阅并 adopt，再改对应图模输入。对照前后收据中的 `changed_zoning_objects`、`changed_mesh_parts` 与 `changed_files` 查找受影响成果。

```text
pr0m3n4de.exe zoning detail <项目目录> storeys.json --target check
pr0m3n4de.exe zoning detail <项目目录> storeys.json --target sheets
pr0m3n4de.exe zoning detail <项目目录> storeys.json --target sync
pr0m3n4de.exe zoning delivery <项目目录> storeys.json
```

`study` 供评图。可单独重试 `skp`、`blend`、`cad-exchange`、`tianzheng`、`gh-exchange` 或 `sheets`。SKP 和 BLEND 在保存后重开检查几何。DXF 和 GHPython 各有交换文件收据。原生天正要求见 [天正宿主回读](TIANZHENG-DETAIL.md)。`TIANZHENG_NATIVE_PENDING` 或 `GH_OPEN_SOLVE_PENDING` 均保留在整案交付判断中。任一端手工修改时，保留其文件并回报冲突。重试时已验证端沿用原有文件。

### 局部修改与回退

只修一个建筑核查组时，在输入中保留原 `review`、`option` 和 `buildings`，增加 `amends` 指向待修改版本的 `revision`，在 `architecture` 中提交完整的被修组。其余组从该版本继承并重新核查。涉及新的分区确认或楼层范围时，重新绑定范围并提供完整核查依据。

在当前分区确认范围内，先核对原版本的收据及路径，再记录设计者要求回退的原话。引擎会复验磁盘文件、切换逐端版本指针，保留两版图模和修改记录。重开项目运行 `zoning status` 与 `delivery` 查验选定版本；旧端缺失或版本不齐时继续列待核。

```text
pr0m3n4de.exe zoning rollback <项目目录> --revision <版本摘要> --by "<确认者>" --reply "<回退原话>"
```
