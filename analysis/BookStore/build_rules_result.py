import json
R=[]
def r(name,cat,pr,src,pe,g,w,t,a=None,params="",edge=None,defect="",conf="High",sme=""):
    R.append(dict(name=name,category=cat,priority=pr,source=src,plainEnglish=pe,given=g,when=w,then=t,
      **({"and":a} if a else {}),parameters=params,edgeCases=edge or [],suspectedDefect=defect,confidence=conf,smeQuestion=sme))
# ---------- Calculation
r("Precio de venta = precio de lista menos un descuento porcentual","Calculation","P0","WEB-INF/descr/sql/structure.sql:216-219",
  "El precio de venta de un libro no se guarda: se calcula como LIST_PRICE − LIST_PRICE × DISCOUNT / 100.",
  "un libro con LIST_PRICE 40.00 y DISCOUNT 15","el catálogo, la ficha (dau3), el alta en el carrito (seu20) o el pedido leen Book.price (BOOK_PRICE_VIEW)",
  "price = 40.00 − (40.00 × 15) / 100 = 34.00",["con DISCOUNT 0 el precio es igual al de lista"],
  "DISCOUNT es un porcentaje (divisor 100 fijo). Tipo DOUBLE, sin redondeo (structure.sql:39,43)",
  ["DISCOUNT NULL ⇒ precio NULL (aritmética SQL con NULL): el libro queda sin precio y una línea de carrito creada a partir de él tendría importe NULL",
   "DISCOUNT > 100 ⇒ precio negativo; DISCOUNT < 0 ⇒ recargo; nada valida el rango",
   "sin redondeo a céntimos: data.sql produce 63.075"],
  "Importes en DOUBLE binario y nunca redondeados; DISCOUNT sin validación de rango ni valor por defecto.","High",
  "¿DISCOUNT es siempre un porcentaje 0–100? ¿Un descuento ausente equivale a 0? ¿Redondeo HALF_UP a 2 decimales?")
r("Ahorro = precio de lista menos precio de venta","Calculation","P1","WEB-INF/descr/sql/structure.sql:222-226",
  "El ahorro de un libro es la diferencia entre el precio de lista y el precio de venta (equivale a LIST_PRICE × DISCOUNT / 100).",
  "un libro con LIST_PRICE 40.00 y DISCOUNT 15 (precio 34.00)","se lee Book.saving (BOOK_SAVING_VIEW)","saving = 40.00 − 34.00 = 6.00",
  None,"Depende de la fórmula del precio",["DISCOUNT NULL ⇒ ahorro NULL","descuento negativo ⇒ ahorro negativo"],
  "La ficha (page21.jsp / dau3) muestra precio de lista, descuento y precio, pero no el ahorro: el atributo parece no usarse en la interfaz.","Medium",
  "¿La nueva tienda debe mostrar el ahorro (importe o %) al cliente?")
r("Importe de línea del carrito = cantidad × precio unitario","Calculation","P0","WEB-INF/classes/session_vdb.prepare.sql:28-31",
  "El importe parcial de cada línea del carrito es QUANTITY × UNITARY_AMOUNT, calculado en una vista y nunca almacenado.",
  "una línea con QUANTITY 3 y UNITARY_AMOUNT 34.00","la lista del carrito (pwu10 'My Books') muestra partialAmount","importe parcial = 102.00",
  None,"Sin constantes. QUANTITY integer, UNITARY_AMOUNT double; formato de moneda sbt1Pattern",
  ["UNITARY_AMOUNT NULL ⇒ importe NULL","cantidad 0 o negativa (admitida en el alta) se multiplica tal cual","3 × 9.99 en double puede dar 29.969999…"],
  "Aritmética en coma flotante sin redondeo.","High","")
