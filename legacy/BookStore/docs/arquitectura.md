# Arquitectura de BookStore

La aplicación tiene una **arquitectura monolítica Java, organizada en capas y generada con WebRatio**. La interfaz se genera principalmente en el servidor mediante JSP, con JavaScript para actualizar partes de las pantallas mediante AJAX.

Este documento describe la configuración y los archivos presentes en el proyecto, incluida su ejecución actual en Docker. Fecha de revisión: 29 de octubre de 2026.

## 1. Lenguajes y tecnologías

| Lenguaje o formato | Función en la aplicación |
|---|---|
| **Java** | Entidades de negocio, componentes del servidor y ejecución del motor WebRatio. |
| **JSP** | Plantillas que generan el HTML de las pantallas. |
| **HTML y CSS** | Estructura y presentación de la interfaz. |
| **JavaScript** | Interacciones, ventanas emergentes y peticiones AJAX. |
| **XML** | Configuración de navegación, operaciones, formularios, persistencia y servicios. |
| **SQL** | Creación de tablas, vistas y carga de datos iniciales. |
| **JRXML** | Plantillas de informes JasperReports para exportar documentos, como el carrito en PDF. |

El lenguaje principal del servidor es **Java**. Buena parte del comportamiento específico de la aplicación está expresado en descriptores XML que interpreta WebRatio.

## 2. Organización de la arquitectura

El recorrido habitual de una petición es:

```mermaid
flowchart TD
    A[Navegador: HTML, CSS y JavaScript] --> B[Tomcat: Servlets y Struts]
    B --> C[Motor WebRatio: navegación y lógica]
    C --> D[Hibernate: acceso a datos]
    D --> E[Derby: datos persistentes]
    D --> F[H2 en memoria: carrito y datos temporales]
    C --> G[JSP: generación de pantallas]
    G --> A
```

Todo se despliega como una única aplicación web. Las pantallas, las operaciones y el acceso a datos forman parte del mismo despliegue.

## 3. Presentación: JSP y JavaScript

Las pantallas están en archivos como:

- `page14.jsp`: página de inicio.
- `page21.jsp`: detalles de un libro.
- `page2_miu13.jsp`: carrito.
- `page4.jsp`: formulario para añadir un libro al carrito.

Las JSP utilizan etiquetas de **JSTL**, **Struts** y **WebRatio** para recorrer datos, mostrar condiciones, construir enlaces y generar formularios. Tomcat transforma estas plantillas en servlets Java para ejecutarlas.

En el navegador se utilizan:

- **jQuery 1.12.4**.
- **jQuery UI 1.9.2**, para diálogos y otros controles.
- JavaScript del motor WebRatio.
- Una cuadrícula CSS basada en **960 Fluid Nestable**, junto con estilos propios.

La aplicación combina navegación entre páginas con actualizaciones parciales. Por eso existen parejas como `page2_miu13.jsp` y `page2_miu13_ajax.jsp`: la segunda proporciona fragmentos para actualizar una pantalla ya abierta.

Los estilos compartidos están principalmente en `wr-css/`, con recursos adicionales en `builtin/`, `wrdefault/` y `WRResources/`.

## 4. Control de peticiones: Struts y WebRatio

La aplicación utiliza **Apache Struts 1**, integrado con WebRatio.

En `WEB-INF/web.xml` está configurado el servlet `com.webratio.struts.servlets.WRActionServlet`, que recibe las rutas terminadas en `.do`, por ejemplo `page14.do`.

La configuración de Struts está en `WEB-INF/conf/struts-config.xml`. Allí se definen los formularios y se inicializa el motor de ejecución de WebRatio mediante `com.webratio.struts.RTXInitPlugIn`.

Esta organización corresponde al patrón **MVC**, adaptado por WebRatio:

| Parte | Implementación |
|---|---|
| Modelo | Entidades Java, datos y servicios de WebRatio. |
| Vista | JSP, HTML, CSS y JavaScript. |
| Controlador | Struts, servlets y motor WebRatio. |

El descriptor web también configura filtros de seguridad y recursos estáticos, listeners de sesión y petición, y servlets para recursos e informes.

## 5. Lógica funcional mediante descriptores

La carpeta `WEB-INF/descr` contiene gran parte de la definición funcional ejecutable:

- Páginas y componentes.
- Consultas y condiciones de visibilidad.
- Operaciones de creación o modificación.
- Validaciones.
- Navegación y propagación de parámetros.
- Configuración de ventanas emergentes.

Por ejemplo, `ln44.descr` y `ln47.descr` definen la apertura del carrito desde distintas pantallas. Ahí se configura su tamaño y su ajuste automático.

Esto explica por qué, para corregir el carrito, hubo que modificar tanto las JSP y el CSS como los descriptores de navegación.

## 6. Persistencia: Hibernate, Derby y H2

La aplicación utiliza **Hibernate** como ORM: relaciona objetos Java con tablas y columnas de bases de datos.

En `WEB-INF/classes/com/webratio/webapp/` hay clases como `Book.java`, `User.java`, `Order.java` y `OrderItem.java`, junto a archivos de mapeo `*.hbm.xml`.

Existen tres configuraciones de datos:

| Configuración | Motor | Uso |
|---|---|---|
| `db5` | **Apache Derby** | Datos persistentes: libros, usuarios, categorías, pedidos y otras entidades. |
| `session_vdb` | **H2 en memoria** | Datos temporales de sesión. Incluye `Cart` y `CartItem`. |
| `application_vdb` | **H2 en memoria** | Almacenamiento temporal con alcance de aplicación. |

Los archivos de configuración son:

