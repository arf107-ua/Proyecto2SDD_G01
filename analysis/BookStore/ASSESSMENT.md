# Evaluación de BookStore

> Generado con `/code-modernization:modernize-assess BookStore` el 2026-12-02 (grupo G01).
> Código analizado: `legacy/BookStore` (directorio real, no enlace simbólico). Solo lectura.
> Rutas relativas a `legacy/BookStore/` salvo que se indique otra cosa.

## Executive Summary

BookStore es una tienda de libros web **generada con WebRatio 7.2.18**: monolito Java 8 sobre Tomcat 8.5 con Struts 1.3.10, 60 JSP, **553 descriptores declarativos** (`WEB-INF/descr/*.descr`) que contienen casi toda la navegación y la lógica, Hibernate 3.5.6 sobre Derby (datos) y H2 en memoria (carrito de sesión). Son unas **38 KLOC propias** (sin librerías), de las que solo ~2,6 KLOC son Java: el comportamiento vive en descriptores XML, vistas SQL y 8 scripts Groovy, y no existe el modelo WebRatio original ni un fichero de construcción. El riesgo es **alto**: toda la pila está fuera de soporte, los importes se manejan como `double` y se calculan en vistas SQL, las líneas de pedido no guardan precio, las contraseñas están en claro y hay operaciones de administración sin control de permisos aparente. Recomendación: **Rebuild** — reconstruir sobre la arquitectura destino (Spring Boot + Next.js + PostgreSQL) a partir de las reglas extraídas, no traducir el código generado.

## System Inventory

Herramienta: **ni `scc` ni `cloc` están instalados**; se usó `find` + `wc -l` por extensión (líneas físicas, incluidas en blanco y comentarios) y, para complejidad, recuento de palabras clave de decisión (`if|for|while|case|catch|&&|\|\||c:if|c:when|c:forEach`).

| Tipo | Ficheros | Líneas | Comentario |
|---|---:|---:|---|
| JSP | 60 | 17 208 | 22 páginas + variantes `_ajax` + utilidades (`_debug.jsp`, login, error) |
| Descriptores WebRatio `.descr` | 553 | 14 224 | Páginas, unidades, operaciones, enlaces, validaciones, servicios |
| Java | 24 | 2 574 | 23 entidades/beans Hibernate generados + `docker/InitDatabase.java` |
| XML (web.xml, struts-config, *.hbm.xml, datamodel.xml, cfg) | 20 | 1 591 | 12 mapeos `.hbm.xml` |
| SQL | 4 | 882 | `structure.sql` (tablas + vistas de cálculo), `data.sql`, `*_vdb.prepare.sql` |
| JRXML (JasperReports) | 4 | 586 | Informe `Cart.jrxml` y subinformes |
| Properties | 6 | 330 | RTX, log4j, i18n, fckeditor |
| Groovy | 8 | 197 | Reglas de negocio (edad, valoración, carrito, autores) y carga SQL |
| JS / CSS propios (`wr-js`, `wr-css`) | — | 51 / 633 | |
| **Total propio** | | **≈ 38 300** | |
| De terceros (no cuenta) | 86 JAR, `WRResources/` (≈6 200 JS), `builtin/` (≈27 600 CSS 960 Grid), `wrdefault/` | | jQuery 1.12.4, jQuery UI 1.9.2, CKEditor 4.3 |

Ficheros más complejos (palabras clave de decisión): `page1_ajax.jsp` 242, `page1.jsp` 229 (gestión de libros, admin), `page21_ajax.jsp` 198 (ficha de libro), `page43_ajax.jsp` 194, `page14_ajax.jsp` 182 (inicio), `page5_ajax.jsp` 180, `page43.jsp` 169, `page5.jsp` 159, `page69_miu14.jsp` 153, `page42.jsp` 147, `page21.jsp` 139, `page14.jsp` 135. La complejidad está en las vistas generadas; las clases Java son POJOs.

### Huella tecnológica

