# Plantilla del curso de modernizacion

Esta plantilla contiene la adaptacion local a OpenCode del plugin
`code-modernization`. No incluye credenciales.

## Requisitos

- OpenCode 1.19.4 o posterior
- Python 3.8 o posterior
- Node.js y npm
- Un proveedor de modelos configurado en el equipo del alumno

## Instalacion

Desde esta carpeta ejecuta:

```sh
npm install --prefix .opencode
opencode
```

OpenCode debe iniciarse desde la raiz de esta plantilla, no desde
`.opencode/`.

## Flujo del ejercicio

1. Coloca el codigo fuente de practica en `legacy/<nombre>/`.
2. Ejecuta `/modernize-preflight <nombre> [stack] --source legacy/<nombre>`.
3. Continua con `/modernize-assess`, `/modernize-map` y
   `/modernize-extract-rules`.
4. Revisa el plan generado por `/modernize-brief` antes de construir nada.
5. Usa `/modernize-uplift`, `/modernize-transform` o
   `/modernize-reimagine` segun el plan aprobado.
6. Comprueba el resultado con `/modernize-verify <nombre>`.

Para consultar el estado del trabajo usa `/modernize-status <nombre>`.

## Comandos disponibles

Los comandos aparecen al escribir `/` en OpenCode y comienzan por
`/modernize`. Los ocho agentes especializados se encuentran en
`.opencode/agents/`.

## Seguridad y entregas

- No guardes claves API, tokens ni archivos `.env` en este proyecto.
- La carpeta `legacy/` es de solo lectura para los agentes de modernizacion.
- Revisa siempre los permisos que solicite OpenCode antes de aceptarlos.
- Los informes y resultados generados se guardan en `analysis/` y
  `modernized/`.

## Prueba local de los scripts

Puedes comprobar los scripts incluidos sin llamar a un modelo:

```sh
python3 -m unittest discover -s .opencode/code-modernization/scripts/tests
```

## Licencia

La adaptacion conserva la licencia Apache 2.0 y sus avisos de atribucion en
`.opencode/code-modernization/LICENSE` y `NOTICE.md`. No es un producto
oficial de Anthropic ni de OpenCode.
