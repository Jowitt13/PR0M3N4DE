# PR0M3N4DE

[简体中文](README.md) | English

PR0M3N4DE supports early architectural design with site-fit checks, area reconciliation, and drawings derived from a shared spatial model. The **v1.0.2** Windows x64 distribution includes the compiled engine and the Agent Skill. It requires no separate Python installation or activation key. [Download v1.0.2](https://github.com/Jowitt13/PR0M3N4DE/releases/tag/v1.0.2)

## Install on Windows

Run in PowerShell.

```powershell
irm https://raw.githubusercontent.com/Jowitt13/PR0M3N4DE/main/install.ps1 | iex
```

The installer downloads the latest Win64 ZIP, checks its SHA-256, and runs `pr0m3n4de.exe --version` after installation.

To add the Skill through Skills CLI:

```sh
npx skills add Jowitt13/PR0M3N4DE
```

On first use, run `bin/bootstrap.ps1` from the installed Skill if `bin/pr0m3n4de.exe` is absent. [Skill instructions](skills/pr0m3n4de/SKILL.md)

## Try the sample project

Copy the files in `assets/minimal-project/` from the installed Skill into a working directory. From that directory, run the following using the default installation path.

```powershell
$exe = Join-Path $env:USERPROFILE '.agents/skills/pr0m3n4de/bin/pr0m3n4de.exe'
& $exe compile spatial_model.json --variant opt_B_sideyard --output out/mesh.json
& $exe audit spatial_model.json --variant opt_B_sideyard --delivery-gate
& $exe reconcile spatial_model.json --variant opt_B_sideyard
& $exe dxf spatial_model.json --variant opt_B_sideyard --unit mm --output out/plan.dxf
```

The same model can drive SVG drawings, DXF, native SketchUp and Blender exports, and A1/A0 boards. Native host integration and board rendering use the corresponding installed applications. [Command reference](skills/pr0m3n4de/SKILL.md)

PR0M3N4DE is licensed for architectural study, teaching, research, and design work. Its checks support concept design and early drafting. [Binary license](LICENSE-PROPRIETARY.txt)