| Aspecto | Evidencia |
|---|---|
| Lenguaje y runtime | Java 8 (`Dockerfile:1` `tomcat:8.5-jdk8-temurin`), Servlet 2.4 (`WEB-INF/web.xml:2`) |
| Frameworks | Struts 1.3.10 (manifest `struts-core.jar`), motor WebRatio RTX 7.2.18 (`_model.descr`, ~20 JAR `com.webratio.*` sin fuentes), Hibernate 3.5.6, JSTL, Groovy 1.5.6, JasperReports 4.0.1, Quartz 2.1.6, Lucene 2.3.2 |
| Construcción | **Ninguna**: no hay `pom.xml` ni `build.gradle`; 86 JAR sin versión en el nombre en `WEB-INF/lib`. El `Dockerfile` copia el árbol y compila solo `InitDatabase.java` |
| Almacenes de datos | Derby 10.5.3 `db5` (`WEB-INF/classes/db5.hibernate.cfg.xml`, DDL en `WEB-INF/descr/sql/structure.sql`); H2 1.3.174 en memoria `session_vdb` (Cart, CartItem; `session_vdb.prepare.sql`) y `application_vdb` (sin uso); modelo en `WEB-INF/classes/datamodel.xml` |
| Integración | Sin colas ni APIs externas. Endpoints `/wsdl`, `/wadl` declarados sin proveedor (`struts-config.xml:262-267`); servlet de informes `wr-report`; conector FCKeditor de ficheros (`web.xml:55-63`); trabajo Quartz "Init Database" |
| Pruebas | **Ninguna** prueba automatizada (solo páginas de prueba del conector CKEditor). Sin señal de cobertura |

## Architecture at a Glance

Ver `ARCHITECTURE.mmd`. Toda la navegación está en descriptores: Struts solo tiene acciones comodín (`struts-config.xml:254-259`); cada `pageN.descr` declara sus unidades y enlaces. Dos *siteviews*: **sv1 Public** (inicio `page14`) y **sv3 Administration** (`protected="true"`, inicio `page5`), más 12 módulos híbridos reutilizables (`pageX_miuN.jsp`).

| # | Dominio | Piezas principales | Responsabilidad | Módulo destino |
|---|---|---|---|---|
| D1 | Navegación del catálogo | `page14` (inicio), `page16` (categorías relacionadas), `page21` (ficha), `page66_miu8` (autor); BOOK, CATEGORY, AUTHOR, BOOK_AUTHOR, CATEGORY_RELATED_CATEGORY; vistas BOOK_PRICE/SAVING/REWIEWS/COMMENTS | Inicio, árbol de categorías, listados, ficha de libro y autor (solo lectura) | **Catálogo** |
| D2 | Carrito | `page4` (añadir), `page2_miu13` (diálogo carrito), módulos `miu17`, `miu12`, `addORremovefromcart.groovy`; Cart/CartItem en H2 | Añadir, cambiar cantidad, quitar, totales | **Carrito** |
| D3 | Pedido, gestión de pedidos e informe PDF | `miu20`/`hym55` "Save Order", `page72_miu11/miu6` (PDF Jasper), `page42`, `page65_miu7`; ORDER, ORDER_ITEM | Confirmar pedido, PDF, listado y cambio de estado (admin) | **Pedidos** + **Informes** |
| D4 | Valoraciones, comentarios y reseñas editoriales | `miu18` + `setratings.groovy`, `page74_miu10`, `page60/68/69_*`; COMMENT, EDITORIAL_REVIEW, BOOK.RATING | Votar, comentar; crear/editar/borrar reseñas | **Catálogo** (lectura pública) + **Administración** (mantenimiento) |
| D5 | Identidad y registro | `mpage3`, `mpage1`, `page70_miu9` + `Over18user.groovy`, `_auth.descr`, login JSP; USER, GROUP, MODULE | Login, logout, registro con control de edad, grupos → siteviews | **Identidad** |
| D6 | Admin: libros | `page1`, `page43`, `page3`/`page6` (autocompletar JSON), `miu19` + `manageauthors.groovy` | Alta/edición/baja de libros, autores, precio y ahorro | **Administración** |
| D7 | Admin: categorías | `page5`, `page9`, `page58_*`, `page59_miu1` | Árbol de categorías, re-parentar, borrado seguro moviendo libros | **Administración** |
| D8 | Plataforma y datos | `web.xml`, `struts-config.xml`, `RTXConfig.properties`, Quartz job2, `docker/`, Hibernate cfg | Despacho, esquema y carga inicial (dos vías), servlets | Transversal (Flyway, config Spring) |

