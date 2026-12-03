---
name: pr0m3n4de
description: PR0M3N4DE architectural co-design studio and native deterministic production engine. Clarifies spatial taste, translates tutor/client critiques into walkthroughs and drawing updates, explores and compares variants side-by-side via a compiled native spatial engine (pr0m3n4de.exe), reconciles estimate vs layout-measured areas, exports same-source 2D SVG/DXF and native SketchUp (.skp) / Blender (.blend + Workbench PNG) / Grasshopper scripts with disk read-back and manual SU edit sync, and builds print-ready A1/A0 student exhibition boards.
---

# PR0M3N4DE (v1.1.0) — 人机共生建筑设计工作室

> **人握紧感知、直觉与建筑学价值判断；AI 驱动原生确定性空间引擎 `bin/pr0m3n4de.exe` 承担空地探测、坐标编译、面积对账、多端出图建模与落盘核验。免配置 Python / `uv` 环境，免激活码，开箱即用。**

## 1. 首次自动就绪检查

本 Skill 的计算与建模核心已编译为原生可执行程序 `<skill-root>/bin/pr0m3n4de.exe`。
- 如果 `<skill-root>/bin/pr0m3n4de.exe` **不存在**（例如通过 `npx skills add` 仅拉取了薄壳清单），先运行一次内置引导脚本自动从官方 GitHub Release 下载并校验 SHA-256：
  ```powershell
  powershell -ExecutionPolicy Bypass -File "<skill-root>/bin/bootstrap.ps1"
  ```
- 验证就绪：
  ```powershell
  & "<skill-root>/bin/pr0m3n4de.exe" --version
  ```

## 工作台随行协议

首次建筑方案交流时，先执行 `pr0m3n4de.exe studio ensure --project "<项目目录>" --open`，将 JSON 的 `url` 作为可点击的本地地址交给设计者。目录尚未建立时用 `pr0m3n4de.exe studio ensure --demo --open`；目录建立后立即切换到该项目。无头环境用 `--no-open` 或设置 `PR0M3N4DE_STUDIO_NO_OPEN=1`。启动失败时报告引擎返回的原因。

后续**每一轮交流**先对当前项目执行同一条 `ensure --open`，再执行 `pr0m3n4de.exe studio read-draft --project "<项目目录>"`。页面仍连接时复用已有标签；关页后下一轮重新打开。需要主动再打开时使用 `--focus`。读取 `control.requested`，遇到 `pause` 就保留现场、回读标注并等待设计者；`control` 为空表示当前无法取得控制态，先恢复连接。草稿意见随项目保留，正式采纳仍由设计者明确确认。

| 命令或字段 | 如何使用 |
| --- | --- |
| `pr0m3n4de.exe studio ensure` | `--project <目录>` 或 `--demo`；`--open` 打开本机 URL，可用 `--host <宿主名>` 回执当前控制状态。 |
| `pr0m3n4de.exe studio read-draft` | 用 `--project <目录>` 读取 `.pr0m3n4de-studio-draft.json` 及控制态。`draft_present` 表示是否已有保存文件。 |
| `draft.annotations` | `keep.points` 描绘保留区；`entry.points` 和 `angle` 表示入口位置与方向；`route.points`、`smooth` 表示流线及平滑显示。XY 为向东、向北的米制坐标，角度从正东逆时针计算。 |
| `draft.pins`、`draft.revision` | 按场地问题编号读取答复，用草稿修订号识别新保存的标注。 |
| `pr0m3n4de.exe studio status`、`pr0m3n4de.exe studio stop` | 用 `--project <目录>` 查询或关闭该项目的服务。演示服务用 `--demo`。前台调试用 `pr0m3n4de.exe studio serve`。 |

## 收到项目资料或重开项目

新委托先运行 `pr0m3n4de.exe zoning start <项目目录>` 建立出图停点。重开用 `zoning status <项目目录>` 回读确认范围。完成资料澄清后按安装内 `assets/templates/SITE-ZONING.md` 核对底图、试排与逐栋粗面积，再把带编号的审阅页交给设计者。部分采纳只锁选中对象。状态达到 ZONING_CONFIRMED 后，从同一项目运行 `zoning detail`，按确认栋号与逐层轮廓校验、导出并回读。用 `zoning delivery` 核对同版建筑证据和各端落盘状态。用 `zoning rollback` 按设计者决定恢复已验证版本。把返回的待核项保留到下一轮。宿主无法调用 EXE 时将阻断原因交给设计者。

