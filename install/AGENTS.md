# Agent Instruction: Project Skill Extractor

When the user asks to extract a project skill, derive a production-ready page generation skill from the current repository.

Follow the workflow in `project-skill-extractor/SKILL.md` if available. If it is not available, apply these rules:

1. Do not generate the final skill immediately.
2. First scan the repository structure.
3. Ask the user to confirm before each next phase.
4. Select representative pages from source code.
5. Analyze pages, related components, and styles.
6. If design specs exist, align source findings with design specs.
7. Extract reusable page generation rules.
8. Generate the final skill files:
   - SKILL.md
   - page-patterns.md
   - component-rules.md
   - visual-rules.md
   - code-rules.md
   - examples.md
   - anti-patterns.md
   - final-skill-check.md
9. Generate test pages from the skill.
10. Self-check generated pages against the skill.
11. Feed test problems back into the skill files.
12. Do not treat historical source code as a standard.
13. Do not put real API paths, permission logic, temporary business logic, or customer-specific logic into the skill.

Use confirmation after every phase.