Los ocho dominios encajan en los seis módulos de `docs/arquitectura-destino.md`: el único dominio que se reparte entre módulos es D4 (las reseñas y comentarios se muestran en Catálogo y se mantienen en Administración), y D3 aporta tanto Pedidos como Informes (el PDF "Cart" es en realidad un recibo de pedido).

## Production Runtime Profile

No hay telemetría disponible (ni APM ni registros de producción; `WEB-INF/log/*` solo contiene trazas de arranque). Sin perfil de ejecución.

## Technical Debt

Top 10 por valor de remediación (verificadas leyendo el código; valores de credenciales enmascarados).

| # | Deuda | Evidencia | Remediación |
|---|---|---|---|
| 1 | **Las líneas de pedido no guardan precio**; el total de pedidos antiguos se recalcula con el precio actual | `WEB-INF/descr/sql/structure.sql:72-76` (ORDER_ITEM solo OID y QUANTITY); `WEB-INF/classes/datamodel.xml:77` (`unitaryAmount` importado de `Book.price`); vistas `structure.sql:237-249`; `cru5.descr:7-16`. En cambio el carrito sí congela el precio (`cru7.descr:9`) | Precio histórico por línea y total almacenado |
| 2 | **Dinero como `double`; precio y ahorro en vistas SQL sin redondeo**; significado de `DISCOUNT` ambiguo | `structure.sql:39,43` (`LIST_PRICE double`, `DISCOUNT double`); `structure.sql:218` (precio = `LIST_PRICE - LIST_PRICE*DISCOUNT/100`), `:224` (ahorro); `session_vdb.prepare.sql:13,30,36`; 6 beans `java.lang.Double` (`Book_PriceBean.java:9`…). `data.sql:129` da 63,075 | `BigDecimal`/`numeric(12,2)` con redondeo explícito; regla en servicio de dominio probado; confirmar si DISCOUNT es % o importe |
| 3 | **Conector de ficheros FCKeditor abierto** | `WEB-INF/web.xml:55-63`; `WEB-INF/classes/fckeditor.properties:1`; `UserActionImpl` devuelve siempre `true` (bytecode) | Eliminar el mapeo |
| 4 | Contraseñas en claro, usuarios por defecto, credenciales de BD en código | `WEB-INF/descr/_auth.descr:5-6`; `data.sql:26-27`; `db5.hibernate.cfg.xml:10-12` (`man****`, Base64); `docker/InitDatabase.java:12`; ruta personal en `db5.hibernate.cfg.xml:33` | Hash adaptativo; secretos por entorno |
| 5 | Toda la pila fuera de soporte y sin manifiesto de construcción | Struts 1.3.10 (EOL 2013), log4j 1.2.16, Groovy 1.5.6, Hibernate 3.5.6, Tomcat 8.5 (`Dockerfile:1`), Java 8; ~20 JAR WebRatio sin fuentes | Sustituir, no parchear |
| 6 | Reglas de negocio en Groovy con errores aritméticos | `groovy/setratings.groovy:6-8` (`(rating+avgbefore)/2`: no es una media; truncado a `int`, sin bloqueo); `groovy/Over18user.groovy:22-24` (`days > 365*18`, ignora bisiestos; `ParseException` sin tratar) | Suma y número de votos; `Period.between` |
| 7 | Ficheros de depuración y de operación expuestos | `_debug.jsp:5,26,38` (protegido solo por cabecera, eco sin escapar); `Dockerfile:3` copia `docker/`, `README.md`, `docs/` al webroot; `RTXConfig.properties:56` `developmentMode` por defecto | Quitar de la imagen |
| 8 | **Carrito en H2 en memoria por sesión**; el pedido cruza dos BD sin transacción común | `datamodel.xml:7` (`jdbc:h2:mem:session_vdb`, `volatileSession`); `session_vdb.prepare.sql:14` (`PRODUCT varchar` sin FK); `cru3.descr:27`, `cru5.descr:26` (`StartsTransaction=false`) | Carrito en PostgreSQL con FK a libro; pedido en una transacción |
| 9 | Dos vías de inicialización de BD incoherentes; el esquema se crea al fallar una consulta | Quartz job2 `_job.scheduler.xml:8-31` → `seu3.descr:23` (enlace de error) → `kln2` → `launchSQL.groovy:12` (separa por `;` con regex); frente a `docker/InitDatabase.java:20-54` | Flyway como única vía |
| 10 | Código muerto y duplicado | Groovy sin referencias: `computeover18`, `concatenateauthors`, `generateauthors`; `println` en `manageauthors.groovy:21-23`; `application_vdb` sin entidades; 6 beans derivados idénticos; errata "Rewiews" (`structure.sql:209`); `null` como "no" en `addORremovefromcart.groovy:17-21` | Eliminar; booleanos explícitos |

