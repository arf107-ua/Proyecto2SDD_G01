# Business Rules — BookStore

At extraction: 24 confirmed rules (9 P0); later steps may add or correct rules below. Each citation was checked by a second agent that read the cited lines; 0 candidate rules were refuted and left out. Extraction depth: standard (método B, subconjunto Catálog…; 3 agents. Estimated before the run: make_shards: 1 fragmento del mapa (11 ficheros, 320 líneas) ampliado a mano a 2 fragmentos, 49 ficheros, ≈4.650 líneas; Standard 20 a 40 agentes con el método A; método B usa 3.

| ID | Name | Category | Priority | Source | Confidence |
|---|---|---|---|---|---|
| RULE-001 | Importe de línea del carrito = cantidad × precio unitario | Calculation | P0 | `WEB-INF/classes/session_vdb.prepare.sql:28-31` | High |
| RULE-002 | Total del carrito = suma de los importes de línea | Calculation | P0 | `WEB-INF/classes/session_vdb.prepare.sql:34-40` | High |
| RULE-003 | Los botones + y − cambian la cantidad de una línea en una unidad | Calculation | P0 | `WEB-INF/descr/groovy/addORremovefromcart.groovy:6-22` | High |
| RULE-004 | El precio unitario de la línea se congela al añadir el libro al carrito | Calculation | P0 | `WEB-INF/descr/seu20.descr:5-13` | High |
| RULE-005 | Precio de venta = precio de lista menos un descuento porcentual | Calculation | P0 | `WEB-INF/descr/sql/structure.sql:216-219` | High |
| RULE-006 | Ahorro = precio de lista menos precio de venta | Calculation | P1 | `WEB-INF/descr/sql/structure.sql:222-226` | Medium |
| RULE-007 | Importes del pedido recalculados con el precio vivo del libro | Calculation | P1 | `WEB-INF/descr/sql/structure.sql:236-249` | High |
| RULE-008 | Contadores derivados del catálogo | Calculation | P2 | `WEB-INF/descr/sql/structure.sql:200-264` | High |
| RULE-009 | La cantidad al añadir al carrito es obligatoria y entera, sin rango | Validation | P0 | `WEB-INF/descr/enu2.descr:11-25` | High |
| RULE-010 | Valorar un libro exige elegir una puntuación de 1 a 5 | Validation | P1 | `WEB-INF/descr/enu12.descr:11-25` | Medium |
| RULE-011 | El carrito se crea en la primera adición de la sesión y se reutiliza después | Lifecycle | P0 | `WEB-INF/descr/inn11.descr:3-24` | High |
| RULE-012 | La línea se actualiza si la nueva cantidad existe y se borra si llega a cero | Lifecycle | P0 | `WEB-INF/descr/inn7.descr:15-23` | High |
| RULE-013 | Cada adición crea una línea nueva; no se fusionan líneas del mismo libro | Lifecycle | P1 | `WEB-INF/descr/cru7.descr:3-17` | Medium |
| RULE-014 | Al confirmar el pedido se vacía el carrito de la sesión | Lifecycle | P1 | `WEB-INF/descr/dlu4.descr:3-12` | High |
| RULE-015 | La página del carrito alterna entre vista de carrito y vista de pedido | Lifecycle | P1 | `page2_miu13.jsp:226-269` | Medium |
| RULE-016 | Tras añadir al carrito se vuelve a la ficha del libro | Lifecycle | P2 | `WEB-INF/descr/oln29.descr:3-21` | High |
| RULE-017 | Estado de navegación de la portada: destacados o libros de una categoría | Lifecycle | P2 | `WEB-INF/descr/page14.descr:118-135` | High |
| RULE-018 | El carrito vive solo lo que dura la sesión (H2 en memoria) | Policy | P0 | `WEB-INF/classes/datamodel.xml:82-107` | High |
| RULE-019 | Comprar y Comentar solo se ofrecen si UserCtxParam no es '0' | Policy | P1 | `page21.jsp:523-530` | Medium |
| RULE-020 | Las categorías se muestran como lista plana; las relacionadas por la relación C… | Policy | P2 | `WEB-INF/descr/hinu1.descr:3-19` | Medium |
| RULE-021 | El enlace 'My Cart' solo se muestra si el carrito tiene líneas | Policy | P2 | `WEB-INF/descr/page14.descr:127-134` | High |
| RULE-022 | Otros libros del autor excluyen el libro que se estaba viendo | Policy | P2 | `WEB-INF/descr/pwu14.descr:8-19` | High |
| RULE-023 | Los libros destacados son los marcados con HIGHLIGHTED | Policy | P2 | `WEB-INF/descr/pwu7.descr:8-23` | High |
| RULE-024 | Listados del catálogo ordenados por título y paginados | Policy | P2 | `WEB-INF/descr/pwu8.descr:5-19` | High |

## Calculation

### RULE-001: Importe de línea del carrito = cantidad × precio unitario
**Category:** Calculation
**Priority:** P0
**Source:** `WEB-INF/classes/session_vdb.prepare.sql:28-31`
**Plain English:** El importe parcial de cada línea del carrito es QUANTITY × UNITARY_AMOUNT, calculado en una vista y nunca almacenado.
**Specification:**
  Given una línea con QUANTITY 3 y UNITARY_AMOUNT 34.00
  When  la lista del carrito (pwu10 'My Books') muestra partialAmount
  Then  importe parcial = 102.00
**Parameters:** Sin constantes. QUANTITY integer, UNITARY_AMOUNT double; formato de moneda sbt1Pattern
**Edge cases handled:** UNITARY_AMOUNT NULL ⇒ importe NULL; cantidad 0 o negativa (admitida en el alta) se multiplica tal cual; 3 × 9.99 en double puede dar 29.969999…
**Suspected defect:** Aritmética en coma flotante sin redondeo.
**Confidence:** High

### RULE-002: Total del carrito = suma de los importes de línea
**Category:** Calculation
**Priority:** P0
**Source:** `WEB-INF/classes/session_vdb.prepare.sql:34-40`
**Plain English:** El total del carrito es la suma de los importes parciales de sus líneas; no hay impuestos, portes ni descuentos de carrito.
**Specification:**
  Given un carrito con líneas 2 × 34.00 y 1 × 12.50
  When  el panel de detalles del carrito (dau6) muestra totalAmount
  Then  total = 80.50
  And   ['carrito sin líneas ⇒ SUM sobre NULL ⇒ total NULL (se muestra en blanco, no 0.00)']
**Parameters:** SUM agrupado por carrito sobre CART_ITEM_PARTIAL_AMOUNT_VIEW
**Edge cases handled:** línea con importe NULL ⇒ SUM la ignora y el total queda infravalorado sin aviso; líneas negativas reducen el total
**Suspected defect:** Un carrito vacío tiene total NULL en vez de 0.00.
**Confidence:** High

### RULE-003: Los botones + y − cambian la cantidad de una línea en una unidad
**Category:** Calculation
**Priority:** P0
**Source:** `WEB-INF/descr/groovy/addORremovefromcart.groovy:6-22`
**Plain English:** (+) envía operation='add' y suma 1; cualquier otro valor (el botón (−) envía 'less') resta 1. Si la nueva cantidad es > 0 se devuelve; si no, se devuelve null para que la línea se elimine.
**Specification:**
  Given una línea con cantidad 3
  When  el cliente pulsa (+) o (−) (ln20 / ln18 → miu12 / opm13, scu6)
  Then  (+) ⇒ 4; (−) ⇒ 2
  And   ['con cantidad 1, (−) devuelve null y la línea se borra (ver regla de borrado)']
**Parameters:** Paso = 1; se conserva si nuevo valor > 0; tokens 'add' / 'less'
**Edge cases handled:** cualquier token distinto de exactamente 'add' (mayúsculas, null, errata) resta; sin límite superior ni control de existencias; el valor base es la cantidad mostrada en la página, no la releída de la BD: una página obsoleta o un doble clic aplican el cambio sobre un valor antiguo
**Suspected defect:** La resta es la rama por defecto en vez de comprobar 'less' explícitamente.
**Confidence:** High

### RULE-004: El precio unitario de la línea se congela al añadir el libro al carrito
**Category:** Calculation
**Priority:** P0
**Source:** `WEB-INF/descr/seu20.descr:5-13`
**Plain English:** Al añadir un libro se lee su precio de venta actual (Book.price), título y miniatura, y se copian a la nueva línea (oln103: att26→unitaryAmount, att10→title, att12→coverThumbnail, att60→product). Cambios posteriores del precio no afectan a la línea.
**Specification:**
  Given el libro 7 con precio actual 34.00
  When  el cliente lo añade con cantidad 2 (seu20 'Select Book' → cru7 'Create Cart Item')
  Then  se crea una línea con product='7', unitaryAmount=34.00, quantity=2 y título y miniatura del libro
  And   ['si después cambia el precio del catálogo, la línea conserva 34.00']
**Parameters:** Origen del precio: Book.price derivado (left join priceBean), no el precio de lista
**Edge cases handled:** seu20 usa left join al precio: un libro sin precio daría unitaryAmount NULL; product guarda el oid del libro como texto, sin clave ajena
**Suspected defect:** Las líneas de pedido NO usan este precio congelado: ORDER_ITEM_PARTIAL_AMOUNT_VIEW recalcula con el precio vivo (structure.sql:236-240), así que el total del pedido puede diferir del total del carrito.
**Confidence:** High

### RULE-005: Precio de venta = precio de lista menos un descuento porcentual
**Category:** Calculation
**Priority:** P0
**Source:** `WEB-INF/descr/sql/structure.sql:216-219`
**Plain English:** El precio de venta de un libro no se guarda: se calcula como LIST_PRICE − LIST_PRICE × DISCOUNT / 100.
**Specification:**
  Given un libro con LIST_PRICE 40.00 y DISCOUNT 15
  When  el catálogo, la ficha (dau3), el alta en el carrito (seu20) o el pedido leen Book.price (BOOK_PRICE_VIEW)
  Then  price = 40.00 − (40.00 × 15) / 100 = 34.00
  And   ['con DISCOUNT 0 el precio es igual al de lista']
**Parameters:** DISCOUNT es un porcentaje (divisor 100 fijo). Tipo DOUBLE, sin redondeo (structure.sql:39,43)
**Edge cases handled:** DISCOUNT NULL ⇒ precio NULL (aritmética SQL con NULL): el libro queda sin precio y una línea de carrito creada a partir de él tendría importe NULL; DISCOUNT > 100 ⇒ precio negativo; DISCOUNT < 0 ⇒ recargo; nada valida el rango; sin redondeo a céntimos: data.sql produce 63.075
**Suspected defect:** Importes en DOUBLE binario y nunca redondeados; DISCOUNT sin validación de rango ni valor por defecto.
**Confidence:** High

### RULE-006: Ahorro = precio de lista menos precio de venta
**Category:** Calculation
**Priority:** P1
**Source:** `WEB-INF/descr/sql/structure.sql:222-226`
**Plain English:** El ahorro de un libro es la diferencia entre el precio de lista y el precio de venta (equivale a LIST_PRICE × DISCOUNT / 100).
**Specification:**
  Given un libro con LIST_PRICE 40.00 y DISCOUNT 15 (precio 34.00)
  When  se lee Book.saving (BOOK_SAVING_VIEW)
  Then  saving = 40.00 − 34.00 = 6.00
**Parameters:** Depende de la fórmula del precio
**Edge cases handled:** DISCOUNT NULL ⇒ ahorro NULL; descuento negativo ⇒ ahorro negativo
**Suspected defect:** La ficha (page21.jsp / dau3) muestra precio de lista, descuento y precio, pero no el ahorro: el atributo parece no usarse en la interfaz.
**Confidence:** Medium — ¿La nueva tienda debe mostrar el ahorro (importe o %) al cliente?

### RULE-007: Importes del pedido recalculados con el precio vivo del libro
**Category:** Calculation
**Priority:** P1
**Source:** `WEB-INF/descr/sql/structure.sql:236-249`
**Plain English:** El importe de una línea de pedido es el precio actual del libro × cantidad y el total del pedido la suma de sus líneas: ORDER_ITEM no guarda precio. (Módulo Pedidos; afecta a la frontera Carrito → Pedido.)
**Specification:**
  Given un pedido de 2 ejemplares de un libro que costaba 34.00 al confirmarlo y ahora cuesta 40.00
  When  se muestra la información del pedido (dau5)
  Then  importe parcial = 80.00 y el total refleja 80.00, no los 68.00 pagados
**Edge cases handled:** un cambio posterior de precio reescribe el importe de pedidos históricos; libro borrado o sin precio ⇒ línea NULL que sale del total
**Suspected defect:** Los importes del pedido no se congelan (el enunciado exige precio histórico en las líneas de pedido).
**Confidence:** High

### RULE-008: Contadores derivados del catálogo
**Category:** Calculation
**Priority:** P2
**Source:** `WEB-INF/descr/sql/structure.sql:200-264`
**Plain English:** Se calculan en vistas: nº de comentarios y nº de reseñas editoriales por libro, nº de libros por categoría y si una categoría tiene padre (1/0).
**Specification:**
  Given un libro con 3 comentarios y 0 reseñas
  When  se muestra la ficha (dau3)
  Then  \# comments = 3 y # rewiews = 0 (COUNT sobre left join da 0, no NULL)
**Edge cases handled:** COUNT sobre left join devuelve 0 si no hay filas
**Confidence:** High

## Validation

### RULE-009: La cantidad al añadir al carrito es obligatoria y entera, sin rango
**Category:** Validation
**Priority:** P0
**Source:** `WEB-INF/descr/enu2.descr:11-25`
**Plain English:** En 'Add To My Cart' (page4) la cantidad es obligatoria (mnd12) y de tipo entero; el id del libro es un campo oculto que fija el servidor. No hay mínimo ni máximo.
**Specification:**
  Given la página Add To My Cart del libro 7
  When  el cliente pulsa Add (ln51) con la cantidad vacía, o con 2
  Then  vacía ⇒ se repite el formulario con error de campo obligatorio y no se guarda nada; 2 ⇒ el libro 7 se añade con cantidad 2
  And   ["'abc' falla en la conversión de tipo entero", '0 o −3 pasan la validación y se guardan']
**Parameters:** fld2 quantity: integer, obligatorio (mnd12); fld3 bookid: oculto, serverOnly, propagado desde la ficha (ln15)
**Edge cases handled:** cantidad 0 ⇒ línea de 0.00; cantidad negativa ⇒ línea negativa que reduce el total; sin máximo ni stock
**Suspected defect:** No se exige cantidad ≥ 1: se pueden crear líneas con importe cero o negativo.
**Confidence:** High

### RULE-010: Valorar un libro exige elegir una puntuación de 1 a 5
**Category:** Validation
**Priority:** P1
**Source:** `WEB-INF/descr/enu12.descr:11-25`
**Plain English:** En la ficha, el formulario Rate muestra la valoración actual (solo lectura, 'average') y un desplegable obligatorio con 1..5 (1 por defecto) que se envía al módulo miu18.
**Specification:**
  Given un visitante en la ficha del libro 7
  When  envía Rate sin selección, o con 4
  Then  sin selección ⇒ error de campo obligatorio; 4 ⇒ se envía la puntuación 4 del libro 7
**Parameters:** Valores 1|2|3|4|5; por defecto 1; regla mnd8 sobre sfld4
**Edge cases handled:** el formulario se muestra también a anónimos (sin condición cexpr17); se puede valorar el mismo libro repetidamente
**Suspected defect:** 'average' es el entero BOOK.RATING, no una media: cómo se combina la nueva puntuación queda fuera de estos módulos (Valoraciones).
**Confidence:** Medium — ¿Cómo combina miu18 la nueva puntuación con la actual? ¿Pueden valorar los anónimos?

## Lifecycle

### RULE-011: El carrito se crea en la primera adición de la sesión y se reutiliza después
**Category:** Lifecycle
**Priority:** P0
**Source:** `WEB-INF/descr/inn11.descr:3-24`
**Plain English:** Al añadir un libro se busca el carrito de la sesión (seu19). Si existe ('Cart Exists?' éxito, ln27) la línea va a ese carrito; si no (kln17) se crea uno con la fecha y hora actuales (tmu4 → cru6) y la línea se asocia a él.
**Specification:**
  Given una sesión sin carrito
  When  el cliente añade el libro 42 con cantidad 1 (opm14)
  Then  se crea Cart{date=ahora} y la línea queda vinculada a él
  And   ['en una segunda adición de la misma sesión se reutiliza el mismo carrito y su fecha no cambia']
**Parameters:** Cart.date = marca de tiempo del servidor al crearlo; oid por IncrementGenerator
**Edge cases handled:** seu19 ('select a_cart.oid from Cart') no tiene WHERE: el aislamiento lo da el ownerFilter WROWNERID (Cart.hbm.xml:23) sobre una H2 compartida; la fecha es la de creación, no la de última actividad
**Confidence:** High

### RULE-012: La línea se actualiza si la nueva cantidad existe y se borra si llega a cero
**Category:** Lifecycle
**Priority:** P0
**Source:** `WEB-INF/descr/inn7.descr:15-23`
**Plain English:** El resultado de +/− pasa por el conmutador mal llamado 'Cart Is Empty?': si hay valor se modifica la cantidad (oln75 → mfu6, que solo cambia att56); si es null se borra la línea (kln9 → dlu3).
**Specification:**
  Given la línea 12 con cantidad 1
  When  el cliente pulsa (−)
  Then  la línea 12 se elimina y el total baja en su importe
  And   ['con cantidad 1 y (+) la cantidad pasa a 2', 'todos los caminos vuelven a la página del carrito']
**Parameters:** Comprobación de nulo sobre el resultado del script
**Edge cases handled:** al borrar la última línea el registro Cart queda vacío (no se borra); el enlace 'My Cart' desaparece porque el nº de líneas es 0
**Suspected defect:** El nombre 'Cart Is Empty?' es engañoso; el carrito vacío no se elimina.
**Confidence:** High

### RULE-013: Cada adición crea una línea nueva; no se fusionan líneas del mismo libro
**Category:** Lifecycle
**Priority:** P1
**Source:** `WEB-INF/descr/cru7.descr:3-17`
**Plain English:** Create Cart Item inserta siempre (BulkInsert) una línea nueva con unitaryAmount, product, quantity, title y coverThumbnail, asociada al carrito: añadir dos veces el mismo libro produce dos líneas.
**Specification:**
  Given un carrito con 'Dune' × 2
  When  el cliente vuelve a añadir 'Dune' × 1
  Then  el carrito muestra dos líneas para el mismo libro
**Parameters:** BulkInsert=true; asociación itemCartToCart
**Edge cases handled:** libro borrado del catálogo ⇒ línea huérfana (product sin clave ajena)
**Suspected defect:** No hay comprobación de línea existente; lo esperable sería sumar la cantidad.
**Confidence:** Medium — ¿Añadir un libro que ya está en el carrito debe sumar la cantidad a la línea existente?

### RULE-014: Al confirmar el pedido se vacía el carrito de la sesión
**Category:** Lifecycle
**Priority:** P1
**Source:** `WEB-INF/descr/dlu4.descr:3-12`
**Plain English:** Después de crear el pedido (cru3/cru5, módulo Pedidos), 'Delete Cart Items' (dlu4) y 'Delete Cart' (dlu5) borran todas las líneas y el carrito de la sesión.
**Specification:**
  Given un carrito con líneas
  When  el cliente confirma el pedido (hym55)
  Then  se borran las líneas (dlu4) y el carrito (dlu5)
**Parameters:** Selección 'a_cartItem.oid is not null' acotada por la sesión
**Confidence:** High

### RULE-015: La página del carrito alterna entre vista de carrito y vista de pedido
**Category:** Lifecycle
**Priority:** P1
**Source:** `page2_miu13.jsp:226-269`
**Plain English:** La variable showorders (por defecto 'false', page2.descr:77) decide: en modo carrito se ven Detalles (fecha, total, Confirm) y My Books (+/−); tras confirmar (ln17 → miu20) se ve Order Information (Close, exportar PDF) y se oculta el carrito.
**Specification:**
  Given el cliente abre el carrito con showorders='false' y 2 líneas
  When  se pinta la página
  Then  se ven Detalles con Confirm y My Books; los paneles de pedido quedan ocultos
  And   ["tras Confirm, oln60/ln78 ponen showorders='true' y se ve la información del pedido"]
**Parameters:** cexpr11: showorders == "true"
**Edge cases handled:** Detalles (con Confirm) se muestra mientras exista un Cart, aunque no tenga líneas
**Suspected defect:** Se puede confirmar un pedido desde un carrito sin líneas (total NULL): no hay comprobación de carrito no vacío.
**Confidence:** Medium — ¿Debe bloquearse la confirmación con el carrito vacío o con total ≤ 0?

### RULE-016: Tras añadir al carrito se vuelve a la ficha del libro
**Category:** Lifecycle
**Priority:** P2
**Source:** `WEB-INF/descr/oln29.descr:3-21`
**Plain English:** Cuando Save Cart (miu17) termina, se cierra page4 y se navega a la ficha (page21) del libro recién añadido.
**Specification:**
  Given el cliente añade el libro 42
  When  miu17 termina
  Then  se muestra page21 con el libro 42 (ocp7) y se cierra page4
**Edge cases handled:** opm14 no tiene salida KO: un fallo no tiene ruta de error definida
**Confidence:** High

### RULE-017: Estado de navegación de la portada: destacados o libros de una categoría
**Category:** Lifecycle
**Priority:** P2
**Source:** `WEB-INF/descr/page14.descr:118-135`
**Plain English:** Por defecto la portada muestra los libros destacados (showhighlighted='true') y oculta la lista de la categoría (showlist='false'); al elegir una categoría se invierten.
**Specification:**
  Given un visitante que llega a la portada
  When  no ha elegido categoría
  Then  se ve 'Highlighted Books' y no 'Book List'
  And   ['al elegir categoría se ocultan los destacados y se muestran sus libros, 20 por página']
**Parameters:** var6 showhighlighted='true'; var10 showlist='false'; cexpr3 / cexpr10
**Confidence:** High

## Policy

### RULE-018: El carrito vive solo lo que dura la sesión (H2 en memoria)
**Category:** Policy
**Priority:** P0
**Source:** `WEB-INF/classes/datamodel.xml:82-107`
**Plain English:** Cart y Cart Item tienen duration='volatileSession' en session_vdb, una única base H2 en memoria compartida por toda la JVM (jdbc:h2:mem:session_vdb). Cada sesión ve solo sus filas porque el runtime activa el filtro Hibernate ownerFilter (WROWNERID = id de sesión). El carrito se pierde al expirar la sesión o al reiniciar el servidor y no se asocia a la cuenta del cliente.
**Specification:**
  Given un cliente con 2 líneas en el carrito
  When  su sesión HTTP expira o abre una sesión nueva
  Then  el carrito y sus líneas desaparecen
**Parameters:** duration=volatileSession; database=session_vdb (session_vdb.hibernate.cfg.xml:11); filtro ownerFilter WROWNERID (Cart.hbm.xml:23) activado por com.webratio.rtx.hibernate.HibernateSessionFactoryProxyFactory
**Edge cases handled:** un usuario que vuelve a entrar en otra sesión no recupera su carrito; el aislamiento depende del filtro: dlu4/dlu5 borran 'todo CartItem/Cart con oid not null' y solo afectan a la sesión actual gracias a ese filtro; importes en float/double (att32, att46, att29)
**Suspected defect:** Cambio intencionado en el destino: el enunciado pide carrito persistente en PostgreSQL para usuarios y visitantes.
**Confidence:** High

### RULE-019: Comprar y Comentar solo se ofrecen si UserCtxParam no es '0'
**Category:** Policy
**Priority:** P1
**Source:** `page21.jsp:523-530`
**Plain English:** En la ficha, los botones Buy (→ page4) y Comment solo se pintan cuando no se cumple cexpr17 (UserCtxParam == '0', page21.descr:167); Reviews se ve siempre. Es solo visibilidad: page4/miu17 no comprueban permisos.
**Specification:**
  Given un visitante con UserCtxParam = '0'
  When  abre la ficha de un libro
  Then  Buy y Comment quedan ocultos
  And   ['con otro valor de UserCtxParam se muestran']
**Parameters:** UserCtxParam es parámetro de sesión (_model.descr:50) que fija el login (gtu1)
**Edge cases handled:** si UserCtxParam es null y no '0' la condición es falsa y los botones se muestran
**Suspected defect:** La restricción solo está en la interfaz; la operación Save Cart tiene CheckPermission=false.
**Confidence:** Medium — ¿'0' significa usuario anónimo? ¿Debe el servidor impedir que un anónimo añada al carrito?

### RULE-020: Las categorías se muestran como lista plana; las relacionadas por la relación CATEGORY_RELATED_CATEGORY
**Category:** Policy
**Priority:** P2
**Source:** `WEB-INF/descr/hinu1.descr:3-19`
**Plain English:** El índice 'Categories' es de un solo nivel (sin ChildLevels), ordenado por nombre, aunque el modelo tiene subcategorías (CATEGORY.CATEGORY_OID, structure.sql:165-167). La página de categoría relacionada (hinu3) lista las categorías unidas por CATEGORY_RELATED_CATEGORY.
**Specification:**
  Given categorías con padre e hijas en la BD
  When  se muestra la portada
  Then  todas aparecen al mismo nivel, ordenadas por nombre
**Parameters:** hinu1 blockFactor 20
**Suspected defect:** La jerarquía padre/hija existe en el modelo pero la interfaz no la usa.
**Confidence:** Medium — ¿La nueva navegación debe mostrar la jerarquía padre/hija de categorías?

### RULE-021: El enlace 'My Cart' solo se muestra si el carrito tiene líneas
**Category:** Policy
**Priority:** P2
**Source:** `WEB-INF/descr/page14.descr:127-134`
**Plain English:** En la portada (y en la ficha, page21.descr:160-166) la caja con el enlace al carrito solo es visible si el nº de líneas (dataSize de seu15/seu13) es distinto de 0.
**Specification:**
  Given una sesión con 0 líneas
  When  se muestra la portada
  Then  la caja 'My Cart' queda oculta
  And   ['con 1 o más líneas se muestra (ln44 en portada, ln47 en ficha)']
**Parameters:** cartvisibility = seu15.dataSize; cexpr4: cartvisibility != 0
**Edge cases handled:** cuenta líneas, no unidades
**Confidence:** High

### RULE-022: Otros libros del autor excluyen el libro que se estaba viendo
**Category:** Policy
**Priority:** P2
**Source:** `WEB-INF/descr/pwu14.descr:8-19`
**Plain English:** La lista de libros de un autor muestra sus libros salvo el libro desde el que se llegó (oid not in).
**Specification:**
  Given el autor X escribió los libros 7, 8 y 9 y el visitante viene del 7
  When  se muestra la lista del autor
  Then  solo aparecen 8 y 9
**Parameters:** rcond26 (autor) y kcond2 (exclusión)
**Edge cases handled:** sin libro actual, la política 'fill' elimina la exclusión y salen todos
**Confidence:** High

### RULE-023: Los libros destacados son los marcados con HIGHLIGHTED
**Category:** Policy
**Priority:** P2
**Source:** `WEB-INF/descr/pwu7.descr:8-23`
**Plain English:** 'Highlighted Books' lista solo libros con highlighted = true, ordenados por título, y se muestra mientras se cumpla cexpr3.
**Specification:**
  Given los libros A (highlighted) y B (no)
  When  se abre la portada
  Then  solo A aparece en destacados
**Parameters:** acond1 highlighted = true; orden por título asc
**Edge cases handled:** HIGHLIGHTED es smallint mapeado a booleano; NULL cuenta como no destacado
**Confidence:** High

### RULE-024: Listados del catálogo ordenados por título y paginados
**Category:** Policy
**Priority:** P2
**Source:** `WEB-INF/descr/pwu8.descr:5-19`
**Plain English:** Los libros de una categoría se listan por título ascendente, 20 por página (ventana 2); las categorías por nombre, 20 por página (hinu1); comentarios 10 por página (pwu5); autores 3 por página (pwu6).
**Specification:**
  Given una categoría con 45 libros
  When  el cliente abre su lista
  Then  la página 1 muestra los libros 1-20 por título y hay 3 páginas
**Parameters:** blockFactor 20/20/10/3
**Confidence:** High

## Rules requiring SME confirmation

- **RULE-006** (Medium): ¿La nueva tienda debe mostrar el ahorro (importe o %) al cliente?
- **RULE-010** (Medium): ¿Cómo combina miu18 la nueva puntuación con la actual? ¿Pueden valorar los anónimos?
- **RULE-013** (Medium): ¿Añadir un libro que ya está en el carrito debe sumar la cantidad a la línea existente?
- **RULE-015** (Medium): ¿Debe bloquearse la confirmación con el carrito vacío o con total ≤ 0?
- **RULE-019** (Medium): ¿'0' significa usuario anónimo? ¿Debe el servidor impedir que un anónimo añada al carrito?
- **RULE-020** (Medium): ¿La nueva navegación debe mostrar la jerarquía padre/hija de categorías?

## Rules folded into another

These rules described the same behavior as another rule in a different place, so they were merged into it (the kept rule lists their locations under "Also cited"):

- Selling price copied into the cart (lente Lifecycle) (WEB-INF/descr/sql/structure.sql:217-226) into Precio de venta = precio de lista menos un descuento porcentual
- Book selling price … saving (lente Validations) (WEB-INF/descr/sql/structure.sql:216-226) into Precio de venta = precio de lista menos un descuento porcentual
- Line total and cart total (lente Lifecycle) (WEB-INF/classes/session_vdb.prepare.sql:28-40) into Total del carrito = suma de los importes de línea
- A cart line freezes the book's price (lente Validations) (WEB-INF/descr/seu20.descr:5-13) into El precio unitario de la línea se congela al añadir el libro al carrito
- Plus/minus … removes the line (lentes Calculations y Lifecycle) (WEB-INF/descr/groovy/addORremovefromcart.groovy:6-22) into Los botones + y − cambian la cantidad de una línea en una unidad
- Add-to-cart quantity is required (lentes Calculations y Lifecycle) (WEB-INF/descr/enu2.descr:11-25) into La cantidad al añadir al carrito es obligatoria y entera, sin rango
- One session cart created on demand (lentes Calculations y Validations) (WEB-INF/descr/cru6.descr:3-13) into El carrito se crea en la primera adición de la sesión y se reutiliza después
- The cart lasts only as long as the session (lente Lifecycle) (WEB-INF/classes/datamodel.xml:82-89) into El carrito vive solo lo que dura la sesión (H2 en memoria)
- Buy and Comment … identified users (lente Validations) (page21.jsp:523-530) into Comprar y Comentar solo se ofrecen si UserCtxParam no es '0'
- Cart widget visible only when it has items (lentes Calculations y Lifecycle) (WEB-INF/descr/page14.descr:127-135) into El enlace 'My Cart' solo se muestra si el carrito tiene líneas
- Cart page switches between cart and order view (lente Validations) (page2_miu13.jsp:226-269) into La página del carrito alterna entre vista de carrito y vista de pedido
- Rating input 1 to 5 (lente Calculations) (WEB-INF/descr/enu12.descr:11-25) into Valorar un libro exige elegir una puntuación de 1 a 5
- Catalog home navigation state (lente Validations, pwu7) (WEB-INF/descr/pwu7.descr:8-23) into Estado de navegación de la portada: destacados o libros de una categoría