先读取项目目录已有的 `DESIGN-MEMORY.md`，再按 安装目录中 `assets/templates/DESIGN-MEMORY.template.md` 的「资料接手与恢复」一节 逐件核读任务书、底图、模型及补充材料。首轮反馈须引用可定位的内容，说明影响设计的矛盾或未知。将待答问题保存后交给设计者，本轮到此结束。重开时从该记录恢复。

## 2. 协作原则

1. **轻量讨论**：完成每轮工作台连接与草稿回读后，直觉、风格与概念讨论可以直接用自然语言提问和对比。
2. **绝不拍脑袋算坐标或面积**：进入落位、尺寸修改或指标核对时，一律调用 `bin/pr0m3n4de.exe` 计算，再把得失交由人类裁定。
3. **单一空间真相源**：项目活记忆（`DESIGN-MEMORY.md` / `CRITIQUE-LOG.md` / `ITERATION-LOG.md`，模板见 `assets/templates/`）与 `spatial_model.json`（起步示例见 `assets/minimal-project/`）均存放在**用户的项目目录**，严禁写入 Skill 安装目录。
4. **诊断放行，终期交付严控**：允许把地下禁载或人车冲突带红标画在对比图上供人讨论；正式交付与终期展板必须通过 `--delivery-gate` 与落盘回读验证。

## 3. 核心命令速查（统一入口 `bin/pr0m3n4de.exe`）

| 阶段 | 命令 |
| --- | --- |
| **探测可用空地** | `pr0m3n4de.exe pocket-scan spatial_model.json --variant base --footprint 14x12` |
| **编译唯一三维底座** | `pr0m3n4de.exe compile spatial_model.json --variant <var> --output out/canonical_mesh.json` |
| **空间审计（含交付门禁）** | `pr0m3n4de.exe audit spatial_model.json --variant <var> [--delivery-gate]` |
| **双口径面积对账** | `pr0m3n4de.exe reconcile spatial_model.json --variant <var> --format markdown` |
| **ASCII 文本眼睛（弱模型看图）** | `pr0m3n4de.exe telemetry spatial_model.json --variant <var>` |
| **2D 同源 SVG（上展板加 `--clean-board`）** | `pr0m3n4de.exe svg {site-plan\|compare\|floor-plan\|section} spatial_model.json ... --output out.svg` |
| **R2000 中文 DXF 导出 / 导入** | `pr0m3n4de.exe dxf spatial_model.json --output out.dxf` / `pr0m3n4de.exe import-dxf in.dxf` |
| **原生 SketchUp / Blender / GH** | `pr0m3n4de.exe skp out/canonical_mesh.json --output out.skp` · `pr0m3n4de.exe blend out/canonical_mesh.json --output out.blend --render-dir out/renders` · `pr0m3n4de.exe gh out/canonical_mesh.json --output out_gh.py` |
| **落盘回读与 SU 手改同步** | `pr0m3n4de.exe verify out/canonical_mesh.json --skp out.skp --blend out.blend --render-dir out/renders` · `pr0m3n4de.exe import-su-delta out/canonical_mesh.json --edited-skp edited.skp --model spatial_model.json --output-model synced.json` |
| **版本对比 / 锁检 / 快照回滚** | `pr0m3n4de.exe diff prev.json next.json` · `pr0m3n4de.exe snapshot ...` · `pr0m3n4de.exe restore ...` |
| **学生 A1/A0 展板（线框→导出+DOM质检）** | `pr0m3n4de.exe board wireframe spec.json --output wf.svg` · `pr0m3n4de.exe board render spec.json --model spatial_model.json --dpi 150 --output-dir out_board/` |
| **SVG 字体转曲** | `pr0m3n4de.exe text-to-path in.svg --output out_paths.svg` |

## 4. 版权与使用边界

本软件包为免费使用的闭源专有软件（详见 `LICENSE-PROPRIETARY.txt`）。未经书面授权禁止反编译、逆向工程、移除版权声明或二次打包分发；本工具仅用于建筑概念与方案推敲，不替代注册建筑师/结构师的施工图与官方审批。
