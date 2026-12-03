# Memoria — Proyecto2SDD_G01 · Modernización de BookStore

## Portada

| | |
|---|---|
| **Grupo** | G01 |
| **Integrantes** | Adrián Requena Fernández (`arf107-ua`) · Ilyas Chourafi (`ilyaschourafi`) |
| **Módulos** | Catálogo (obligatorio) · Carrito (segundo módulo) |
| **Fecha** | _pendiente_ |

## Repositorio

- URL: https://github.com/arf107-ua/Proyecto2SDD_G01
- Etiquetas principales: `v0-analisis` (fin de la fase 1) · _por especificación: `NNN-clarify`, `NNN-impl`_

## Introducción

_Objetivo, alcance y justificación del segundo módulo (ver resumen en `docs/agrupamiento.md`)._

## Análisis del legacy

Artefactos de la fase 1 en `analysis/BookStore/`. Se generaron con el plugin oficial `code-modernization` (assess → map → extract-rules, una ejecución cada uno). Las citas `fichero:línea` son relativas a `legacy/BookStore/`.

### Síntesis de ASSESSMENT.md

- **Qué es.** BookStore es una aplicación generada con WebRatio 7.2.18 sobre Struts 1.3.10 y Hibernate 3.5.6, desplegada en Tomcat 8.5 con JDK 8.
  - Tamaño: ≈38,3 KLOC propias, de las que la mayoría son modelo y vistas generadas (60 JSP / 17.208 líneas, 553 descriptores `WEB-INF/descr` / 14.224 líneas). Solo hay 24 clases Java, 4 SQL y 8 scripts Groovy.
  - No tiene fichero de construcción ni pruebas automáticas.
- **Persistencia en dos bases.**
  - Derby `db5` guarda el catálogo, los usuarios y los pedidos.
  - H2 en memoria `session_vdb` guarda el carrito.
  - Los importes (precio, ahorro, totales) no se guardan: se calculan en **vistas SQL** con columnas `double`.
- **Dominios frente a la arquitectura destino.** El assess identificó 8 dominios:

  | Dominio legacy | Módulo destino |
  |---|---|
  | D1 navegación | Catálogo |
  | D2 carrito | Carrito |
  | D3 pedidos e informe PDF | Pedidos + Informes |
  | D4 valoraciones, comentarios y reseñas: la lectura | Catálogo (ficha) |
  | D4 valoraciones, comentarios y reseñas: el mantenimiento | Administración |
  | D5 identidad | Identidad |
  | D6/D7 administración de libros y categorías | Administración |
  | D8 plataforma | Transversal |

  El único dominio que se reparte es D4. El «informe del carrito» (`Cart.jasper`) es en realidad el recibo del pedido.
- **Patrón recomendado: Rebuild.** Coincide con la decisión del enunciado de reconstruir sobre la pila fijada:
  - Java 25 LTS, Spring Boot 4, Next.js + TypeScript + Tailwind y PostgreSQL 18 con Flyway (versiones exactas del enunciado).
  - El plugin propone `reimagine` para ejecutarlo; nosotros usamos Spec Kit, como pide la práctica.
- **Deuda que toca a nuestros módulos** (del top 10):
  1. Dinero en `double` sin redondeo (`structure.sql:218,224`; `session_vdb.prepare.sql:13`).
  2. `ORDER_ITEM` sin precio histórico.
  3. Carrito en H2 volátil.
  4. Pila fuera de soporte.
- **Seguridad que toca a nuestros módulos:**
  - SEC-004 y SEC-008: operaciones sin autorización en el servidor.
  - SEC-011: el logout no invalida la sesión.
  - SEC-012: solo HTTP.
  - SEC-001/SEC-002: contraseñas en claro, que afectan al carrito de usuario.
  - Las credenciales están inventariadas, enmascaradas, en `SECRETS.local.md`, que no se versiona.
- **Limitaciones.** No hay telemetría, así que no hay p50/p99. La escala relativa (≈162) es un índice de tamaño, no un plazo.

### Mapa del sistema y piezas legacy de cada módulo

`extract_topology.py` (re-ejecutable) genera `topology.json`:
- 149 hojas: 34 pantallas, 85 módulos, 2 tareas y 28 almacenes.
- 390 aristas.
- 4 flujos guiados.

