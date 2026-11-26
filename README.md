# Proyecto2SDD_G01 — Modernización de BookStore

Modernización del sistema legacy **BookStore** (WebRatio / Struts 1) hacia una arquitectura modular basada en **Spring Boot 4 (Java 25)**, **Next.js (TypeScript)** y **PostgreSQL 18**, aplicando ingeniería inversa con `code-modernization` e ingeniería directa con **GitHub Spec Kit**.

## Equipo y módulos seleccionados
- **Grupo:** G01
- **Integrantes:** Adrián Requena Fernández (`@arf107-ua`) y `<Nombre Compañero>` (`@<usuario-github>`)
- **Módulos modernizados:**
  1. **Catálogo** (obligatorio)
  2. **Carrito** (segundo módulo elegido)

## Estructura del repositorio
```text
Proyecto2SDD_G01/
├── legacy/BookStore/      # Código fuente original (solo lectura)
├── analysis/BookStore/    # Artefactos de descubrimiento (assess, map, extract-rules)
├── .specify/              # Constitución y configuración de GitHub Spec Kit
├── specs/                 # Especificaciones, planes, tareas y análisis por módulo
├── backend/               # API REST en Spring Boot 4 + migraciones Flyway
├── frontend/              # Aplicación web en Next.js + TypeScript
├── docs/                  # memoria.md, agrupamiento.md y trazabilidad.md
├── compose.yaml           # Orquestación de contenedores (proxy, frontend, backend, db)
└── .env.example           # Plantilla de variables de entorno