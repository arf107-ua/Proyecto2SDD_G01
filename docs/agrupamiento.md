# Agrupamiento — Grupo G01

**Práctica:** SDD · Parte II · Modernización de BookStore
**Repositorio:** https://github.com/arf107-ua/Proyecto2SDD_G01

## Integrantes

| Integrante | Usuario de GitHub | Módulo responsable |
|---|---|---|
| Adrián Requena Fernández | [`arf107-ua`](https://github.com/arf107-ua) | Catálogo |
| Ilyas Chourafi | [`ilyaschourafi`](https://github.com/ilyaschourafi) | Carrito |

## Módulos elegidos

1. **Catálogo** (obligatorio).
2. **Carrito** (segundo módulo). Justificación resumida (ampliada en `docs/memoria.md`):
   - Es el módulo **recomendado** como segundo y es el siguiente paso natural del recorrido del cliente (ver libro → añadir al carrito).
   - Depende directamente del Catálogo (libros y precios), así que comparte modelo de datos y reglas de precio con el primer módulo, lo que reduce la superficie de piezas «mínimas imprescindibles» de otros módulos.
   - Introduce el **cambio de comportamiento intencionado** más claro del enunciado (carrito de sesión en H2 → carrito persistente en PostgreSQL para usuarios y visitantes) y concentra los cálculos monetarios (`BigDecimal`), que son reglas P0 verificables.
   - Dependencia con Identidad: el carrito de usuario necesita saber quién ha iniciado sesión. Se resolverá con la **pieza mínima imprescindible** (identificación del usuario autenticado), documentada como tal; no cuenta como tercer módulo.

## Reparto de especificaciones

| Especificación | Módulo | Responsable | Revisor del PR |
|---|---|---|---|
| `001-catalogo-navegacion` — inicio, listado, búsqueda y categorías (jerarquía padre/hija) | Catálogo | Adrián Requena | Ilyas Chourafi |
| `002-catalogo-ficha-libro` — ficha con autores, precio, ahorro, reseñas editoriales y comentarios | Catálogo | Adrián Requena | Ilyas Chourafi |
| `003-carrito-articulos` — añadir, modificar y quitar artículos; importes parciales y total en servidor | Carrito | Ilyas Chourafi | Adrián Requena |
| `004-carrito-persistente` — carrito en PostgreSQL para usuarios y visitantes, expiración y combinación | Carrito | Ilyas Chourafi | Adrián Requena |

> El reparto definitivo de especificaciones puede ajustarse tras `/speckit.specify`; cualquier cambio se refleja aquí.

## Tareas comunes

| Tarea | Responsable | Revisor |
|---|---|---|
| Entorno y preparación del repositorio (estructura, Spec Kit, plugin, CI) | Adrián Requena | Ilyas Chourafi |
| Fase 1 — `assess` y `map` de todo BookStore | Adrián Requena | Ilyas Chourafi |
| Fase 1 — `extract-rules` (Catálogo + Carrito) | Adrián Requena | Ilyas Chourafi |
| Revisión humana de reglas P0 de Catálogo | Adrián Requena | Ilyas Chourafi |
| Revisión humana de reglas P0 de Carrito | Ilyas Chourafi | Adrián Requena |
| Constitución (`/speckit.constitution`) | Ambos | — |
| Docker Compose, proxy inverso y despliegue | Ambos | — |
| Memoria, trazabilidad y demo | Ambos | — |

## Organización en GitHub

- **Una issue por especificación** y **una rama por especificación** (`001-catalogo-navegacion`, …), integradas mediante **pull request**.
- Ramas de soporte: `chore/entorno-preparacion` (entorno) y `fase1/descubrimiento` (análisis del legacy).
- Cada PR la **revisa y aprueba el otro integrante**, con comentarios por escrito.
- **Etiquetas de hitos:** `v0-analisis` (fin de fase 1); por especificación `NNN-clarify` (tras `/speckit.clarify`) y `NNN-impl` (al terminar la implementación).
- Commits pequeños que citan la especificación y la tarea, p. ej. `feat(001): T012 listado paginado de libros`.