- `WEB-INF/classes/db5.hibernate.cfg.xml`.
- `WEB-INF/classes/session_vdb.hibernate.cfg.xml`.
- `WEB-INF/classes/application_vdb.hibernate.cfg.xml`.

El modelo de datos está descrito también en `WEB-INF/classes/datamodel.xml`. Los scripts de creación y carga inicial están en `WEB-INF/descr/sql/structure.sql` y `WEB-INF/descr/sql/data.sql`.

**El carrito está configurado como información temporal de sesión**, mientras que los pedidos se almacenan en Derby. Conservar el volumen de Derby no conserva por sí solo un carrito temporal tras reiniciar la aplicación.

## 7. Informes y tareas programadas

La aplicación incluye **JasperReports** para generar informes. En `WEB-INF/descr/` hay plantillas como `Cart.jrxml`, subinformes del carrito y archivos compilados `.jasper`.

También incluye **Quartz** para tareas programadas. Los descriptores `_job.manager.descr`, `_job.scheduler.descr` y `_job.scheduler.xml` definen la infraestructura de planificación. Hay una tarea denominada `Init Database`.

Esta tarea del motor WebRatio es distinta del inicializador añadido para preparar la base Derby durante el arranque del contenedor.

## 8. Ejecución actual en Docker

La configuración añadida al proyecto ejecuta:

- **Java 8**.
- **Tomcat 8.5**, mediante la imagen `tomcat:8.5-jdk8-temurin`.
- El servidor **Derby** dentro del mismo contenedor.
- La aplicación desplegada en la raíz de Tomcat, en `/usr/local/tomcat/webapps/ROOT/`.
- Un volumen Docker para conservar Derby en `/data`.
- Acceso local mediante `http://localhost:8088`.

Docker empaqueta su ejecución y mantiene la arquitectura original de la aplicación.

### Archivos de despliegue

| Archivo | Función |
|---|---|
| `Dockerfile` | Prepara Tomcat, copia la aplicación y compila el inicializador de Derby. |
| `compose.yaml` | Define el servicio, el puerto local, el volumen persistente y la comprobación de salud. |
| `docker/start.sh` | Arranca Derby, ejecuta el inicializador y pone en marcha Tomcat. |
| `docker/InitDatabase.java` | Crea las tablas y carga los datos originales cuando la base está vacía. |
| `.dockerignore` | Excluye determinados archivos del contexto de construcción. |

El puerto web se publica como `127.0.0.1:8088`, dirigido al puerto `8080` del contenedor. Derby escucha en el puerto `50124` dentro del contenedor y no publica ese puerto al host.

### Comandos de operación

Construir y arrancar:

```sh
docker compose up -d --build
```

Comprobar el estado y consultar los registros:

```sh
docker compose ps
docker compose logs --tail 100
```

Detener los servicios:

```sh
docker compose down
```

El volumen de datos se mantiene al detener los servicios de esta forma y al reconstruir la imagen.

## 9. Estructura principal del proyecto

```text
BookStoreNuevoOpencode/
├── page*.jsp                  Pantallas y respuestas parciales AJAX
├── index.jsp                  Redirección a la página de inicio
├── wr-css/                    Estilos compartidos de la aplicación
├── wr-js/                     JavaScript propio de la interfaz
├── wr-images/                 Imágenes de la interfaz
├── builtin/                   Cuadrículas y recursos de diseño
├── wrdefault/                 Estilos y recursos predeterminados
├── WRResources/               Bibliotecas y recursos del motor WebRatio
├── Resources/                 Recursos gráficos auxiliares
├── upload/                    Archivos asociados a contenidos
├── WEB-INF/
│   ├── web.xml                Configuración de servlets, filtros y listeners
│   ├── conf/                  Configuración de Struts y del motor
│   ├── classes/               Entidades Java, clases compiladas y mapeos
│   ├── descr/                 Descriptores funcionales e informes
│   │   └── sql/               Estructura y datos iniciales
│   ├── lib/                   Dependencias Java en archivos JAR
│   └── log/                   Registros de la aplicación
├── docker/                    Arranque e inicialización del contenedor
├── Dockerfile
├── compose.yaml
└── README.md
```

## 10. Fuentes disponibles y mantenimiento

La carpeta contiene una **aplicación generada y preparada para desplegar**, con JSP, fuentes Java, clases compiladas, bibliotecas JAR y descriptores.

En la revisión no se ha encontrado el modelo original de WebRatio ni una configuración Maven o Gradle. Por tanto, los cambios actuales se realizan sobre los archivos generados. Para mantenerlos al regenerar desde WebRatio, habría que incorporar esos ajustes al proyecto original del generador.

Las modificaciones Java requieren compilar las clases correspondientes para que tengan efecto. Los cambios en JSP, CSS y descriptores deben incorporarse al despliegue; en la configuración Docker actual se hace reconstruyendo la imagen y recreando el contenedor.

### Archivos modificados para la interfaz del carrito

- `wr-css/global.css`: estilos compartidos, límites de la ventana, distribución de la tabla y tamaño de portadas.
- `page2_miu13.jsp`: resumen del carrito a todo el ancho.
- `page2_miu13_ajax.jsp`: distribución equivalente para actualizaciones parciales.
- `WEB-INF/descr/ln44.descr`: configuración de apertura del carrito desde la página de inicio.
- `WEB-INF/descr/ln47.descr`: configuración de apertura desde el detalle de un libro.

## 11. Clasificación técnica

**Aplicación web monolítica Java de generación basada en modelos, con MVC sobre Struts 1, vistas JSP, lógica declarativa WebRatio y persistencia Hibernate sobre Derby y H2.**
