---
name: pr0m3n4de
description: PR0M3N4DE architectural co-design studio and native deterministic production engine. Clarifies spatial taste, translates tutor/client critiques into walkthroughs and drawing updates, explores and compares variants side-by-side via a compiled native spatial engine (pr0m3n4de.exe), reconciles estimate vs layout-measured areas, exports same-source 2D SVG/DXF and native SketchUp (.skp) / Blender (.blend + Workbench PNG) / Grasshopper scripts with disk read-back and manual SU edit sync, and builds print-ready A1/A0 student exhibition boards.
---

# PR0M3N4DE (v1.0.2) — 人机共生建筑设计工作室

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

## 2. 协作原则

1. **轻量对话免工具**：仅讨论直觉、风格、概念方向时，先自然语言提问与对比，无需强行建档或调引擎。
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
