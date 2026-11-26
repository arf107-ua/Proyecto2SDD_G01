# Arquitectura destino de BookStore

Propuesta de modernización para 2026. Fecha: 29 de octubre de 2026.

Este documento define la arquitectura propuesta. La aplicación actual continúa ejecutándose sobre WebRatio, Struts y JSP; esta propuesta todavía no está implementada.

## 1. Propuesta general

La pila recomendada es **Java 25 LTS + Spring Boot 4 + React/Next.js con TypeScript + PostgreSQL 18**, con un **backend monolítico modular**.

Se mantiene Java porque encaja con el dominio y permite aprovechar el conocimiento del proyecto. La modernización sustituye WebRatio y Struts por lógica explícita, una interfaz por componentes y una gestión de datos más sencilla de mantener.

Las versiones concretas y sus parches se fijarán al iniciar la implementación, verificando la compatibilidad entre dependencias.

## 2. Pila tecnológica

| Capa | Propuesta | Aplicación en BookStore |
|---|---|---|
| Backend | **Java 25 LTS + Spring Boot 4** | Catálogo, usuarios, carrito, pedidos y administración. |
| Interfaz | **React + Next.js + TypeScript** | Tienda adaptable a móvil, catálogo renderizado en servidor y componentes interactivos. |
| Estilos | **Tailwind CSS y componentes accesibles** | Formularios, tablas y diálogos coherentes. |
| API | **REST/JSON con contrato OpenAPI** | Comunicación entre interfaz y backend. |
| Persistencia | **Spring Data JPA / Hibernate** | Entidades y consultas de negocio. |
| Base de datos | **PostgreSQL 18** | Datos persistentes, incluido el carrito. |
| Migraciones | **Flyway** | Cambios de esquema versionados junto al código. |
| Seguridad | **Spring Security** | Autenticación, permisos y protección de operaciones. |
| Pruebas | **JUnit, Testcontainers y Playwright** | Reglas de negocio, integración con PostgreSQL y recorridos completos. |
| Despliegue | **Docker Compose y proxy inverso** | Servicios separados para interfaz, backend y base de datos. |