## Security Findings

Inventario de credenciales en `SECRETS.local.md` (ignorado por git; no se comparte). Aquí solo aparecen ubicaciones y vistas previas enmascaradas.

| ID | CWE | Severidad | Ubicación | Hallazgo |
|---|---|---|---|---|
| SEC-001 | CWE-798 / CWE-1392 | Crítica | `WEB-INF/descr/sql/data.sql:26-27`; `README.md:16` | Cuentas semilla con contraseña = usuario, incluida la de administrador, publicadas en el README |
| SEC-002 | CWE-256 | Alta | `WEB-INF/descr/_auth.descr:5-6`; `structure.sql:22`; `cru9.descr:9` | Contraseñas almacenadas y comparadas en claro (`<CryptAlgorithm/>` vacío) |
| SEC-003 | CWE-798 / CWE-261 | Alta | `WEB-INF/classes/db5.hibernate.cfg.xml:10-12`; `docker/InitDatabase.java:12` | Credencial de BD en código; "crypted" es Base64 reversible (`bWF****`) |
| SEC-004 | CWE-862 | Alta (verificar en ejecución) | `dlu14.descr:15`, `dlu17.descr:15`, `dlu6.descr:14`, `cru13.descr:56`, `cru4.descr:36`, `mfu3.descr:22`, `mfu4.descr:22`, `mfu9.descr:16`… | Operaciones de administración con `CheckPermission=false` y sin `PermissionElement` |
| SEC-005 | CWE-538 | Alta | `Dockerfile:3`; `.dockerignore:1-5` | El webroot sirve `README.md`, `docker/InitDatabase.java`, `docs/` |
| SEC-006 | CWE-434 / CWE-862 | Alta | `WEB-INF/classes/fckeditor.properties:1`; `WEB-INF/web.xml:55-63` | Subida y exploración de ficheros sin autenticación |
| SEC-007 | CWE-434 | Alta | `WEB-INF/descr/enu3.descr:24-38`; `struts-config.xml:286` | Portada del libro sin control de tipo/tamaño, guardada bajo `upload/` servido por Tomcat (posible JSP → RCE) |
| SEC-008 | CWE-639 | Alta | `WEB-INF/descr/page65.descr:4-7`; `dau4.descr:5,12` | Detalle de pedido por OID sin comprobar propietario (IDOR) |
| SEC-009 | CWE-915 / CWE-269 | Alta (verificar) | `WEB-INF/descr/cru9.descr:16-23,41-42` | El registro acepta `groupOID` desde la petición → posible autoascenso a administrador |
| SEC-010 | CWE-1104 / CWE-1395 | Alta | `WEB-INF/lib/*.jar` | Struts 1.3.10 + commons-beanutils 1.8.3 (CVE-2014-0114), Groovy 1.5.6, jackson-databind 2.4.1, CKEditor 4.3, jQuery 1.12.4 |
| SEC-011 | CWE-613 | Media | `lou2.descr:5`, `lou4.descr:5` | El logout no invalida la sesión |
| SEC-012 | CWE-319 / CWE-614 | Media | `WEB-INF/web.xml`; `<Secure>false</Secure>` en todos los descriptores | Solo HTTP, cookies sin `Secure` |
| SEC-013 | CWE-489 / CWE-79 | Media | `_debug.jsp:5,23-38` | Página de depuración con "autenticación" por cabecera y eco sin escapar |
| SEC-014 | CWE-209 | Media | `WebRatio_Default.error.jsp:56-81`; `WEB-INF/administration/*.jsp` | Trazas completas mostradas al usuario |
| SEC-015 | CWE-798 / CWE-307 / CWE-352 | Media | `WEB-INF/descr/_model.descr:7`; `struts-config.xml:280-283` | Consola `/admin.do` con credencial fija (`7bd****`), sin CSRF ni bloqueo |
| SEC-016 | CWE-321 | Media (latente) | `WEB-INF/descr/_model.descr:53` | Clave de cifrado de cookie fija (`258****`) |
| SEC-017 | CWE-307 / CWE-521 / CWE-352 | Media | `WebRatio_Default.login.jsp:24-92`; `enu20.descr`; `structure.sql:21` | Login sin CSRF ni límite de intentos; sin política de contraseña; `USERNAME` sin `UNIQUE` |
| SEC-018 | CWE-668 | Media | `struts-config.xml:277` | `/luceneIndexer.do` sin protección |
| SEC-019 | CWE-400 / CWE-770 | Media | `struts-config.xml:286`; commons-fileupload 1.3.3 | Sin `maxFileSize` (CVE-2023-24998) |
| SEC-020 | CWE-22 / CWE-89 | Baja | `groovy/launchSQL.groovy:10-18` | Ruta de fichero SQL concatenada y ejecutada sin validar (hoy solo con constantes) |
| SEC-021 | CWE-532 | Baja | `WEB-INF/classes/com/webratio/webapp/User.java:150-151` | `toString()` incluye la contraseña |
| SEC-022 | CWE-79 | Baja | `_response_ajax.jsp:42,45` | CDATA sin escapar `]]>` |
| SEC-023 | CWE-306 / CWE-250 | Baja | `docker/start.sh:5`; `Dockerfile` | Derby sin autenticación; contenedor como root |
| SEC-024 | CWE-200 | Baja | `db5.hibernate.cfg.xml:33` | Ruta personal de un desarrollador |