Se visualiza en `TOPOLOGY.html`. Los diagramas `call-graph.mmd`, `data-lineage.mmd` y `critical-path.mmd` resumen respectivamente las llamadas entre dominios, quién lee o escribe cada tabla, y el camino portada → ficha → carrito → pedido. Los nombres de las hojas llevan la etiqueta de dominio (`Catalogo/…`, `Carrito/…`). Así, el patrón `Ca[rt]*` de extract-rules selecciona exactamente nuestros dos módulos.

| | Catálogo | Carrito |
|---|---|---|
| **JSP** | `page14.jsp` (portada: categorías, destacados, libros de la categoría), `page16.jsp` (categorías relacionadas), `page21.jsp` (ficha del libro), `page66_miu8.jsp` (autor), más sus gemelos `_ajax` | `page4.jsp` (añadir: cantidad), `page2_miu13.jsp` (carrito: líneas, detalles, información del pedido) |
| **Páginas y unidades** (`WEB-INF/descr`) | `page14`, `page16`, `page21`; `hinu1`, `hinu3`, `pwu5`, `pwu6`, `pwu7`, `pwu8`, `pwu11`, `pwu14`, `dau2`, `dau3`, `enu12`, `seu13`, `seu15`, `gctu2`, `gctu7` | `page4`, `page2`; `enu2`, `pwu10`, `dau5`, `dau6`, `mssu4` |
| **Operaciones** | — (solo lectura) | `miu17`/`opm14` (Save Cart: `icu68`, `seu19`, `inn11`, `tmu4`, `cru6`, `seu20`, `cru7`); `miu12`/`opm13` (+/−: `icu66`, `scu6` → `groovy/addORremovefromcart.groovy`, `inn7`, `mfu6`, `dlu3`) |
| **Enlaces clave** | `ln58`, `ln66`, `ln12`, `ln15` | `ln15`, `ln51`, `oln29`, `oln103`, `ln27`, `ln120`, `ln44`, `ln47`, `ln18`, `ln20`, `oln75`, `kln9`, `ln17` (→ Pedidos) |
| **Entidades** (`WEB-INF/classes/com/webratio/webapp`) | `Book`, `Category`, `Author`, `EditorialReview`, `Comment` y los *beans* derivados `Book_PriceBean`, `Book_SavingBean`, `Book_CommentsBean`, `Book_RewiewsBean`, `Category_BooksBean`, `Category_HasParentBean` | `cart/Cart`, `cart/CartItem`, `cart/CartItem_PartialAmountBean`, `cart/Cart_TotalAmountBean` (`*.hbm.xml`) |
| **Tablas y vistas** | Tablas `BOOK`, `CATEGORY`, `AUTHOR`, `BOOK_AUTHOR`, `CATEGORY_RELATED_CATEGORY`, `EDITORIAL_REVIEW`, `COMMENT` (y `BOOK_RELATED_BOOK`, sin uso en la UI). Vistas `BOOK_PRICE_VIEW`, `BOOK_SAVING_VIEW`, `BOOK_COMMENTS_VIEW`, `BOOK_REWIEWS_VIEW`, `CATEGORY_BOOKS_VIEW`, `CATEGORY_HAS_PARENT_VIEW` (`WEB-INF/descr/sql/structure.sql`) | Tablas `CART`, `CART_ITEM`. Vistas `CART_ITEM_PARTIAL_AMOUNT_VIEW`, `CART_TOTAL_AMOUNT_VIEW` (`WEB-INF/classes/session_vdb.prepare.sql`) |

**Piezas mínimas de otros módulos** que tocan nuestra frontera (no se modernizan como módulo propio):
- La identificación del usuario: `UserCtxParam`, que fija el login en `gtu1`.
- La confirmación del pedido: `ln17` → `miu20`/`hym55`, que crea el pedido y vacía el carrito con `dlu4`/`dlu5`.

**Patrón usado en extract-rules:** `Ca[rt]*`.
- `make_shards.py` solo encontró 1 fragmento: las 11 operaciones del carrito. El catálogo es de solo lectura y no tiene unidades de operación.
- Por eso se completó `extract-rules.modules.json` a mano con la lógica que no son módulos: descriptores de página y de contenido, JSP, vistas SQL, `datamodel.xml`, `*.hbm.xml` y *beans*.
- Resultado: 2 fragmentos, 49 ficheros y ≈4.650 líneas.

### Revisión de las reglas de negocio

