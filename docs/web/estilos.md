# Estilos de la web

## Archivos CSS y orden de carga

1. `estilos.css`: variables, estilos base y componentes comunes, css especifico para cada página (se indica con los comentarios)

## Variables

| Variable                   | Valor       | Uso                                                                |
| -------------------------- | ----------- | ------------------------------------------------------------------ |
| `--fondo`                  | `#050812`   | fondo primario                                                     |
| `--panel`                  | `#0b1223`   | el fondo de los elementos en la página (formularios, sectiones...) |
| `--borde`                  | `#1a2943`   | borderes de los elementos (tarjetas, formulario...)                |
| `--texto`                  | `#ffffff`   | Color de texto general                                             |
| `--texto-sec`              | `#f0f2f6`   | Color de texto secundario                                          |
| `--cian`                   | `<#00d9ed>` | Color que se repite varios veces                                   |
| `--rosa`                   | `#ff2455`   | Color que se repite varios veces                                   |
| `--font-size-sec`          | `25px`      | Texto secundario                                                   |
| `--font-size-tit-h1:`      | `33px`      | Titulos de primer grado                                            |
| `--font-size-tit-h2:`      | `45px`      | Titulos de segundo grado                                           |
| `--font-size-tit-h1-movil` | `20px`      | Titulos de primer grado en los moviles                             |
| `--font-size-tit-h2-movil` | `18px`      | Titulos de segundo grado en los moviles                            |

## Clases reutilizables

| Clase               | Dónde se usa                 | Qué hace                                                  |
| ------------------- | ---------------------------- | --------------------------------------------------------- |
| `.container-inicio` | Todas las páginas            | Menú horizontal; agrupa los elementos del menú            |
| `.presentación`     | Todas las páginas            | Menú horizontal; marca con su estilo y enlance            |
| `.navigacción`      | Todas las páginas            | Menú horizontal; en columna en móvil                      |
| `.menu-toggle`      | Todas las páginas            | Menú-hamburguesa; controla menú (aparece solo en moviles) |
| `.menu-hamburguesa` | Todas las páginas            | Menú-hamburguesa; css de span que crea menú               |
| `.menu`             | Todas las páginas            | Menú horizontal; los elances en lista                     |
| `.footer-comun`     | Todas las páginas            | Footer; agrupa los elementos del footer                   |
| `.footer-superior`  | Todas las páginas            | Footer; footer superior estilo                            |
| `.footer-inferior`  | Todas las páginas            | <Footer; footer inferior estilo                           |
| `.eventos`          | index.html, eventos.html     | <Menú horizontal; en columna en móvil>                    |
| `.contenedor`       | miCuenta.html, conexion.html | Contenido de la página                                    |

## Diseño adaptable

| Media query         | Qué cambia                                                                                                                      |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| `max-width: 950px`  | grid de container-menu, width del contenido                                                                                     |
| `max-width: 800px`  | grid, width de los elementos, height de los imagenes, padding                                                                   |
| `max-width: 620`    | grid, width de los elementos, height de los imagenes, padding, tamaño del texto, gap de los enlances, flex-direction del footer |
| `max-width: 1347px` | comportamiento del contenido de menú, (display: flex, gap: 0...)                                                                |
| `max-width: 1055px` | quita navigación por texto y añade un menú, cambia tamaño del texto de los enlances                                             |

## Cómo modificar los estilos sin romper la web

Para editar los colores: editar solo las variables en :root.
Para editar el tamaño del texto: editar solo las variables en :root.
Para editar un segmento concreto de cada página buscar en css bloque correspondiente a esta página.
