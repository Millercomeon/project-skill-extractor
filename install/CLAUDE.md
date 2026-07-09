# Claude Code Usage

Use the `project-skill-extractor` skill when the task is to extract a reusable project page-generation skill from an existing repository.

Start with:

```text
请使用 project-skill-extractor，基于当前项目源码，按步骤提取项目页面生成 Skill。每一步都需要等我确认后再继续。
```

Expected behavior:

1. Confirm available materials.
2. Scan repository structure.
3. Choose representative pages.
4. Analyze page patterns, components, styles, and code conventions.
5. Generate a production-ready skill package.
6. Validate the skill by generating test pages.
7. Revise the skill from test feedback.