r("Total del carrito = suma de los importes de línea","Calculation","P0","WEB-INF/classes/session_vdb.prepare.sql:34-40",
  "El total del carrito es la suma de los importes parciales de sus líneas; no hay impuestos, portes ni descuentos de carrito.",
  "un carrito con líneas 2 × 34.00 y 1 × 12.50","el panel de detalles del carrito (dau6) muestra totalAmount","total = 80.50",
  ["carrito sin líneas ⇒ SUM sobre NULL ⇒ total NULL (se muestra en blanco, no 0.00)"],"SUM agrupado por carrito sobre CART_ITEM_PARTIAL_AMOUNT_VIEW",
  ["línea con importe NULL ⇒ SUM la ignora y el total queda infravalorado sin aviso","líneas negativas reducen el total"],
  "Un carrito vacío tiene total NULL en vez de 0.00.","High","¿Un carrito vacío debe mostrar 0.00? ¿Se añaden impuestos o portes?")
r("El precio unitario de la línea se congela al añadir el libro al carrito","Calculation","P0","WEB-INF/descr/seu20.descr:5-13",
  "Al añadir un libro se lee su precio de venta actual (Book.price), título y miniatura, y se copian a la nueva línea (oln103: att26→unitaryAmount, att10→title, att12→coverThumbnail, att60→product). Cambios posteriores del precio no afectan a la línea.",
  "el libro 7 con precio actual 34.00","el cliente lo añade con cantidad 2 (seu20 'Select Book' → cru7 'Create Cart Item')",
  "se crea una línea con product='7', unitaryAmount=34.00, quantity=2 y título y miniatura del libro",
  ["si después cambia el precio del catálogo, la línea conserva 34.00"],"Origen del precio: Book.price derivado (left join priceBean), no el precio de lista",
  ["seu20 usa left join al precio: un libro sin precio daría unitaryAmount NULL","product guarda el oid del libro como texto, sin clave ajena"],
  "Las líneas de pedido NO usan este precio congelado: ORDER_ITEM_PARTIAL_AMOUNT_VIEW recalcula con el precio vivo (structure.sql:236-240), así que el total del pedido puede diferir del total del carrito.","High",
  "¿El pedido debe usar el precio que el cliente vio en el carrito?")
r("Los botones + y − cambian la cantidad de una línea en una unidad","Calculation","P0","WEB-INF/descr/groovy/addORremovefromcart.groovy:6-22",
  "(+) envía operation='add' y suma 1; cualquier otro valor (el botón (−) envía 'less') resta 1. Si la nueva cantidad es > 0 se devuelve; si no, se devuelve null para que la línea se elimine.",
  "una línea con cantidad 3","el cliente pulsa (+) o (−) (ln20 / ln18 → miu12 / opm13, scu6)","(+) ⇒ 4; (−) ⇒ 2",
  ["con cantidad 1, (−) devuelve null y la línea se borra (ver regla de borrado)"],"Paso = 1; se conserva si nuevo valor > 0; tokens 'add' / 'less'",
  ["cualquier token distinto de exactamente 'add' (mayúsculas, null, errata) resta","sin límite superior ni control de existencias",
   "el valor base es la cantidad mostrada en la página, no la releída de la BD: una página obsoleta o un doble clic aplican el cambio sobre un valor antiguo"],
  "La resta es la rama por defecto en vez de comprobar 'less' explícitamente.","High","¿Hay cantidad máxima por línea?")
r("Importes del pedido recalculados con el precio vivo del libro","Calculation","P1","WEB-INF/descr/sql/structure.sql:236-249",
  "El importe de una línea de pedido es el precio actual del libro × cantidad y el total del pedido la suma de sus líneas: ORDER_ITEM no guarda precio. (Módulo Pedidos; afecta a la frontera Carrito → Pedido.)",
  "un pedido de 2 ejemplares de un libro que costaba 34.00 al confirmarlo y ahora cuesta 40.00","se muestra la información del pedido (dau5)",
  "importe parcial = 80.00 y el total refleja 80.00, no los 68.00 pagados",None,"",
  ["un cambio posterior de precio reescribe el importe de pedidos históricos","libro borrado o sin precio ⇒ línea NULL que sale del total"],
  "Los importes del pedido no se congelan (el enunciado exige precio histórico en las líneas de pedido).","High",
  "Confirmado como defecto: el destino guarda el precio unitario en la línea de pedido.")
