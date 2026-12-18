# Auditoría de la documentación · Equipo Zinemaldia

- **Auditado por:** Equipo Zinemaldia
- **Repositorio y commit revisado:** [<url>](https://github.com/JulenValbu/reto-zinemaldi) @ 0c878ca
- **Fecha:** 2026-12-18

## Checklist

| #  | Comprobación                                                        | Sí / Parcial / No | Tiempo | Evidencia u observación |
|--- | ---                                                                 | --- | --- | --- |
| 1  | Entiendo qué es el proyecto leyendo solo el README                  | Sí  | 20 minutos | La explicación del readme es muy orientativa. |
| 2  | Desde el README llego a toda la documentación sin enlaces rotos     | Sí  | 5 minutos | Todos los enlaces funcionan. |
| 3  | Identifico las clases Java principales y su responsabilidad         | Sí  | 5 minutos | Tienen las clases claras. |
| 4  | El Javadoc existe o se explica cómo generarlo, y se genera          | Sí  | 5 minutos | Existe. |
| 5  | Entiendo el modelo de datos: entidades, relaciones y cardinalidades | Sí  | 5 minutos | Los nombres quedan claros. |
| 6  | El diccionario de datos coincide con los scripts SQL                | Sí  | 5 minutos | Coincide. |
| 7  | Puedo reconstruir la base de datos con la guía                      | Sí  | 5 minutos | Se puede. |
| 8  | Encuentro el mapa de la web y la finalidad de cada página           | Sí  | 5 minutos | Está clara. |
| 9  | Sé dónde cambiar los estilos principales                            | Sí  | 5 minutos | Solo tienen una hoja de estilos. |
| 10 | Entiendo al menos una decisión técnica y su alternativa             | Sí  | 5 minutos | Todas las decisiones tienen alternativa. |
| 11 | Los pendientes están clasificados y localizados                     | Sí  | 5 minutos | Un analisis muy exaustivo del trabajo a futuro. |
| 12 | El historial Git muestra ramas, revisiones y tags de entrega        | Sí  | 5 minutos | Las ramas tienen nombres claros y no está enrevesado. |

## Deficiencias detectadas (de más a menos grave)

| # | Deficiencia | Dónde | Gravedad | Corregida en (lo rellena el equipo auditado) |
| --- | --- | --- | --- | --- |
| 1 | Si metes algo que no sea un número como contraseña salta un error no tratado. (se puede atrapar con sc.nextLine() y tratarlo luego) | [Enlace](https://github.com/JulenValbu/reto-zinemaldi/blob/main/programacion/src/reto1/plaiaundi/Reto1Grupo2.java) | Grave | | |
| 2 | Pendientes, errores conocidos y mejoras: Documentados por el equipo de Zinemaldia | [Enlace](https://github.com/JulenValbu/reto-zinemaldi/blob/main/docs/pendientes.md) | Media |  |
| 3 | Mapa de navegación esta mal organizada. En vez de: entradas --> donosti, donosti --> entrada; poner: entradas <--> donosti   | [Enlace](https://github.com/JulenValbu/reto-zinemaldi/blob/main/docs/web/estructura.md) | Leve ||
| 4 | Nombres de algunas son demasiado largos y no aportan información.   | [Enlace](https://github.com/JulenValbu/reto-zinemaldi/blob/main/web/img) | Leve ||
| 5 | Falta quitar los comentarios de lab-03 | [Enlace](https://github.com/JulenValbu/reto-zinemaldi/blob/main/) | Leve ||
| 6 | Falta quitar los comentarios de lab-05 | [Enlace](https://github.com/JulenValbu/reto-zinemaldi/blob/main/) | Leve | |
| 7 | Falta poner comentarios al inicio de cada bloque principal del HTML. | web/HTML/Conoce Donosti.html, web/HTML/Pagina web zinemaldi.html, web/HTML/entradas.html |Leve | |
| 8 | Los nombres de ficheros HTML tienen espacios. | web/HTML/Conoce Donosti.html, web/HTML/Pagina web zinemaldi.html | Leve || 

## Lo mejor de esta documentación

El análisis de trabajo a futuro es muy exhaustivo y deja muy claro como quieren que avance el proyecto.