**Cómo se ejecutó extract-rules:**
- Sin la herramienta Workflow en este entorno, se usó el **método B** del plugin: tres agentes extractores con las lentes cálculos, validaciones y ciclo de vida, a profundidad *Standard* y limitados al subconjunto Catálogo + Carrito.
- Las tres lentes dieron 13 + 15 + 12 candidatas. Se fusionaron las duplicadas (13 fusiones, listadas en `BUSINESS_RULES.md`) y quedaron **24 reglas: 9 P0, 6 P1 y 9 P2**. 6 necesitan confirmación de un experto.
- **No se encontró texto con forma de instrucción** en el código analizado (`injectionFlags` vacío). En el assess solo aparecieron falsos positivos en los datos de reseñas de `data.sql` y en `RTXConfig.properties:79`.

**Revisión humana.** Se abrió cada cita en `legacy/BookStore` y se siguieron los enlaces (`oln`/`kln`/`ln`) que la regla da por supuestos.

| Regla | P0 | Veredicto | Justificación (cita comprobada) |
|---|---|---|---|
| RULE-001 Importe de línea = cantidad × precio unitario | Carrito | **Confirmada** | `session_vdb.prepare.sql:29-31`: `QUANTITY * UNITARY_AMOUNT` en `CART_ITEM_PARTIAL_AMOUNT_VIEW`, sin redondeo. |
| RULE-002 Total del carrito = suma de líneas | Carrito | **Confirmada** | `session_vdb.prepare.sql:35-40`: `sum(...)` con *left join*. Un carrito vacío da `NULL`, no 0.00 (comportamiento que el destino corrige). |
| RULE-003 Botones +/− cambian la cantidad en 1 | Carrito | **Confirmada** | `addORremovefromcart.groovy:9-22`: `"add"` suma 1 y cualquier otro valor resta. Si el resultado es ≤ 0 devuelve `null`. |
| RULE-004 Precio unitario congelado al añadir | Carrito | **Corregida (cita)** | `seu20.descr:5-13` solo **lee** `Book.price`. La copia está en `oln103.descr:16-19` (att26 → `cru7.att32` unitaryAmount, título, miniatura, producto), que escribe `cru7.descr:9-13`. La regla es correcta. Se añade que el pedido no usa este precio congelado (`structure.sql:236-240`). |
| RULE-005 Precio = lista − lista × descuento / 100 | Catálogo | **Confirmada** | `structure.sql:218`. `data.sql:129` (descuento 56.5) da 63.075, lo que confirma que `DISCOUNT` es un porcentaje y que no se redondea. Quedan para el experto el descuento `NULL`, el rango 0–100 y el redondeo. |
| RULE-009 Cantidad obligatoria y entera, sin rango | Carrito | **Corregida (prioridad)** | `enu2.descr:12,19`: campo `integer` con regla `mnd12` y sin mín./máx. Dos lentes la daban como P1; se sube a **P0** porque una cantidad 0 o negativa produce importes 0 o negativos (mueve dinero). |
| RULE-011 Carrito creado en la primera adición y reutilizado | Carrito | **Corregida (mecanismo)** | `inn11.descr:19-24`: éxito → `ln27` (reutiliza el oid); error → `kln17` → `tmu4` → `cru6` → `ln120`. Las lentes decían que `seu19` («select a_cart.oid from Cart», sin WHERE) era correcto «porque la base es por sesión». No es así: hay **una sola H2 compartida** (`session_vdb.hibernate.cfg.xml:11`, `jdbc:h2:mem:session_vdb`), y el aislamiento lo da el filtro `ownerFilter` sobre `WROWNERID` (`Cart.hbm.xml:23`), que activa el runtime (`com.webratio.rtx.hibernate.HibernateSessionFactoryProxyFactory`, en `WEB-INF/lib/com.webratio.rtx.jar`). |
| RULE-012 La línea se actualiza o se borra al llegar a 0 | Carrito | **Confirmada** | `inn7.descr:19-23`: éxito → `oln75`, que pasa `inputValue` a `mfu6.att56` (solo cambia la cantidad); error → `kln9` → `dlu3`. Al borrar la última línea, el `Cart` queda vacío. |
| RULE-018 Carrito de sesión volátil | Carrito | **Corregida** | `datamodel.xml:82,96`: `duration="volatileSession"`, `database="session_vdb"`. Se descarta la afirmación de una lente de que «el carrito se pierde al cerrar sesión»: el logout no invalida la sesión (SEC-011, `lou2.descr:5`). En la fase 2 es **cambio intencionado**: carrito persistente en PostgreSQL. |