r("Contadores derivados del catálogo","Calculation","P2","WEB-INF/descr/sql/structure.sql:200-264",
  "Se calculan en vistas: nº de comentarios y nº de reseñas editoriales por libro, nº de libros por categoría y si una categoría tiene padre (1/0).",
  "un libro con 3 comentarios y 0 reseñas","se muestra la ficha (dau3)","# comments = 3 y # rewiews = 0 (COUNT sobre left join da 0, no NULL)",
  None,"",["COUNT sobre left join devuelve 0 si no hay filas"],"","High","")
# ---------- Validation
r("La cantidad al añadir al carrito es obligatoria y entera, sin rango","Validation","P0","WEB-INF/descr/enu2.descr:11-25",
  "En 'Add To My Cart' (page4) la cantidad es obligatoria (mnd12) y de tipo entero; el id del libro es un campo oculto que fija el servidor. No hay mínimo ni máximo.",
  "la página Add To My Cart del libro 7","el cliente pulsa Add (ln51) con la cantidad vacía, o con 2",
  "vacía ⇒ se repite el formulario con error de campo obligatorio y no se guarda nada; 2 ⇒ el libro 7 se añade con cantidad 2",
  ["'abc' falla en la conversión de tipo entero","0 o −3 pasan la validación y se guardan"],
  "fld2 quantity: integer, obligatorio (mnd12); fld3 bookid: oculto, serverOnly, propagado desde la ficha (ln15)",
  ["cantidad 0 ⇒ línea de 0.00","cantidad negativa ⇒ línea negativa que reduce el total","sin máximo ni stock"],
  "No se exige cantidad ≥ 1: se pueden crear líneas con importe cero o negativo.","High",
  "¿Qué rango de cantidad se admite al añadir (p. ej. 1..99)?")
r("Valorar un libro exige elegir una puntuación de 1 a 5","Validation","P1","WEB-INF/descr/enu12.descr:11-25",
  "En la ficha, el formulario Rate muestra la valoración actual (solo lectura, 'average') y un desplegable obligatorio con 1..5 (1 por defecto) que se envía al módulo miu18.",
  "un visitante en la ficha del libro 7","envía Rate sin selección, o con 4","sin selección ⇒ error de campo obligatorio; 4 ⇒ se envía la puntuación 4 del libro 7",
  None,"Valores 1|2|3|4|5; por defecto 1; regla mnd8 sobre sfld4",
  ["el formulario se muestra también a anónimos (sin condición cexpr17)","se puede valorar el mismo libro repetidamente"],
  "'average' es el entero BOOK.RATING, no una media: cómo se combina la nueva puntuación queda fuera de estos módulos (Valoraciones).","Medium",
  "¿Cómo combina miu18 la nueva puntuación con la actual? ¿Pueden valorar los anónimos?")
# ---------- Lifecycle
r("El carrito se crea en la primera adición de la sesión y se reutiliza después","Lifecycle","P0","WEB-INF/descr/inn11.descr:3-24",
  "Al añadir un libro se busca el carrito de la sesión (seu19). Si existe ('Cart Exists?' éxito, ln27) la línea va a ese carrito; si no (kln17) se crea uno con la fecha y hora actuales (tmu4 → cru6) y la línea se asocia a él.",
  "una sesión sin carrito","el cliente añade el libro 42 con cantidad 1 (opm14)","se crea Cart{date=ahora} y la línea queda vinculada a él",
  ["en una segunda adición de la misma sesión se reutiliza el mismo carrito y su fecha no cambia"],
  "Cart.date = marca de tiempo del servidor al crearlo; oid por IncrementGenerator",
  ["seu19 ('select a_cart.oid from Cart') no tiene WHERE: el aislamiento lo da el ownerFilter WROWNERID (Cart.hbm.xml:23) sobre una H2 compartida",
   "la fecha es la de creación, no la de última actividad"],"","High","")