Comprobado y **no vulnerable**: las consultas HQL/SQL de los descriptores usan parámetros enlazados y la ordenación usa lista blanca; las JSP escapan los datos con `<c:out>`; los formularios de página llevan `CSRFToken`; la creación de pedidos toma el usuario de la sesión (`ln112.descr:15`); commons-collections 3.2.2 está parcheado.

Afectan a los módulos del grupo: SEC-008 y SEC-004 (lectura/escritura sin autorización en servidor), SEC-002/SEC-001 (carrito de usuario), SEC-012 y la deuda 1, 2 y 8.

## Documentation Gaps

`docs/arquitectura.md` describe bien la pila y el despliegue, pero no explica:

1. **Cómo se calculan precio, ahorro y totales**: están en vistas SQL (`structure.sql:209-249`, `session_vdb.prepare.sql`) y el significado de `DISCOUNT` (porcentaje o importe) no está documentado en ningún sitio.
2. **El cableado página → unidad → enlace → operación** de los descriptores WebRatio (`miuN`, `hymN`, `opgN`, `lnN`/`olnN`/`klnN`): sin el modelo original, esta es la única forma de saber qué hace cada pantalla.
3. **El ciclo de vida del carrito**: creación perezosa en `miu17`, `WROWNERID`, borrado tras el pedido, y que el PDF "Cart" es un recibo del pedido.
4. **El modelo de permisos**: grupos → módulos (`GROUP_MODULE`), `CheckPermission`, condiciones de visibilidad en cliente (`cexpr21 UserCtxParam == '2'`, OID fijo del admin).
5. **Las dos vías de inicialización de la BD** (Quartz job2 frente a `docker/InitDatabase.java`) y cuál es la canónica.