**Afirmaciones descartadas** (alucinadas o sin respaldo en el código):
- «`WROWNERID` no lo rellenan los flujos del carrito» (lente de ciclo de vida). Se descarta: lo gestionan el runtime y su filtro de propietario, como se ve arriba.
- «El carrito se descarta al cerrar sesión» (lente de validaciones). Se descarta por SEC-011.
- «Un `UserCtxParam` nulo muestra Comprar a los anónimos» (lente de validaciones). No se puede verificar en el código: queda como pregunta al experto en RULE-019, no como regla.

**Ninguna regla P0 se descarta entera.** Ninguna se apoya solo en un comentario.

**Reglas no P0 que conviene vigilar en la fase 2:**
- RULE-007: los importes del pedido se recalculan con el precio vivo. Es un defecto, y el destino guarda el precio histórico.
- RULE-013: no se fusionan las líneas del mismo libro.
- RULE-015: se puede confirmar un carrito vacío.
- RULE-019: Comprar y Comentar solo se ocultan en la interfaz; el servidor no lo comprueba.
- RULE-020: la jerarquía de categorías existe en el modelo, pero la interfaz no la usa.

**Comprobación en la aplicación en ejecución** (3/12/2026; `cd legacy/BookStore && docker compose up -d --build` → http://localhost:8088; cuenta semilla `user`, una sesión anónima aparte con `curl`):

| # | Qué se comprobó | Resultado | Reglas |
|---|---|---|---|
| 1 | Ficha del libro 2: lista € 145.00, descuento 56.5 | Precio **€ 63.08**. El valor exacto 63.075 solo se redondea al mostrarlo; el total de 2 unidades sale € 126.15 (2 × 63.075). La ficha **no muestra el ahorro**, y el descuento se formatea como moneda («€ 56.50») aunque es un porcentaje. | RULE-005 confirmada; RULE-006 (el ahorro no se ve) |
| 2 | Visitante anónimo frente a `user` en la ficha | El anónimo no ve Buy ni Comment; `user` sí los ve. | RULE-019 confirmada (en la interfaz) |
| 3 | Añadir con cantidad **0** | Se acepta: aparece una línea de € 0.00 y el enlace «My Cart». | RULE-009 confirmada (sin rango) |
| 4 | Añadir otra vez el mismo libro con cantidad 2 | **Dos líneas** del mismo libro (0 y 2); total € 126.15. | RULE-013, RULE-001, RULE-002 confirmadas |
| 5 | (−) sobre la línea de 2 | Pasa a 1 y el total a € 63.08. | RULE-003, RULE-012 confirmadas |
| 6 | (−) sobre la línea de 0 y después sobre la de 1 | Ambas se **borran** (−1 y 0 dan `null`). El carrito queda vacío: el total sale **en blanco** y sigue el botón Confirm. | RULE-003, RULE-012, RULE-002 (total NULL), RULE-015 confirmadas |
| 7 | Con una línea en el carrito de `user`, abrir una sesión anónima nueva | La sesión nueva no ve «My Cart» (0 líneas), aunque `seu13`/`seu19` no tienen WHERE. | RULE-011 / RULE-018 confirmadas con la corrección (aislamiento por `ownerFilter`) |

Otras observaciones:
- El carrito es una ventana emergente (`miu13`). Si se abre como página suelta (`miu13.do`), los botones +/− fallan con `ajaxRequest is not defined`. Es un detalle de la interfaz legacy, no una regla.
- Los formularios llevan `CSRFToken` oculto.
- Enviar el formulario de alta desde una sesión anónima con `curl` no dejó ninguna línea en el carrito. El resultado **no es concluyente**: no se puede afirmar ni negar que el servidor bloquee a los anónimos. RULE-019 queda como «solo interfaz», con la pregunta al experto.

## Diseño

_pendiente_

## Implementación

_pendiente_

## Pruebas

_pendiente_

## Despliegue

_pendiente_

## Planificación

_pendiente_

## Conclusiones

_pendiente_

## Anexos

### Prompts más relevantes

_pendiente_

### Incidencias y resolución

_pendiente_