r("La línea se actualiza si la nueva cantidad existe y se borra si llega a cero","Lifecycle","P0","WEB-INF/descr/inn7.descr:15-23",
  "El resultado de +/− pasa por el conmutador mal llamado 'Cart Is Empty?': si hay valor se modifica la cantidad (oln75 → mfu6, que solo cambia att56); si es null se borra la línea (kln9 → dlu3).",
  "la línea 12 con cantidad 1","el cliente pulsa (−)","la línea 12 se elimina y el total baja en su importe",
  ["con cantidad 1 y (+) la cantidad pasa a 2","todos los caminos vuelven a la página del carrito"],"Comprobación de nulo sobre el resultado del script",
  ["al borrar la última línea el registro Cart queda vacío (no se borra)","el enlace 'My Cart' desaparece porque el nº de líneas es 0"],
  "El nombre 'Cart Is Empty?' es engañoso; el carrito vacío no se elimina.","High","")
r("Cada adición crea una línea nueva; no se fusionan líneas del mismo libro","Lifecycle","P1","WEB-INF/descr/cru7.descr:3-17",
  "Create Cart Item inserta siempre (BulkInsert) una línea nueva con unitaryAmount, product, quantity, title y coverThumbnail, asociada al carrito: añadir dos veces el mismo libro produce dos líneas.",
  "un carrito con 'Dune' × 2","el cliente vuelve a añadir 'Dune' × 1","el carrito muestra dos líneas para el mismo libro",
  None,"BulkInsert=true; asociación itemCartToCart",["libro borrado del catálogo ⇒ línea huérfana (product sin clave ajena)"],
  "No hay comprobación de línea existente; lo esperable sería sumar la cantidad.","Medium",
  "¿Añadir un libro que ya está en el carrito debe sumar la cantidad a la línea existente?")
r("La página del carrito alterna entre vista de carrito y vista de pedido","Lifecycle","P1","page2_miu13.jsp:226-269",
  "La variable showorders (por defecto 'false', page2.descr:77) decide: en modo carrito se ven Detalles (fecha, total, Confirm) y My Books (+/−); tras confirmar (ln17 → miu20) se ve Order Information (Close, exportar PDF) y se oculta el carrito.",
  "el cliente abre el carrito con showorders='false' y 2 líneas","se pinta la página","se ven Detalles con Confirm y My Books; los paneles de pedido quedan ocultos",
  ["tras Confirm, oln60/ln78 ponen showorders='true' y se ve la información del pedido"],"cexpr11: showorders == \"true\"",
  ["Detalles (con Confirm) se muestra mientras exista un Cart, aunque no tenga líneas"],
  "Se puede confirmar un pedido desde un carrito sin líneas (total NULL): no hay comprobación de carrito no vacío.","Medium",
  "¿Debe bloquearse la confirmación con el carrito vacío o con total ≤ 0?")
r("Al confirmar el pedido se vacía el carrito de la sesión","Lifecycle","P1","WEB-INF/descr/dlu4.descr:3-12",
  "Después de crear el pedido (cru3/cru5, módulo Pedidos), 'Delete Cart Items' (dlu4) y 'Delete Cart' (dlu5) borran todas las líneas y el carrito de la sesión.",
  "un carrito con líneas","el cliente confirma el pedido (hym55)","se borran las líneas (dlu4) y el carrito (dlu5)",
  None,"Selección 'a_cartItem.oid is not null' acotada por la sesión",[],"","High","")
r("Tras añadir al carrito se vuelve a la ficha del libro","Lifecycle","P2","WEB-INF/descr/oln29.descr:3-21",
  "Cuando Save Cart (miu17) termina, se cierra page4 y se navega a la ficha (page21) del libro recién añadido.",
  "el cliente añade el libro 42","miu17 termina","se muestra page21 con el libro 42 (ocp7) y se cierra page4",
  None,"",["opm14 no tiene salida KO: un fallo no tiene ruta de error definida"],"","High","")
r("Estado de navegación de la portada: destacados o libros de una categoría","Lifecycle","P2","WEB-INF/descr/page14.descr:118-135",
  "Por defecto la portada muestra los libros destacados (showhighlighted='true') y oculta la lista de la categoría (showlist='false'); al elegir una categoría se invierten.",
  "un visitante que llega a la portada","no ha elegido categoría","se ve 'Highlighted Books' y no 'Book List'",
  ["al elegir categoría se ocultan los destacados y se muestran sus libros, 20 por página"],"var6 showhighlighted='true'; var10 showlist='false'; cexpr3 / cexpr10",
  [],"","High","")
