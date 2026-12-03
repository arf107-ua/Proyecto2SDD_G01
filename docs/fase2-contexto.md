# Contexto compartido para la fase 2 (Spec Kit) — Grupo G01

Punto de partida común para Adrián (Catálogo) e Ilyas (Carrito) tras la fase 1 (`v0-analisis`).
Leedlo entero antes de lanzar `/speckit.constitution`.

## 1. Fuentes de verdad

A partir de `v0-analisis`, estos ficheros mandan sobre lo que recordemos «de memoria»:

| Fichero | Para qué se usa en la fase 2 |
|---|---|
| `analysis/BookStore/ASSESSMENT.md` | Deuda y hallazgos de seguridad (SEC-xxx) → principios de la constitución |
| `analysis/BookStore/BUSINESS_RULES.md` | Reglas RULE-001…024 de Catálogo y Carrito → cada FR cita su regla |
| `analysis/BookStore/DATA_OBJECTS.md` | Campos de Book, Category, Cart, CartItem → `data-model.md` y Flyway |
| `analysis/BookStore/topology.json` / `TOPOLOGY.html` | Flujos «navegar el catálogo» y «llenar el carrito» → escenarios de aceptación |
| `analysis/BookStore/data-lineage.mmd`, `critical-path.mmd` | Quién lee y escribe cada tabla; camino portada → ficha → carrito → pedido |
| `legacy/BookStore/docs/arquitectura-destino.md` | Pila, módulos y **apartado 13 (decisiones pendientes)** → plan y clarify |
| `legacy/BookStore/WEB-INF/descr/sql/structure.sql`, `data.sql` | Esquema y datos que Flyway debe migrar |
| `docs/memoria.md` → *Análisis del legacy* | Revisión humana de las reglas P0 (qué se confirmó, qué se corrigió) |
| `docs/trazabilidad.md` | Matriz regla → FR → prueba → estado (completar en cada spec) |

> `legacy/` es **solo lectura** (regla deny en `.claude/settings.json`). `SECRETS.local.md` **nunca** se versiona.

## 2. Qué alimenta cada comando (enunciado, apartado 6)

| Comando | Entradas | Resultado |
|---|---|---|
| `/speckit.constitution` | ASSESSMENT.md (deuda, seguridad) · arquitectura-destino.md | `.specify/memory/constitution.md` |
| `/speckit.specify` | BUSINESS_RULES.md (reglas del módulo) · flujos de topology.json | `specs/NNN-…/spec.md` |
| `/speckit.clarify` | Reglas pendientes de confirmar (sección SME de BUSINESS_RULES) · apartado 13 de la arquitectura destino | Sección *Clarifications* de spec.md → etiqueta `NNN-clarify` |
| `/speckit.plan` | arquitectura-destino.md · DATA_OBJECTS.md · data-lineage.mmd | plan, research, data-model, contracts (OpenAPI), quickstart |
| `/speckit.tasks` | plan y spec | tasks.md (las pruebas de las P0 van **antes** de la implementación) |
| `/speckit.analyze` | spec, plan, tasks, constitución | Informe en `specs/NNN-…/analysis/` (resolver los críticos) |
| `/speckit.implement` | tasks.md | `backend/`, `frontend/` → etiqueta `NNN-impl` |

## 3. Principios que la constitución debe recoger (enunciado, apartado 6.1)

1. **Pila fijada.** Java 25 LTS, Spring Boot 4, Next.js + TypeScript + Tailwind, REST/OpenAPI, Spring Data JPA, PostgreSQL 18 + Flyway, Spring Security, JUnit + Testcontainers + Playwright, Docker Compose + proxy inverso. Es un monolito modular con límites explícitos entre módulos. Solo se fija la versión que da el enunciado; las demás se fijan al implementar.
2. **Conservación del comportamiento.** Cada regla P0 de nuestros módulos (RULE-001, 002, 003, 004, 005, 009, 011, 012, 018) tiene al menos una prueba automática que la nombra.
3. **Importes.** Se usa `BigDecimal`/`numeric`, el cálculo y la validación se hacen en el servidor, y las líneas de pedido guardan el precio histórico (corrige RULE-007).
4. **Seguridad.**
   - Autorización en el backend; corrige RULE-019, que hoy solo oculta botones.
   - Contraseñas con hash adaptativo; CSRF y cookies seguras.
   - Respuesta a SEC-001, 002, 004, 008, 011 y 012.
5. **Calidad.** JUnit, Testcontainers con PostgreSQL y un recorrido Playwright por módulo; Flyway versionado; accesibilidad y diseño adaptable.

## 4. Reglas por especificación (propuesta)

| Spec | Responsable | Reglas que debe citar |
|---|---|---|
| `001-catalogo-navegacion` | Adrián | RULE-017, 020, 023, 024, 008 (nº de libros por categoría). La búsqueda y la jerarquía padre/hija **no existen en la UI legacy**: son requisitos nuevos del enunciado y se marcan como tales. |
| `002-catalogo-ficha-libro` | Adrián | **RULE-005 (P0)**, RULE-006, 008, 010 (solo mostrar la valoración), 022 |
| `003-carrito-articulos` | Ilyas | **RULE-001, 002, 003, 004, 009, 011, 012 (P0)**, RULE-013, 015, 016, 019, 021 |
| `004-carrito-persistente` | Ilyas | **RULE-018 (P0, cambio intencionado)**, RULE-011 (mecanismo nuevo), 014 (frontera con Pedidos) |

