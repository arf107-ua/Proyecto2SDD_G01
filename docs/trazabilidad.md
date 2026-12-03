# Matriz de trazabilidad — regla legacy → requisito → prueba

Una fila por regla de `analysis/BookStore/BUSINESS_RULES.md` que pertenece a los módulos **Catálogo** y **Carrito**.

- **Requisito:** `NNN · FR-xxx` de la especificación que la recoge.
- **Prueba:** clase y método de la prueba automática que nombra la regla.
- **Estado:** Conservada · Cambio intencionado · Corregida · Descartada (justificar).

> Fase 1 (`v0-analisis`): columnas *Regla* y *Prioridad* rellenadas desde `BUSINESS_RULES.md`; el veredicto de la revisión humana de cada P0 está en `docs/memoria.md` → *Revisión de las reglas de negocio*. RULE-007 y RULE-014 son de Pedidos, pero se listan porque fijan la frontera del carrito.
>
> Se completa durante la fase 2 (Spec Kit). Las columnas *Regla*, *Prioridad* y la revisión humana de la fase 1 se rellenan a partir de `BUSINESS_RULES.md` y de la sección *Revisión de reglas* de `docs/memoria.md`.

## Catálogo

| Regla | Prioridad | Requisito | Prueba que la verifica | Estado |
|---|---|---|---|---|
| RULE-005 · Precio de venta = precio de lista menos un descuento porcentual | P0 | | |  |
| RULE-006 · Ahorro = precio de lista menos precio de venta | P1 | | |  |
| RULE-010 · Valorar un libro exige elegir una puntuación de 1 a 5 | P1 | | |  |
| RULE-008 · Contadores derivados del catálogo | P2 | | |  |
| RULE-017 · Estado de navegación de la portada: destacados o libros de una categoría | P2 | | |  |
| RULE-020 · Las categorías se muestran como lista plana; las relacionadas por CATEGORY_RELATED_CATEGORY | P2 | | |  |
| RULE-022 · Otros libros del autor excluyen el libro que se estaba viendo | P2 | | |  |
| RULE-023 · Los libros destacados son los marcados con HIGHLIGHTED | P2 | | |  |
| RULE-024 · Listados del catálogo ordenados por título y paginados | P2 | | |  |

## Carrito

| Regla | Prioridad | Requisito | Prueba que la verifica | Estado |
|---|---|---|---|---|
| RULE-001 · Importe de línea del carrito = cantidad × precio unitario | P0 | | |  |
| RULE-002 · Total del carrito = suma de los importes de línea | P0 | | |  |
| RULE-003 · Los botones + y − cambian la cantidad de una línea en una unidad | P0 | | |  |
| RULE-004 · El precio unitario de la línea se congela al añadir el libro al carrito | P0 | | |  |
| RULE-009 · La cantidad al añadir al carrito es obligatoria y entera, sin rango | P0 | | |  |
| RULE-011 · El carrito se crea en la primera adición de la sesión y se reutiliza después | P0 | | |  |
| RULE-012 · La línea se actualiza si la nueva cantidad existe y se borra si llega a cero | P0 | | |  |
| RULE-018 · El carrito vive solo lo que dura la sesión (H2 en memoria) | P0 | | | Cambio intencionado (previsto: carrito persistente) |
| RULE-007 · Importes del pedido recalculados con el precio vivo del libro | P1 | | | Frontera con Pedidos; el destino guarda precio histórico |
| RULE-013 · Cada adición crea una línea nueva; no se fusionan líneas del mismo libro | P1 | | |  |
| RULE-014 · Al confirmar el pedido se vacía el carrito de la sesión | P1 | | | Frontera con Pedidos |
| RULE-015 · La página del carrito alterna entre vista de carrito y vista de pedido | P1 | | |  |
| RULE-019 · Comprar y Comentar solo se ofrecen si UserCtxParam no es '0' | P1 | | |  |
| RULE-016 · Tras añadir al carrito se vuelve a la ficha del libro | P2 | | |  |
| RULE-021 · El enlace 'My Cart' solo se muestra si el carrito tiene líneas | P2 | | |  |