Java 25 es una versión LTS y Spring Boot 4 admite esa versión de Java. PostgreSQL 18 tiene soporte previsto hasta noviembre de 2030. Referencias: [soporte de Java](https://www.oracle.com/europe/java/technologies/java-se-support-roadmap.html), [requisitos de Spring Boot](https://docs.spring.io/spring-boot/system-requirements.html) y [soporte de PostgreSQL](https://www.postgresql.org/support/versioning/).

## 3. Organización de la arquitectura

```mermaid
flowchart TD
    A[Navegador] --> B[Proxy inverso: HTTPS y rutas]
    B --> C[Next.js: interfaz y renderizado]
    B --> D[Spring Boot: API y lógica de negocio]
    C --> D
    D --> E[PostgreSQL: datos persistentes]
```

El proxy publicará la interfaz y la API bajo un mismo origen. Next.js se encargará de la presentación y Spring Boot centralizará las reglas de negocio, los permisos y las operaciones sobre los datos.

El backend tendrá un único despliegue con módulos funcionales. La interfaz, el backend y PostgreSQL se ejecutarán como servicios separados en Docker Compose.

## 4. Módulos del backend

| Módulo | Responsabilidades |
|---|---|
| **Catálogo** | Libros, autores, categorías y búsqueda. |
| **Identidad** | Usuarios, acceso y roles. |
| **Carrito** | Artículos, cantidades y cálculo de importes. |
| **Pedidos** | Confirmación, estados e histórico. |
| **Administración** | Mantenimiento del catálogo y gestión, utilizando las operaciones y permisos de los módulos correspondientes. |
| **Informes** | Exportaciones y documentos. |

Los módulos compartirán un despliegue y una base de datos, con límites definidos entre ellos. Cada módulo será responsable de sus datos y expondrá operaciones explícitas para colaborar con los demás.

Spring Modulith puede ayudar a comprobar las dependencias entre módulos, probarlos de forma aislada y documentar su estructura. Su adopción se valorará durante la implementación. Referencia: [Spring Modulith](https://spring.io/projects/spring-modulith/).

Esta organización se ajusta al tamaño y a las funciones observadas en BookStore. Permite una operación sencilla y la separación posterior de servicios si aparece una necesidad concreta.

## 5. Interfaz: Next.js, React y TypeScript

El catálogo y las fichas de libros son páginas públicas. Se propone generar su HTML en el servidor para facilitar su indexación y mostrar contenido pronto, manteniendo las interacciones del carrito en componentes cliente.

Next.js permite combinar componentes de servidor con componentes cliente. Referencia: [componentes de servidor y cliente en Next.js](https://nextjs.org/docs/app/getting-started/server-and-client-components).

La interfaz tendrá:

- Componentes reutilizables para navegación, formularios, tablas y mensajes.
- Diseño adaptable a móvil, tableta y escritorio.
- Estados explícitos de carga, error y ausencia de resultados.
- Controles accesibles, navegación por teclado y gestión del foco.
- Un carrito como página completa, con resumen visible y controles accesibles.

Los precios, los permisos y la confirmación de pedidos se resolverán en Spring Boot. La presentación de información en el navegador no sustituirá la validación del servidor.

### Alternativa para un uso exclusivamente interno

Next.js añade un servicio Node.js al despliegue. Si la aplicación se utilizara exclusivamente como herramienta interna y el posicionamiento en buscadores no importara, se propone **React con Vite** para simplificar la interfaz.

Esta alternativa mantendría el mismo backend y la misma centralización de reglas de negocio.

## 6. API y reglas de negocio

La comunicación se realizará mediante una API **REST/JSON** documentada con **OpenAPI**.

Los contratos definirán los datos de entrada y salida, la validación, la paginación y los errores. La API será la entrada común a las operaciones de negocio desde la interfaz.

Las operaciones críticas tendrán límites transaccionales explícitos. En particular, la confirmación de un pedido creará su cabecera y sus líneas como una única operación.

## 7. Datos y persistencia

Se propone consolidar los datos de negocio persistentes en **PostgreSQL 18**, con **Spring Data JPA / Hibernate** para el acceso y **Flyway** para las migraciones del esquema.

### Carrito persistente

El carrito se guardará en PostgreSQL:

- Asociado al usuario cuando haya iniciado sesión.
- Asociado a un identificador temporal para visitantes.

La expiración de carritos y la combinación de un carrito de visitante con uno de usuario deberán definirse como reglas funcionales durante el análisis.

El carrito dejará de depender exclusivamente del almacenamiento temporal H2 de la sesión actual.

### Importes y precios históricos

- Los importes se representarán con **BigDecimal** en Java y **numeric** en PostgreSQL.
- La escala, la moneda y el redondeo se definirán de manera explícita.
- Cada línea de pedido conservará el precio aplicado al confirmar.
- El servidor calculará y validará los importes de las operaciones.

## 8. Seguridad

Se propone **Spring Security** para autenticación y autorización.

Para la aplicación web se utilizarán sesiones con cookies **HttpOnly** y **Secure** en producción, junto con protección **CSRF**. Las contraseñas se almacenarán mediante un hash adaptativo.

Los permisos se verificarán en el backend para cada operación protegida. La interfaz mostrará las acciones disponibles según el usuario, manteniendo la autorización efectiva en el servidor.

La migración de las credenciales existentes deberá diseñarse según su formato real de almacenamiento y la política de acceso acordada.

## 9. Pruebas y calidad

| Herramienta | Alcance propuesto |
|---|---|
| **JUnit** | Reglas de precios, cantidades, validaciones, estados y permisos. |
| **Testcontainers** | Integración de persistencia y transacciones contra PostgreSQL. |
| **Playwright** | Recorridos de usuario completos y comportamiento de la interfaz en distintos tamaños de pantalla. |

Los recorridos prioritarios serán catálogo, acceso, carrito, confirmación de pedidos y administración.

Los errores deberán ofrecer mensajes comprensibles al usuario y registros suficientes para investigar su causa en el servidor.

## 10. Despliegue y operación

Se propone un despliegue inicial con **Docker Compose**:

- Proxy inverso para HTTPS y encaminamiento.
- Servicio Next.js para la interfaz.
- Servicio Spring Boot para la API y las reglas de negocio.
- Servicio PostgreSQL con almacenamiento persistente.

La configuración y los secretos se suministrarán desde el entorno de despliegue. Las imágenes y las dependencias tendrán versiones fijadas.

El despliegue incluirá comprobaciones de salud, registros, copias de seguridad de PostgreSQL y un procedimiento probado de restauración.

Para el alojamiento propio de Next.js, su documentación recomienda un proxy inverso delante del servidor. Referencia: [alojamiento propio de Next.js](https://nextjs.org/docs/app/guides/self-hosting).

## 11. Transición desde la aplicación actual

La modernización se plantea como una reingeniería gradual:

1. **Documentar y verificar el comportamiento actual.** Cubrir catálogo, acceso, carrito, pedidos y administración, identificando reglas y casos límite.
2. **Crear el backend nuevo y migrar una copia de los datos a PostgreSQL.** Verificar relaciones, cantidades y conversiones de tipos.
3. **Implementar catálogo y fichas de libros.** Contrastar contenido y navegación con la aplicación existente.
4. **Incorporar usuarios, carrito y confirmación de pedidos.** Validar permisos, persistencia, importes y transacciones.
5. **Completar administración e informes.** Reconstruir las funciones necesarias y verificar sus resultados.
6. **Preparar el cambio de aplicación.** Comparar resultados, validar los datos y disponer de una estrategia de vuelta atrás que contemple las escrituras realizadas tras el cambio.

Durante la transición deberán definirse la fuente de datos de cada función y la forma de mantener la coherencia entre las versiones. La convivencia de ambas aplicaciones requerirá un diseño explícito antes de aceptar escrituras simultáneas.

## 12. Elementos aprovechables del proyecto actual

- Los datos y las relaciones del dominio.
- Las reglas funcionales identificadas y verificadas.
- Los recorridos existentes de usuarios y administradores.
- El contenido y los recursos gráficos que sigan siendo necesarios.
- Las definiciones de informes, como referencia para sus equivalentes nuevos.

Las JSP y los descriptores WebRatio servirán como evidencia del comportamiento que hay que reconstruir. Las entidades y los mapeos actuales ayudarán a comprender el dominio, pero deberán revisarse antes de reutilizarlos en el nuevo diseño.

## 13. Decisiones pendientes

Antes de implementar se concretarán:

- Uso público de la tienda y requisitos de posicionamiento, para confirmar Next.js frente a React con Vite.
- Alcance funcional de pedidos, estados e informes.
- Política de carritos de visitantes, expiración y combinación al iniciar sesión.
- Moneda, precisión y reglas de redondeo.
- Migración de usuarios y credenciales.
- Entorno de producción, copias de seguridad y objetivos de recuperación.
- Versiones exactas de las dependencias y estrategia de actualización.

La elección propuesta prioriza reglas de negocio explícitas y comprobables, conservación correcta de los datos, una interfaz consistente y una operación sencilla.