# ---------- Policy
r("El carrito vive solo lo que dura la sesión (H2 en memoria)","Policy","P0","WEB-INF/classes/datamodel.xml:82-107",
  "Cart y Cart Item tienen duration='volatileSession' en session_vdb, una única base H2 en memoria compartida por toda la JVM (jdbc:h2:mem:session_vdb). Cada sesión ve solo sus filas porque el runtime activa el filtro Hibernate ownerFilter (WROWNERID = id de sesión). El carrito se pierde al expirar la sesión o al reiniciar el servidor y no se asocia a la cuenta del cliente.",
  "un cliente con 2 líneas en el carrito","su sesión HTTP expira o abre una sesión nueva","el carrito y sus líneas desaparecen",
  None,"duration=volatileSession; database=session_vdb (session_vdb.hibernate.cfg.xml:11); filtro ownerFilter WROWNERID (Cart.hbm.xml:23) activado por com.webratio.rtx.hibernate.HibernateSessionFactoryProxyFactory",
  ["un usuario que vuelve a entrar en otra sesión no recupera su carrito","el aislamiento depende del filtro: dlu4/dlu5 borran 'todo CartItem/Cart con oid not null' y solo afectan a la sesión actual gracias a ese filtro","importes en float/double (att32, att46, att29)"],
  "Cambio intencionado en el destino: el enunciado pide carrito persistente en PostgreSQL para usuarios y visitantes.","High",
  "")
r("Comprar y Comentar solo se ofrecen si UserCtxParam no es '0'","Policy","P1","page21.jsp:523-530",
  "En la ficha, los botones Buy (→ page4) y Comment solo se pintan cuando no se cumple cexpr17 (UserCtxParam == '0', page21.descr:167); Reviews se ve siempre. Es solo visibilidad: page4/miu17 no comprueban permisos.",
  "un visitante con UserCtxParam = '0'","abre la ficha de un libro","Buy y Comment quedan ocultos",
  ["con otro valor de UserCtxParam se muestran"],"UserCtxParam es parámetro de sesión (_model.descr:50) que fija el login (gtu1)",
  ["si UserCtxParam es null y no '0' la condición es falsa y los botones se muestran"],
  "La restricción solo está en la interfaz; la operación Save Cart tiene CheckPermission=false.","Medium",
  "¿'0' significa usuario anónimo? ¿Debe el servidor impedir que un anónimo añada al carrito?")
r("El enlace 'My Cart' solo se muestra si el carrito tiene líneas","Policy","P2","WEB-INF/descr/page14.descr:127-134",
  "En la portada (y en la ficha, page21.descr:160-166) la caja con el enlace al carrito solo es visible si el nº de líneas (dataSize de seu15/seu13) es distinto de 0.",
  "una sesión con 0 líneas","se muestra la portada","la caja 'My Cart' queda oculta",["con 1 o más líneas se muestra (ln44 en portada, ln47 en ficha)"],
  "cartvisibility = seu15.dataSize; cexpr4: cartvisibility != 0",["cuenta líneas, no unidades"],"","High","")
r("Los libros destacados son los marcados con HIGHLIGHTED","Policy","P2","WEB-INF/descr/pwu7.descr:8-23",
  "'Highlighted Books' lista solo libros con highlighted = true, ordenados por título, y se muestra mientras se cumpla cexpr3.",
  "los libros A (highlighted) y B (no)","se abre la portada","solo A aparece en destacados",None,"acond1 highlighted = true; orden por título asc",
  ["HIGHLIGHTED es smallint mapeado a booleano; NULL cuenta como no destacado"],"","High","")
r("Listados del catálogo ordenados por título y paginados","Policy","P2","WEB-INF/descr/pwu8.descr:5-19",
  "Los libros de una categoría se listan por título ascendente, 20 por página (ventana 2); las categorías por nombre, 20 por página (hinu1); comentarios 10 por página (pwu5); autores 3 por página (pwu6).",
  "una categoría con 45 libros","el cliente abre su lista","la página 1 muestra los libros 1-20 por título y hay 3 páginas",None,"blockFactor 20/20/10/3",[],"","High","")
