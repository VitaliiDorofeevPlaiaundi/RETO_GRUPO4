# RETO · Euskal Encounter

Sitio web y aplicación creados para manejar los datos de Euskal Encounter. Sirve para comunicar con los usuarios y almacenar sus datos al nuble. BBDD sirve para controlar los datos obtenidos en web y aplicación.

## Equipo

| Integrante                | Usuario Git         | Responsabilidad principal |
| ------------------------- | ------------------- | ------------------------- |
| Vitalii Dorofeev          | ikocz@plaiaundi.net | Web / Coordinación        |
| Oier Eguiazabal           | ikodb@plaiaundi.com | Programación / BBDD       |
| Maria Jose Ceron Montufar | ikepl@plaiaundi.net |                           |

## Índice de la documentación

- [Programación (Java)](docs/programacion/README.md)
- [Base de datos](docs/bbdd/README.md)
- [Web (HTML y CSS)](docs/web/README.md)
- [Decisiones técnicas](docs/decisiones-tecnicas.md)
- [Pendientes, errores conocidos y mejoras](docs/pendientes.md)
- [Trazabilidad entre módulos](docs/trazabilidad.md)
- [Evidencias de Git](evidencias/git/proceso.md)

## Estructura del repositorio

| Carpeta         | Contenido                                     |
| --------------- | --------------------------------------------- |
| `programacion/` | Código fuente Java                            |
| `bbdd/sql/`     | Scripts SQL, numerados por orden de ejecución |
| `web/`          | Páginas HTML y hojas de estilo                |
| `docs/`         | Documentación técnica                         |
| `evidencias/`   | Historiales Git, revisiones y auditoría       |

## Cómo empezar

| Herramienta              | Versión                             |
| ------------------------ | ----------------------------------- |
| Visual Studio Code       | v.1.86 o superior                   |
| Eclipse IDE              | 2025-12                             |
| SQBD - MySQL Workbench   | v.26.10 o superior                  |
| MySQL Connector/J        | v.26.10 (misma versión que el SQBD) |
| JDK                      | 25                                  |
| Java Class Library (JCL) | 25                                  |

| Componente       | Depende de                    |
| ---------------- | ----------------------------- |
| El código fuente | JDK, Java Class Library (JCL) |

### Requisitos

| Herramienta   | Versión | Para qué                              |
| ------------- | ------- | ------------------------------------- |
| JDK           | 25      | Compilar y ejecutar la aplicación     |
| MySQL         | 8.0.46  | Base de datos                         |
| Conector JDBC | 8       | Conexión de Java con la base de datos |
| Navegador web | Actual  | Ver la web                            |

### Orden de puesta en marcha

1. Crear la base de datos: ver [guía de reconstrucción](docs/bbdd/README.md).
2. Abrir el proyecto Java en Eclipse y lanzar el main.
3. Abrir web/index.html en el navegador.

### Dependencias entre partes

Por ahora no hay dependencias.
