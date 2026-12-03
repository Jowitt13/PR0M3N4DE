# PR0M3N4DE — 人机共生建筑设计工作室（AI Agent Skill）

[English](README.en.md) | 简体中文

[下载 v1.1.0 Win64](https://github.com/Jowitt13/PR0M3N4DE/releases/tag/v1.1.0)

> **把建筑师与学生从繁琐制图里解放出来，让人类握紧空间感知与设计判断，让 AI 承担空地探测、坐标编译、面积对账、2D/3D/CAD 同源落地与学生展板制作。**

---

## 一键安装（免配 Python / 免激活码 / 开箱即用）

### 方式 1：直接让你的 AI Agent 一键安装（推荐，支持 Antigravity / Claude Code / Codex / Cursor）
直接把下面这句话复制发给你的 AI 助手：

> 帮我安装 PR0M3N4DE Skill：运行 `irm https://raw.githubusercontent.com/Jowitt13/PR0M3N4DE/main/install.ps1 | iex`

或直接在 Windows PowerShell 运行同一行命令。安装器会自动：
1. 从 GitHub Releases 下载最新原生编译包 `pr0m3n4de-win64-*.zip`；
2. 校验 `.sha256` 完整性；
3. 自动安装到你本机已启用的 Agent Skill 目录（`~/.agents/skills/pr0m3n4de`、`~/.gemini/config/skills/pr0m3n4de`、`~/.claude/skills/pr0m3n4de`、`~/.codex/skills/pr0m3n4de`）；
4. 自动执行 `pr0m3n4de.exe --version` 验活。

### 方式 2：通过 Skills CLI 安装
```bash
npx skills add Jowitt13/PR0M3N4DE
```
首次使用时，如果引擎尚未安装，运行 `bin/bootstrap.ps1` 自动拉取对应版本的原生 `pr0m3n4de.exe` 并校验 SHA-256，之后全程本地离线运行。

---

## 首次委托

> 我的项目在［项目目录］。请先打开 PR0M3N4DE Studio 并给我本机链接。每轮先连接工作台、读取最新手绘和暂停状态。先读任务书和图模，记录影响方案的问题并等我答复。在底图上试排后，只锁我明确采纳的范围。

## 核心能力
- **外置空间大脑（强/弱模型通吃）**：纯文本模型（如 DeepSeek）也能通过 `pocket-scan` 探测空地、ASCII 文本眼睛查冲突，彻底消灭拍脑袋算坐标。
- **四源双口径面积对账**：严格区分经验估算与平面实排扣减（楼梯、核心筒、墙体），图形与填报自相矛盾直接拦截。
- **同源 2D / 3D / CAD 联动与落盘回读**：同一份 `spatial_model.json` 生成纯净版 SVG、R2000 中文 DXF、原生 SketchUp `.skp`（支持手改位移反向同步 `import-su-delta`）、Blender `.blend` + Workbench 渲染图与 Grasshopper 脚本。
- **学生 A1/A0 展板引擎**：线框定主角 → 自动折算真实纸面比例尺 → 校验溯源哈希、KPI、实效 PPI 与 Chrome 真实 DOM 零裁切 → 导出印刷级 PDF / 高清 PNG。

---

## 运行最小项目

将安装目录的 assets/minimal-project/ 中的文件复制到项目目录，在该目录运行下列命令。示例使用默认安装路径。

~~~powershell
$exe = Join-Path $env:USERPROFILE '.agents/skills/pr0m3n4de/bin/pr0m3n4de.exe'
& $exe compile spatial_model.json --variant opt_B_sideyard --output out/mesh.json
& $exe audit spatial_model.json --variant opt_B_sideyard --delivery-gate
& $exe reconcile spatial_model.json --variant opt_B_sideyard
& $exe dxf spatial_model.json --variant opt_B_sideyard --unit mm --output out/plan.dxf
~~~

[EXE 命令速查](skills/pr0m3n4de/SKILL.md)

---

## 版权与分发说明
- 本仓库为 **PR0M3N4DE v1.0+ 闭源原生二进制分发与展示仓库**（不含源代码）。
- 可免费下载安装并用于个人建筑学习、教学研究或方案推敲；未经书面授权禁止反编译、逆向工程或二次打包分发，详见随仓附带的 `LICENSE-PROPRIETARY.txt`。