## 5. Preguntas abiertas para `/speckit.clarify`

Vienen de las reglas Medium/Low, de los defectos sospechosos y del apartado 13. Propuesta inicial entre corchetes, para discutirla.

**Catálogo**
- RULE-005: ¿descuento `NULL` = 0? ¿Rango 0–100? ¿Redondeo? [`NULL` → 0; validar 0 ≤ d ≤ 100; `HALF_UP` a 2 decimales al calcular el precio]
- RULE-006: ¿se muestra el ahorro? Hoy no se ve en la ficha, pero el enunciado lo exige. [sí, importe y porcentaje]
- RULE-020: ¿cómo se navega la jerarquía padre/hija? [árbol en la portada; al elegir una categoría padre, se incluyen o no los libros de las hijas → decidir]
- Búsqueda: ¿por qué campos? [título, autor, ISBN]
- RULE-010: la valoración pertenece a Valoraciones; ¿la ficha solo muestra la media? [sí: solo lectura]
- Moneda: [EUR, escala 2]

**Carrito**
- RULE-009: rango de cantidad. [1..99; 400 si está fuera de rango]
- RULE-013: ¿añadir un libro que ya está suma la cantidad? [sí, una línea por libro]
- RULE-004 frente a RULE-007: ¿qué precio vale si el catálogo cambia con el libro en el carrito? [la línea guarda el precio al añadir y se recalcula/avisa al confirmar → decidir]
- RULE-002: carrito vacío. [total 0.00]
- RULE-015: ¿se impide confirmar un carrito vacío? [sí; Pedidos es frontera]
- RULE-019: ¿pueden comprar los anónimos? El enunciado dice que hay carrito para visitantes → [sí añaden; para confirmar hay que identificarse]
- Visitantes (apartado 13): ¿identificador temporal en cookie? ¿Cuánto dura? ¿Qué pasa al iniciar sesión? [cookie `HttpOnly`/`Secure`; expiración 30 días; al iniciar sesión se suman las líneas al carrito del usuario]

## 6. Organización (docs/agrupamiento.md, apartado 7)

- Una issue y una rama por spec (`001-catalogo-navegacion`…); PR revisado y aprobado **por el otro** con comentarios escritos.
- Etiquetas: `NNN-clarify` tras clarify; `NNN-impl` al terminar.
- Commits pequeños que citen spec y tarea: `feat(003): T012 total del carrito con BigDecimal`.
- La constitución es común: hacedla juntos en una rama propia antes de las specs.
- CI (`.github/workflows/ci.yml`) compila y prueba backend y frontend: añadid las pruebas al mismo tiempo que el código.

## 7. Estado de la fase 1 y siguientes pasos

- [x] Comprobación en ejecución de las P0 (memoria → *Análisis del legacy*): 7 pruebas, todas coherentes con las reglas revisadas.
- [ ] Ilyas revisa el PR #2 (le corresponden las P0 de Carrito según `agrupamiento.md`) y lo aprueba con comentarios por escrito.
- [ ] Fusionar el PR #1 (`chore/entorno-preparacion`) y después el PR #2 (`fase1/descubrimiento`) en `main`.
- [ ] Etiqueta `v0-analisis` sobre `main` (`git checkout main; git pull; git tag v0-analisis; git push origin v0-analisis`).

**Fase 2, en este orden:**

1. **Constitución, entre los dos**, en una rama `chore/constitucion`: `/speckit.constitution` con `ASSESSMENT.md` y `legacy/BookStore/docs/arquitectura-destino.md`, recogiendo los principios del apartado 3. PR revisado por el otro.
2. **Una issue por spec** (001–004) y una rama por spec, creada desde `main` ya con la constitución.
3. Por cada spec: `/speckit.specify` → `/speckit.clarify` (etiqueta `NNN-clarify`) → `/speckit.plan` → `/speckit.tasks` → `/speckit.analyze` (informe en `specs/NNN-…/analysis/`) → `/speckit.implement` (etiqueta `NNN-impl`). Se puede trabajar en paralelo: Adrián en 001/002 e Ilyas en 003/004.
4. **Antes de clarify**, cerrad entre los dos las decisiones transversales del apartado 5, que afectan a las dos specs: moneda y redondeo, carrito de visitantes y Next.js frente a Vite. Así las respuestas de clarify serán coherentes en las cuatro specs.
5. **Pieza común temprana:** la estructura `backend/` + `frontend/` + `compose.yaml` (proxy, frontend, backend, PostgreSQL 18) y la migración Flyway del catálogo (`BOOK`, `CATEGORY`, `AUTHOR`…, desde `structure.sql`/`data.sql`). La necesitan las cuatro specs; conviene hacerla en la primera spec que llegue a `implement` (001) y que el otro la revise.

**Hechos comprobados en el legacy** que deben guiar los escenarios de aceptación:
- Precio del libro 2 = 63.075, mostrado 63.08.
- El ahorro no aparece en la ficha.
- Se admite cantidad 0.
- Añadir el mismo libro dos veces crea dos líneas.
- Con − se borra la línea al llegar a 0.
- Un carrito vacío muestra el total en blanco y deja confirmar.
- Las sesiones están aisladas.
