# PR0M3N4DE 最小可运行项目 & 完整推敲走查示例

复制本目录到你的项目文件夹即可直接运行全套空间引擎、2D 图纸与 3D 导出，无需从零手搓 JSON。

## 0. 首次环境准备（仅需跑一次）

```bash
uv sync --project <skill-root>
```

## 1. 一次真实人机推敲走查（以“老师评图 → 两方案对比 → 人工拍板 → 改模型 → 交付复核”为例）

> **场景**：老师指出“想在老砖房前补大约 240㎡ 商业净面积，但不能压到地下蓄水池，也别堵死南街看老砖房的视线”。

### Step A — 先探空地，不靠模型盲猜坐标
```bash
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/spatial_compiler.py \
  pocket-scan spatial_model.json --variant base --footprint 14x12
```
脚本会直接列出场地空地清单，并显式标出：前场空地压覆 `UG-cistern`（禁载），东侧空地完全避开地下禁载区且放得下 `14×12m` 体块。

### Step B — 对两个候选方案跑审计、文本眼睛与双口径对账
```bash
# 方案 A（前场）：可出带红标的诊断对比图，但交付门禁 ready_for_delivery = false
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/spatial_audit.py \
  spatial_model.json --variant opt_A_forecourt

# 方案 B（东侧退让）：避开地下禁载区，ready_for_delivery = true
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/spatial_audit.py \
  spatial_model.json --variant opt_B_sideyard --delivery-gate

# 纯文本模型（如 DeepSeek）读取 ASCII 俯视 + 冲突放大窗 + 3D 实切剖面
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/spatial_telemetry.py \
  spatial_model.json --variant opt_B_sideyard

# 经验估算 vs 平面实排双口径面积对账
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/area_reconciler.py \
  spatial_model.json --variant opt_B_sideyard --format markdown
```

### Step C — 同图并置对比（让人类做取舍）
```bash
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/svg_studio.py \
  compare spatial_model.json --variants opt_A_forecourt,opt_B_sideyard --output out/compare_AB.svg
```

### Step D — 人类拍板选定方案 B 后，同源出图 & 原生 3D + 落盘回读
```bash
# 1) 编译唯一几何底座 canonical_mesh.json
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/spatial_compiler.py \
  compile spatial_model.json --variant opt_B_sideyard --output out/canonical_mesh.json

# 2) 出展板纯净版 SVG（无侧栏/无内部ID，自动生成 .pr0m3n4de.json 溯源伴随文件）
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/svg_studio.py \
  site-plan spatial_model.json --variant opt_B_sideyard --clean-board --output out/site-plan.svg
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/svg_studio.py \
  floor-plan spatial_model.json --variant opt_B_sideyard --building B-new-B --level F1 --clean-board --output out/floor-plan.svg
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/svg_studio.py \
  section spatial_model.json --variant opt_B_sideyard --cut SEC-1-1 --mesh out/canonical_mesh.json --clean-board --output out/section.svg

# 3) 原生 SketchUp (.skp) / Blender (.blend + Workbench PNG) / R2000 DXF
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/export_sketchup_capi.py \
  out/canonical_mesh.json --output out/demo_optB.skp
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/export_blender_headless.py \
  out/canonical_mesh.json --output out/demo_optB.blend --render-dir out/renders --width 2700 --height 1680
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/export_dxf.py \
  spatial_model.json --variant opt_B_sideyard --output out/demo_optB.dxf

# 4) 必须落盘回读验证（查坐标漂移、面积、场景相机、图层隐藏、打包贴图）
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/verify_3d_artifacts.py \
  verify out/canonical_mesh.json --skp out/demo_optB.skp --blend out/demo_optB.blend --render-dir out/renders
```

### Step E — 若在 SketchUp 中手工挪动了某栋建筑，写回单一真相源
```bash
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/verify_3d_artifacts.py \
  import-su-delta out/canonical_mesh.json --edited-skp out/demo_optB_edited.skp \
  --model spatial_model.json --output-model spatial_model_synced.json
```
- 整栋多边形或局部坐标系矩形平移，经重新编译验证后同步到新副本 `spatial_model_synced.json`（不覆盖原文件）；
- 轴网、锚点移动及非刚体编辑需要人工处理。回写器输出具体冲突部件，原成品可继续作为编辑依据。

### Step F — 打印最小项目的 A1 展板

先用洁净版对比图补足展板素材，再以 Chrome 验收并导出 300 dpi PNG 和单页 PDF。

~~~bash
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/svg_studio.py \
  compare spatial_model.json --variants opt_A_forecourt,opt_B_sideyard --clean-board --output out/compare.svg
uv run --project <skill-root> --frozen --no-sync python <skill-root>/scripts/board_studio.py \
  render board_spec.json --model spatial_model.json --dpi 300 --output-dir out/board
~~~

示例 spec 的哈希和 KPI 对应随附模型。修改模型后要重编译、重出图并更新 spec 的来源字段及 KPI。个人排版探索可以用 `--draft --no-chrome` 生成带草稿标记的 HTML。