r("Otros libros del autor excluyen el libro que se estaba viendo","Policy","P2","WEB-INF/descr/pwu14.descr:8-19",
  "La lista de libros de un autor muestra sus libros salvo el libro desde el que se llegó (oid not in).",
  "el autor X escribió los libros 7, 8 y 9 y el visitante viene del 7","se muestra la lista del autor","solo aparecen 8 y 9",None,"rcond26 (autor) y kcond2 (exclusión)",
  ["sin libro actual, la política 'fill' elimina la exclusión y salen todos"],"","High","")
r("Las categorías se muestran como lista plana; las relacionadas por la relación CATEGORY_RELATED_CATEGORY","Policy","P2","WEB-INF/descr/hinu1.descr:3-19",
  "El índice 'Categories' es de un solo nivel (sin ChildLevels), ordenado por nombre, aunque el modelo tiene subcategorías (CATEGORY.CATEGORY_OID, structure.sql:165-167). La página de categoría relacionada (hinu3) lista las categorías unidas por CATEGORY_RELATED_CATEGORY.",
  "categorías con padre e hijas en la BD","se muestra la portada","todas aparecen al mismo nivel, ordenadas por nombre",None,"hinu1 blockFactor 20",[],
  "La jerarquía padre/hija existe en el modelo pero la interfaz no la usa.","Medium",
  "¿La nueva navegación debe mostrar la jerarquía padre/hija de categorías?")
