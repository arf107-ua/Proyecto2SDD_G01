# Proyecto2SDD_G01 — Modernización de BookStore

Modernización del sistema legacy **BookStore** (WebRatio / Struts 1 / JSP / Hibernate sobre Derby y H2) hacia un **monolito modular Spring Boot 4 (Java 25)** con interfaz **Next.js + TypeScript** y **PostgreSQL 18**, aplicando:

- **Ingeniería inversa** con el plugin `code-modernization` (`assess`, `map`, `extract-rules`) → `analysis/BookStore/`.
- **Ingeniería directa** con **GitHub Spec Kit** (constitución, especificaciones, plan, tareas, implementación) → `.specify/`, `specs/`, `backend/`, `frontend/`.

## Equipo y módulos

| Integrante | GitHub | Módulo |
|---|---|---|
| Adrián Requena Fernández | `arf107-ua` | Catálogo |
| Ilyas Chourafi | `<usuario-github-ilyas>` | Carrito |

Módulos modernizados: **Catálogo** (obligatorio) y **Carrito** (segundo módulo). Reparto completo en [`docs/agrupamiento.md`](docs/agrupamiento.md).

## Estructura del repositorio

```text
Proyecto2SDD_G01/
├── legacy/BookStore/          # Copia del legacy (SOLO LECTURA; no va en el zip)
├── analysis/BookStore/        # Salida del plugin code-modernization (fase 1)
├── .specify/memory/constitution.md
├── specs/                     # Una carpeta por especificación (001-…, 002-…)
├── backend/                   # Spring Boot 4 (Java 25) + Flyway
├── frontend/                  # Next.js + TypeScript + Tailwind
├── docker/                    # compose.yaml y .env.example
├── docs/                      # memoria.md, agrupamiento.md, trazabilidad.md
├── .opencode/ + opencode.json # Plugin code-modernization (versión Opencode del curso)
├── .claude/                   # Permisos del proyecto y skills de Spec Kit
└── .github/workflows/ci.yml   # Integración continua
```

**Regla de oro:** `legacy/BookStore` no se modifica nunca. `.claude/settings.json` deniega su edición y `opencode.json` hace lo mismo para Opencode.

## Puesta en marcha del entorno

Requisitos: Git, Docker + Docker Compose, Python ≥ 3.8 (`python3`), Node.js, `uv` y la CLI de Spec Kit (`specify`), y Claude Code u Opencode.

```sh
git clone https://github.com/arf107-ua/Proyecto2SDD_G01.git
cd Proyecto2SDD_G01

# Spec Kit (ya inicializado en el repo con: specify init --here --integration claude --script py)
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
```

**Claude Code:** al abrir el proyecto, `.claude/settings.json` propone el marketplace `claude-plugins-official` y habilita `code-modernization`. Si no aparece:

```text
/plugin marketplace add anthropics/claude-plugins-official
/plugin install code-modernization@claude-plugins-official
```

**Opencode:** el plugin del curso está en `.opencode/`. Instalar dependencias y arrancar desde la raíz:

```sh
npm install --prefix .opencode
opencode
```

> En Windows, ejecutad los scripts del plugin con `PYTHONUTF8=1` para que lean los ficheros en UTF-8.

### Ejecutar el legacy (referencia de comportamiento)

```sh
cd legacy/BookStore
docker compose up -d --build     # http://localhost:8088
# Usuarios: user/user (cliente) y admin/admin (administrador)
```

## Fase 1 — Descubrimiento

```text
/code-modernization:modernize-assess BookStore
/code-modernization:modernize-map BookStore
/code-modernization:modernize-extract-rules BookStore "<patrón Catálogo + Carrito>"
```

Resultados en `analysis/BookStore/` (abrid `REPORT.html` y `TOPOLOGY.html` en el navegador). Fin de fase: etiqueta `v0-analisis`.

## Fase 2 — Reconstrucción con Spec Kit

`/speckit-constitution` → `/speckit-specify` → `/speckit-clarify` → `/speckit-plan` → `/speckit-tasks` → `/speckit-analyze` → `/speckit-implement`, una rama y una issue por especificación.

## Aplicación modernizada

_Se completará en la fase 2_: `cp .env.example .env && docker compose up -d --build`, usuarios de prueba y cómo ejecutar las pruebas.

## Organización del trabajo en GitHub

Una issue y una rama por especificación, integradas por pull request revisada y aprobada por el otro integrante; etiquetas `v0-analisis`, `NNN-clarify` y `NNN-impl`; CI con GitHub Actions. Detalle en [`docs/agrupamiento.md`](docs/agrupamiento.md).
