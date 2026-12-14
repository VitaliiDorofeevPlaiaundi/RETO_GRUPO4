# Trazabilidad de una funcionalidad

<!-- LAB 05: elegid una funcionalidad completa del RETO y usad nombres reales
     que existan en el código, la base de datos y la web. El ejemplo es orientativo. -->

**Funcionalidad:** Iniciar sesion

| Capa | Elemento | Detalle |
| --- | --- | --- |
| Web | `miCuenta.html` | Formulario con email y contraseña. |
| Java | `Grupo4eva1.inicio(String usuario, String contra)` | Valida los datos y llama a inicio(String usuario, String contra) |
| BBDD | tabla `usuarios` | Columnas email (UNIQUE) y contraseña |

## Recorrido

El formulario envía los datos, la clase los busca en la base de datos. Si existe y los datos son correctos devuelve el código de usuario correspondiente.