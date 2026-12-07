# Diccionario de datos

## Tabla `usuarios`

Guarda las personas registradas en la aplicación.

| Columna           | Tipo         | Nulo    | Clave                  | Restricciones| Descripción |
| ---               | ---          | ---     | ---                    | ---          | ---          |
| DocID             | char(9)      | No      | PK                     |              | Identificador único (NIF, DNI, Pasaporte) |
| Nombre            | VARCHAR(50)  | No      |                        |              | Nombre completo |
| Contraseña        | VARCHAR(50)  | No      |                        |              | Contraseña del usuario |
| Afiliacion        | VARCHAR(100) | Sí      |                        | UNIQUE       | |
| CorreoElectronico | VARCHAR(50)  | No      |                        |              | Correo electrónico del usuario |
| Informacion       | text         | Sí      |                        |              | Fecha de registro |
| IDLider           | char(9)      | No      | FK → usuarios.DocID    |              | |

## Tabla `eventos`

Guarda los evento del encuentro.

| Columna      | Tipo         | Nulo    | Clave                       | Restricciones| Descripción |
| ---          | ---          | ---     | ---                         | ---          | ---          |
| Inicio       | datetime     | No      | PK                          | Inicio < Fin | Hora inicio del evento.|
| Fin          | datetime     | No      | PK                          | Inicio < Fin | Hora final evento. |
| Ubicacion    | VARCHAR(50)  | No      | PK                          |              | Ubicación del evento. |
| Descripcion  | text         | No      |                             |              | Descripción del evento. |
| Tipo         | ENUM         | No      | "Torneo", "Charla", "Otros" |              | Tipo del evento. |
| Titulo       | VARCHAR(50)  | No      |                             |              | Título del evento. |

## Tabla `invitados`

Guarda los invitados de los eventos.

| Columna      | Tipo         | Nulo    | Clave   | Restricciones     | Descripción |
| ---          | ---          | ---     | ---     | ---               | ---          |
| DocID        | char(9)      | No      | PK      |                   | Identificador único (NIF, DNI, Pasaporte).|
| Nombre       | varchar(50)  | No      |         |                   | Nombre del invitado. |
| Apellidos    | VARCHAR(50)  | No      |         |                   | Apellidos del invitado. |
| Telefono     | char(12)     | No      |         |                   | Telefono del invitado. |
| Informacion  | text         | No      |         |                   | Información del invitado. |

## Tabla `asientos`

Guarda los asientos e información de quién los ocupa y reserva.

| Columna      | Tipo    | Nulo    | Clave                  | Restricciones     | Descripción |
| ---          | ---     | ---     | ---                    | ---               | --- |
| Posicion     | char(5) | No      | PK                     |                   | Posición del asiento. |
| IDReserva    | char(9) | Sí      | FK → usuarios.DocID    |                   | ID de quien reserva el asiento. |
| IDOcupa      | char(9) | Sí      | FK → usuarios.DocID    | Unique            | ID de quien ocupa el asiento. | 

## Tabla `eventos_usuarios`

Guarda la relación entre eventos y los usuarios que participan en él.

| Columna      | Tipo         | Nulo    | Clave                       | Restricciones     | Descripción |
| ---          | ---          | ---     | ---                         | ---               | --- |
| Inicio       | datetime     | No      | PK, FK → eventos.Inicio     |                   | Hora inicio del evento.|
| Fin          | datetime     | No      | PK, FK → eventos.Fin        |                   | Hora final evento. |
| Ubicacion    | VARCHAR(50)  | No      | PK, FK → eventos.Ubicacion  |                   | Ubicación del evento. |
| DocIDUsuario | char(9)      | No      | FK → usuarios.DocID         |                   | ID de quien asiste al evento. | 

## Tabla `eventos_invitados`

Guarda la relación entre eventos y los invitados que participan en él.

| Columna      | Tipo         | Nulo    | Clave                       | Restricciones     | Descripción |
| ---          | ---          | ---     | ---                         | ---               | --- |
| Inicio       | datetime     | No      | PK, FK → eventos.Inicio     |                   | Hora inicio del evento.|
| Fin          | datetime     | No      | PK, FK → eventos.Fin        |                   | Hora final evento. |
| Ubicacion    | VARCHAR(50)  | No      | PK, FK → eventos.Ubicacion  |                   | Ubicación del evento. |
| DocIDInvitado| char(9)      | No      | FK → usuarios.DocID         |                   | ID del invitado al evento. | 