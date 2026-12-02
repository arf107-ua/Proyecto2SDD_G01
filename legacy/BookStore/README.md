# BookStore en Docker

Arrancar o reconstruir la aplicación:

```sh
docker compose up -d --build
```

Abrir http://localhost:8088. Tomcat y Derby se ejecutan dentro del contenedor.
La primera ejecución crea las tablas y carga `WEB-INF/descr/sql/data.sql`.
La base se conserva en el volumen `bookstore-data` al reconstruir o detener el contenedor.

Usuarios de demostración incluidos en los datos originales:

- Cliente: `user` / `user`
- Administrador: `admin` / `admin`

```sh
docker compose ps
docker compose logs --tail 100
docker compose down
```

El puerto web se publica únicamente en la máquina local. Derby no publica ningún puerto al host.

Las correcciones compartidas en `wr-css/global.css` apilan las columnas en móvil,
mantienen las tablas anchas dentro de paneles desplazables y dejan el pie en el flujo
del documento para evitar que se superponga al contenido.
