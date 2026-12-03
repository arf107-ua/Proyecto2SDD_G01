# Data Objects — BookStore

## Book
Source: `WEB-INF/descr/sql/structure.sql:34-50`

| Field | Type | Note |
|---|---|---|
| LIST_PRICE | double | precio base; destino numeric/BigDecimal |
| DISCOUNT | double | porcentaje; NULL y fuera de rango admitidos |
| price | double (derivado) | LIST_PRICE − LIST_PRICE×DISCOUNT/100 (BOOK_PRICE_VIEW) |
| saving | double (derivado) | LIST_PRICE − price (BOOK_SAVING_VIEW) |
| HIGHLIGHTED | smallint/boolean | libros destacados de la portada |
| RATING | integer | se muestra como 'average' |
| CATEGORY_OID | integer FK | categoría del libro (structure.sql:176) |

Used by: Precio de venta = precio de lista menos un descuento porcentual, Ahorro = precio de lista menos precio de venta, El precio unitario de la línea se congela al añadir el libro al carrito, Los libros destacados son los marcados con HIGHLIGHTED, Valorar un libro exige elegir una puntuación de 1 a 5

## Category
Source: `WEB-INF/descr/sql/structure.sql:87-92`

| Field | Type | Note |
|---|---|---|
| CATEGORY | varchar | nombre |
| CATEGORY_OID | integer FK | categoría padre (structure.sql:166) |
| # books | integer (derivado) | CATEGORY_BOOKS_VIEW |
| has parent | integer (derivado) | CATEGORY_HAS_PARENT_VIEW |

Used by: Contadores derivados del catálogo, Las categorías se muestran como lista plana; las relacionadas por la relación C…

## Cart
Source: `WEB-INF/classes/session_vdb.prepare.sql:2-7`

| Field | Type | Note |
|---|---|---|
| OID | integer | IncrementGenerator |
| DATE | timestamp | creación (tmu4); no se actualiza |
| WROWNERID | integer | filtro de propietario (Cart.hbm.xml:23) |
| totalAmount | double (derivado) | SUM de importes de línea; NULL si vacío |

Used by: Total del carrito = suma de los importes de línea, El carrito se crea en la primera adición de la sesión y se reutiliza después, El carrito vive solo lo que dura la sesión (H2 en memoria)

## CartItem
Source: `WEB-INF/classes/session_vdb.prepare.sql:11-21`

| Field | Type | Note |
|---|---|---|
| UNITARY_AMOUNT | double | copia de Book.price al añadir |
| PRODUCT | varchar | oid del libro como texto, sin FK |
| QUANTITY | integer | del formulario; ±1; borrada al llegar a 0 |
| TITLE | varchar | copia del título |
| COVER_THUMBNAIL | varchar | copia de la miniatura |
| CART_OID | integer FK | → CART |
| partialAmount | double (derivado) | QUANTITY × UNITARY_AMOUNT |

Used by: Importe de línea del carrito = cantidad × precio unitario, El precio unitario de la línea se congela al añadir el libro al carrito, Los botones + y − cambian la cantidad de una línea en una unidad, La cantidad al añadir al carrito es obligatoria y entera, sin rango, La línea se actualiza si la nueva cantidad existe y se borra si llega a cero, Cada adición crea una línea nueva; no se fusionan líneas del mismo libro

## Formulario Add To My Cart (enu2)
Source: `WEB-INF/descr/enu2.descr:11-16`

| Field | Type | Note |
|---|---|---|
| quantity (fld2) | integer | obligatorio, sin rango |
| bookid (fld3) | string | oculto, serverOnly |

Used by: La cantidad al añadir al carrito es obligatoria y entera, sin rango

## Variables de navegación
Source: `WEB-INF/descr/page14.descr:118-135`

| Field | Type | Note |
|---|---|---|
| cartvisibility | integer | nº de líneas (seu15/seu13) |
| showhighlighted / showlist | string bool | portada |
| showorders | string bool | page2: vista carrito/pedido |
| UserCtxParam | string (sesión) | '0' oculta Buy/Comment |

Used by: Estado de navegación de la portada: destacados o libros de una categoría, La página del carrito alterna entre vista de carrito y vista de pedido, Comprar y Comentar solo se ofrecen si UserCtxParam no es '0', El enlace 'My Cart' solo se muestra si el carrito tiene líneas