data=[
 {"name":"Book","source":"WEB-INF/descr/sql/structure.sql:34-50","fields":[
  {"name":"LIST_PRICE","type":"double","note":"precio base; destino numeric/BigDecimal"},
  {"name":"DISCOUNT","type":"double","note":"porcentaje; NULL y fuera de rango admitidos"},
  {"name":"price","type":"double (derivado)","note":"LIST_PRICE − LIST_PRICE×DISCOUNT/100 (BOOK_PRICE_VIEW)"},
  {"name":"saving","type":"double (derivado)","note":"LIST_PRICE − price (BOOK_SAVING_VIEW)"},
  {"name":"HIGHLIGHTED","type":"smallint/boolean","note":"libros destacados de la portada"},
  {"name":"RATING","type":"integer","note":"se muestra como 'average'"},
  {"name":"CATEGORY_OID","type":"integer FK","note":"categoría del libro (structure.sql:176)"}],
  "consumedBy":[R[0]["name"],R[1]["name"],R[4]["name"],R[20]["name"],R[9]["name"]]},
 {"name":"Category","source":"WEB-INF/descr/sql/structure.sql:87-92","fields":[
  {"name":"CATEGORY","type":"varchar","note":"nombre"},{"name":"CATEGORY_OID","type":"integer FK","note":"categoría padre (structure.sql:166)"},
  {"name":"# books","type":"integer (derivado)","note":"CATEGORY_BOOKS_VIEW"},{"name":"has parent","type":"integer (derivado)","note":"CATEGORY_HAS_PARENT_VIEW"}],
  "consumedBy":[R[7]["name"],R[-1]["name"]]},
 {"name":"Cart","source":"WEB-INF/classes/session_vdb.prepare.sql:2-7","fields":[
  {"name":"OID","type":"integer","note":"IncrementGenerator"},{"name":"DATE","type":"timestamp","note":"creación (tmu4); no se actualiza"},
  {"name":"WROWNERID","type":"integer","note":"filtro de propietario (Cart.hbm.xml:23)"},
  {"name":"totalAmount","type":"double (derivado)","note":"SUM de importes de línea; NULL si vacío"}],
  "consumedBy":[R[3]["name"],R[10]["name"],R[17]["name"]]},
 {"name":"CartItem","source":"WEB-INF/classes/session_vdb.prepare.sql:11-21","fields":[
  {"name":"UNITARY_AMOUNT","type":"double","note":"copia de Book.price al añadir"},{"name":"PRODUCT","type":"varchar","note":"oid del libro como texto, sin FK"},
  {"name":"QUANTITY","type":"integer","note":"del formulario; ±1; borrada al llegar a 0"},{"name":"TITLE","type":"varchar","note":"copia del título"},
  {"name":"COVER_THUMBNAIL","type":"varchar","note":"copia de la miniatura"},{"name":"CART_OID","type":"integer FK","note":"→ CART"},
  {"name":"partialAmount","type":"double (derivado)","note":"QUANTITY × UNITARY_AMOUNT"}],
  "consumedBy":[R[2]["name"],R[4]["name"],R[5]["name"],R[8]["name"],R[11]["name"],R[12]["name"]]},
 {"name":"Formulario Add To My Cart (enu2)","source":"WEB-INF/descr/enu2.descr:11-16","fields":[
  {"name":"quantity (fld2)","type":"integer","note":"obligatorio, sin rango"},{"name":"bookid (fld3)","type":"string","note":"oculto, serverOnly"}],
  "consumedBy":[R[8]["name"]]},
 {"name":"Variables de navegación","source":"WEB-INF/descr/page14.descr:118-135","fields":[
  {"name":"cartvisibility","type":"integer","note":"nº de líneas (seu15/seu13)"},{"name":"showhighlighted / showlist","type":"string bool","note":"portada"},
  {"name":"showorders","type":"string bool","note":"page2: vista carrito/pedido"},{"name":"UserCtxParam","type":"string (sesión)","note":"'0' oculta Buy/Comment"}],
  "consumedBy":[R[16]["name"],R[13]["name"],R[18]["name"],R[19]["name"]]},
]
folded=[{"name":n,"source":s,"into":i} for n,s,i in [
 ("Selling price copied into the cart (lente Lifecycle)","WEB-INF/descr/sql/structure.sql:217-226",R[0]["name"]),
 ("Book selling price … saving (lente Validations)","WEB-INF/descr/sql/structure.sql:216-226",R[0]["name"]),
 ("Line total and cart total (lente Lifecycle)","WEB-INF/classes/session_vdb.prepare.sql:28-40",R[3]["name"]),
 ("A cart line freezes the book's price (lente Validations)","WEB-INF/descr/seu20.descr:5-13",R[4]["name"]),
 ("Plus/minus … removes the line (lentes Calculations y Lifecycle)","WEB-INF/descr/groovy/addORremovefromcart.groovy:6-22",R[5]["name"]),
 ("Add-to-cart quantity is required (lentes Calculations y Lifecycle)","WEB-INF/descr/enu2.descr:11-25",R[8]["name"]),
 ("One session cart created on demand (lentes Calculations y Validations)","WEB-INF/descr/cru6.descr:3-13",R[10]["name"]),
 ("The cart lasts only as long as the session (lente Lifecycle)","WEB-INF/classes/datamodel.xml:82-89",R[17]["name"]),
 ("Buy and Comment … identified users (lente Validations)","page21.jsp:523-530",R[18]["name"]),
 ("Cart widget visible only when it has items (lentes Calculations y Lifecycle)","WEB-INF/descr/page14.descr:127-135",R[19]["name"]),
 ("Cart page switches between cart and order view (lente Validations)","page2_miu13.jsp:226-269",R[13]["name"]),
 ("Rating input 1 to 5 (lente Calculations)","WEB-INF/descr/enu12.descr:11-25",R[9]["name"]),
 ("Catalog home navigation state (lente Validations, pwu7)","WEB-INF/descr/pwu7.descr:8-23",R[16]["name"]),
]]
rejected=[]
res={"confirmedRules":R,"rejectedRules":rejected,"unverifiedRules":[],"foldedRules":folded,"dataObjects":data,"injectionFlags":[],
 "stats":{"depth":"standard (método B, subconjunto Catálogo + Carrito)","agents":3,
  "estimate":"make_shards: 1 fragmento del mapa (11 ficheros, 320 líneas) ampliado a mano a 2 fragmentos, 49 ficheros, ≈4.650 líneas; Standard 20 a 40 agentes con el método A; método B usa 3",
  "consolidated":len(folded)},"rerunModules":[]}
json.dump(res,open("analysis/BookStore/rules_result.json","w",encoding="utf-8"),ensure_ascii=False,indent=1)
print(len(R),"reglas;",sum(r["priority"]=="P0" for r in R),"P0")
