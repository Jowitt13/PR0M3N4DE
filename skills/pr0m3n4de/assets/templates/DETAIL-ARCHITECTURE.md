# 把本轮建筑核查落到逐层几何

在已确认的项目中先用 `zoning detail <项目目录> storeys.json --target check` 取得本轮 `scope_sha256`。将这个值与能定位到本次图号、版本、条款或设计者答复的依据填入 `storeys.json` 的 `architecture` 对象，再运行相同命令。变更审阅版本、所选方案或逐层体量后，先核对坐标、标高和据以取值的图纸，再使用新摘要。每个坐标使用底图坐标系，长度和标高单位为米，面积单位为平方米。楼层体量编号使用 `栋号:层号`，例如 `P:F1`。

以下合成片段演示只提交房间核查，项目须替换摘要、核心边界、房间与实际楼层。其他核查在回执中保持待核。

```json
{
  "scope_sha256": "<本轮摘要>",
  "room_boundaries": {
    "source": "合成平面 S1 及设计者确认的核心边界",
    "policy": "core_and_periphery",
    "core_polygon": [[1,1],[30,1],[30,39],[1,39]],
    "boundary_tolerance_m": 0.02,
    "rooms": [
      {"id":"P-Hall","volume":"P:F1","account":"core","use":"门厅","polygon":[[12,9],[24,9],[24,17],[12,17]]}
    ]
  }
}
```

## 房间、统计边界与面积

- `room_boundaries.rooms` 逐房填写稳定编号、实际轮廓、楼层、统计栏 `account`，可附 `use` 记录当前功能。房间必须位于该层轮廓内。按本次统计的房间清单逐项核对遗漏，同层重叠面积会被标出。
- `core_and_periphery` 用 `core_polygon` 作核心分母，核心房间记 `core`，外围房间另列 `peripheral`。在项目给出的 `boundary_tolerance_m` 之外跨界时，回执保留逐房间交叠面积与位置，待设计者重新确认统计边界或拆分房间。完全在核心以外的房间不能通过边缘容差计入核心。
- 设计者明确选定全域口径时，填 `whole_site_union`，各房间写 `whole_site`。可省略核心多边形。分母取本轮场地红线面积，分子按每层房间并集累加。尚有整栋或楼层缺图时，不给出已完成的全域总数。
- 如任务书有这项净面积最低目标，提供 `target_m2`，核对同口径差额 `delta_from_target_m2`。面积归属未定时，暂列各栏面积并保留待定项。

## 到达、墙与洞口

`arrival_routes` 记录 `source`、项目通行净宽 `min_clear_width_m`、净高 `min_headroom_m`、`walls`、`doors` 和 `routes`，可附 `windows`。项目阈值均须有来源。沿路线逐段核对下列几何。

| 对象 | 输入 |
| --- | --- |
| 墙 | `{id,volume,line,base_m,top_m}`。直墙轴线 `line` 为两个二维端点，可附实际 `thickness_m`。模型中的完整楼层外边界自动参与碰撞。 |
| 门 | `{id,volume,wall,line,base_m,top_m,open}`。两端点在对应墙轴线上，以其间实际距离为洞宽，底标高及顶标高为绝对值。填写明确墙号，或用 `shell` 引用该层外轮廓。关闭门填 `open:false`。 |
| 窗 | 同门洞几何，省略 `open`。用于制图与宿主核对，窗洞不能作为到达通口。 |
| 到达线 | `{id,entrance,room,points}`。入口为本轮确认的入口编号，终点落在目标房间内部及该层楼面。`points` 是沿全程依次排列的三维坐标，台地、转折、桥面及竖向变化处应有控制点。 |

回执列出实经洞口、路线长度和冲突对象。楼层外墙与缺少开口的房间边界阻断通行。坡段、水平段和竖向段均按给定净高逐段扫掠，只在进入某层轮廓内部的部分核对该层楼面和顶板。沿外边界行走仍需核对墙体与门洞。冲突见每条路线的 `slab_conflicts`，其中 `segment` 从 1 起计，`plane_m` 是板面标高，`z_min_m` 与 `z_max_m` 是该段在本层轮廓内的行走面标高范围。此项检验输入的三维通行几何；坡度、踏步、侧向下车空间、完整疏散策略等需依据本轮任务书另行核实。

## 连廊与实排座席

- `bridge_ends` 提供 `source`、允许的落点平面偏差 `max_landing_gap_m`、廊端对楼面的允许高差 `max_end_step_m` 和两端高差上限 `max_end_difference_m`。`bridges` 的每项为 `{id,ends:[{volume,point},{volume,point}]}`，`point` 含 XYZ。回执逐端回报到真实楼层边界的距离、楼面标高和实际高差。
- `seating_aisles` 提供 `source` 和 `layouts`。每个房间一项，填 `id`、`room`、`required_count`、单座最小占地 `min_seat_area_m2`、最小通道净宽 `min_aisle_width_m`、座位至通道可达距离上限 `max_seat_to_aisle_m`。每个实排座椅为 `seats:[{id,polygon}]`；每条通道为 `aisles:[{id,door,line}]`，中心线自真实出口洞口沿室内通道向内描绘。检验按实际座椅占地、通道宽度和出口开口计算，座位数量直接读取实排几何。
- 对照 `checks` 中的 `status`、`diagnostics` 与 `measurements` 反馈设计者。只有实际提供且通过几何校验的项目显示 `pass`。缺项显示 `pending`，冲突显示 `fail`。无此项目的具体原因、取舍或适用范围交由设计者另行记录。
