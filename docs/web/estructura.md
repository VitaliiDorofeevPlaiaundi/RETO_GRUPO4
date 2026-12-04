# Estructura de la web

## Guía rápida

- **Ver la web:** abrir `web/index.html` en el navegador, o usar la extensión Live Server de VS Code.
- **Cambiar colores y tipografía:** variables de `:root` en `<web/css/estilos.css>` (ver [estilos.md](estilos.md)).
- **Añadir una página:** <crearla a partir de ... y añadir su enlace al menú de todas las páginas>.

## Mapa de navegación

```mermaid
flowchart TD
    Menú[Menú];
    Menú <--> index[index.html] ;
    Menú <--> conexion[conexion.html];
    Menú <--> eventos[eventos.html];
    Menú <--> miCuenta[miCuenta.html];
    Menú <--> sitios[sitios.html];
```

## Páginas

| Archivo       | Finalidad                           | Se llega desde      |
| ------------- | ----------------------------------- | ------------------- |
| index.html    | Portada y información general       | Todas (logo y menú) |
| conexion.html | Formulario de contacto              | Menú principal      |
| eventos.html  | Presentación de los eventos         | Menú principal      |
| miCuenta.html | Entrar en cuenta                    | Menú principal      |
| sitios.html   | Formulario para reservar los sitios | Menú principal      |

## Bloques comunes

- **Cabecera:** logo + menu + `container-inicio` + `navigación`
- **Pie:** datos de contacto y enlaces legales + `footer-comun` + `footer-superior` + `footer-inferior`
- **Tarjeta:** datos relacionaods con los eventos + `eventos`

## Componentes importantes por página

<Formulario de sitios.html sirve para reservar los sitios>

## Formularios

| Página        | Campo      | Tipo HTML          | Dato del RETO (tabla.columna o clase) |
| ------------- | ---------- | ------------------ | ------------------------------------- |
| miCuenta.html | email      | email, required    | Correo electrónico                    |
| miCuenta.html | contraseña | password, required | Contraseña                            |
| sitios.html   | ZONA 1     | checkbox           | Asiento                               |
| sitios.html   | ZONA 2     | checkbox           | Asiento                               |

## Accesibilidad y validación

| Comprobación                          | Estado | Observaciones                         |
| ------------------------------------- | ------ | ------------------------------------- |
| `lang` en `<html>`                    | Sí     |                                       |
| `alt` en todas las imágenes           | Sí     |                                       |
| `<label>` en todos los campos         | Sí     |                                       |
| Un solo `<h1>` por página             | Sí     |                                       |
| Validador W3C sin errores             | Sí     |                                       |
| Lighthouse, accesibilidad (Equal Web) | 97.4   | index.html, No hemos visto Lighthouse |
| accesibilidad (Equal Web)             | 95.4   | eventos.html                          |
| accesibilidad (Equal Web)             | 95.4   | miCuenta.html                         |
| accesibilidad (Equal Web)             | 95.4   | sitios.html                           |
| accesibilidad (Equal Web)             | 97.4   | conexion.html                         |
