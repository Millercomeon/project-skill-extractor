# Project Skill Extractor

这是一个通用的「项目页面生成 Skill 提取器」。

用途：从已有前端项目源码、可选设计规范、可选页面说明中，分步骤提取一套可用于 AI 生成页面的生产级项目 Skill。

它本身不是某个业务项目的页面生成 Skill，而是一个“生成 Skill 的 Skill”。

## 包含内容

```text
project-skill-extractor/
├─ skill/
│  └─ SKILL.md
├─ install/
│  ├─ install.sh
│  ├─ AGENTS.md
│  └─ CLAUDE.md
└─ examples/
   └─ start-prompt.md
```

## 适配方式

### Claude Code

复制到：

```text
~/.claude/skills/project-skill-extractor/SKILL.md
```

### Codex / 支持 Agent Skills 的工具

复制到对应工具的 skills 目录；如果使用 Codex 的 AGENTS.md 工作流，也可以把 `install/AGENTS.md` 的内容合并到项目或全局 AGENTS.md。

### 通用 Agents

把 `skill/SKILL.md` 或 `install/AGENTS.md` 放进该 Agent 的系统指令 / 项目规则 / 工作流说明中。

## 推荐启动语

```text
请使用 project-skill-extractor，基于当前项目源码，按步骤提取项目页面生成 Skill。每一步都需要等我确认后再继续。
```
