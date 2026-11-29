# SortingDSL

Proyecto académico para diseñar e implementar incrementalmente un lenguaje de dominio específico de clasificación logística y un razonador en JetBrains MPS. La especificación funcional, formal y técnica está en [SortingDSL.md](SortingDSL.md).

## Estado

Este repositorio está en preparación de Sprint 0. El proyecto MPS está en `SortingDSL/`. En la inspección inicial del 28 de noviembre de 2026, JetBrains MPS reconoció el proyecto abierto, pero su estructura no contenía módulos. La implementación del lenguaje aún no ha comenzado.

## Requisitos del entorno

- Ubuntu 24.04 LTS.
- JetBrains MPS 2026.2, build `262.11879.701` (verificado en el IDE conectado).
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
└── SortingDSL/           # Proyecto MPS
    └── .mps/             # Estado de workspace local ignorado por Git
```

Los modelos fuente, descriptores de módulos y configuración compartida de MPS deben mantenerse bajo control de versiones cuando se creen. Los directorios generados, cachés, clases compiladas, logs y estado personal del IDE están excluidos por `.gitignore`.

## Trabajo con MPS

Lee `AGENTS.md` y la skill `.agents/skills/mps-mcp-workflow/SKILL.md` antes de modificar artefactos MPS. Usa las herramientas MCP estructurales y valida los cambios mediante diagnósticos y compilación de MPS. El alcance se desarrolla por sprints; no avances al Sprint 1 sin autorización explícita.
