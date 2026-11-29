# SortingDSL

Proyecto académico para diseñar e implementar incrementalmente un lenguaje de dominio específico de clasificación logística y un razonador en JetBrains MPS. La especificación funcional, formal y técnica está en [SortingDSL.md](SortingDSL.md).

## Estado

Sprint 0 (preparación) está completado y su configuración está bajo control de versiones. Sprint 1 (diseño formal e investigación de viabilidad) está en cierre. MPS 2026.2, build `262.11879.701`, reconoce el proyecto abierto; la inspección MCP confirmó que todavía no hay módulos ni dependencias del proyecto. La implementación del lenguaje aún no ha comenzado y el Sprint 2 no ha iniciado.

## Requisitos del entorno

- Ubuntu 24.04 LTS.
- JetBrains MPS 2026.2, build `262.11879.701` (verificado mediante MCP).
- Codex CLI 0.172.0.
- Servidor MPS MCP y Projectional Agent Toolkit habilitados para operaciones estructurales de MPS.
- Git.

## Estructura del repositorio

```text
.
├── .agents/skills/       # Skills oficiales del Projectional Agent Toolkit
├── .claude/skills/       # Skills oficiales complementarias
├── AGENTS.md             # Instrucciones para agentes, incluidas reglas del proyecto
├── CLAUDE.md             # Guía oficial generada por el toolkit
├── README.md
├── SortingDSL.md         # Especificación principal
├── docs/hito1/           # Propuesta académica (LaTeX y PDF, máximo 4 páginas)
└── SortingDSL/           # Proyecto MPS
    └── .mps/             # Estado de workspace local ignorado por Git
```

Los modelos fuente, descriptores de módulos y configuración compartida de MPS deben mantenerse bajo control de versiones cuando se creen. Los directorios generados, cachés, clases compiladas, logs y estado personal del IDE están excluidos por `.gitignore`.

## Trabajo con MPS

Lee `AGENTS.md` y la skill `.agents/skills/mps-mcp-workflow/SKILL.md` antes de modificar artefactos MPS. Usa las herramientas MCP estructurales y valida los cambios mediante diagnósticos y compilación de MPS. El alcance se desarrolla por sprints; no avances a un sprint posterior sin autorización explícita. La investigación técnica y las decisiones aprobadas se consolidan en [SortingDSL.md](SortingDSL.md); siguen pendientes de prototipo la representación de tipos nominales, la edición tabular, la política de literales primitivos y la integración/concurrencia del razonador.