## Relative Scale

| Medida | Valor |
|---|---|
| KLOC propias (líneas físicas, `find`+`wc -l`) | ≈ 38,3 |
| Índice de escala (`2,94 × KLOC^1,10`) | **≈ 162** |

El índice sirve **solo para comparar el tamaño relativo** con otros sistemas. **No es un plazo ni un coste**: supone la productividad de un equipo humano y no aplica a una modernización asistida por agentes. Por eso no se dan meses-persona, calendario, coste ni fechas.

## Recommended Modernization Pattern

**Rebuild** (reconstrucción sobre una arquitectura nueva) → comando del plugin: `/code-modernization:modernize-reimagine`.

El código es **generado** por una herramienta cuyo modelo fuente se ha perdido, y la lógica no está en Java sino repartida entre 553 descriptores XML, vistas SQL y scripts Groovy interpretados por un runtime propietario sin fuentes. No hay nada que "subir de versión" (Replatform/uplift exigiría mantener Struts 1 y WebRatio, ambos sin soporte), ni Java que refactorizar módulo a módulo (Refactor/transform traduciría descriptores generados en lugar de intención de negocio). Lo valioso son los datos, las reglas y los recorridos de usuario, así que lo correcto es extraer las reglas (`extract-rules`), fijarlas como especificaciones y reconstruir sobre la arquitectura destino ya decidida en `docs/arquitectura-destino.md`: monolito modular Java 25 LTS + Spring Boot 4, interfaz React/Next.js con TypeScript y Tailwind, API REST/JSON con OpenAPI, PostgreSQL 18 con Flyway, con los importes en `BigDecimal`, el carrito persistente y la autorización en el servidor. Esto **coincide con la decisión ya tomada** en la práctica; en lugar de `reimagine`, la planificación y la construcción se hacen con GitHub Spec Kit.

### Target versions

La pila destino la fija el enunciado de la práctica (apartado 2) y `docs/arquitectura-destino.md` (apartado 2): **no se sustituye**. Las versiones de parche concretas se fijan al iniciar la implementación, como indica `docs/arquitectura-destino.md` (apartados 1 y 13). Fechas de soporte consultadas en `https://endoflife.date/api/<producto>.json` el 2026-12-02.

| Componente | Versión (según el enunciado) | Fin de soporte | Comprobado | Estado |
|---|---|---|---|---|
| Java | **25 LTS** | 2030-09-30 | endoflife.date, 2026-12-02 | supported |
| Spring Boot | **4** | según la versión 4.x que se fije al implementar | endoflife.date, 2026-12-02 | supported (línea 4) |
| PostgreSQL | **18** | 2030-11-14 | endoflife.date, 2026-12-02 | supported |
| React + Next.js + TypeScript, Tailwind CSS | sin versión en el enunciado | — | — | se fija al implementar |
| Spring Data JPA / Hibernate, Flyway, Spring Security | gestionadas por Spring Boot 4 | — | — | se fija al implementar |
| JUnit, Testcontainers, Playwright | sin versión en el enunciado | — | — | se fija al implementar |
| Docker Compose + proxy inverso | sin versión en el enunciado | — | — | se fija al implementar |
