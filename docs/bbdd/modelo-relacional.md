# Modelo relacional

<!-- LAB 03: una línea por tabla. Marcad la clave primaria con PK y cada clave
     foránea con FK → TABLA.columna. El ejemplo es genérico: sustituidlo. -->

```text
USUARIOS (DocID PK, Nombre, Contraseña, Afiliación, CorreoElectronico, Información, IDLider FK → USUARIOS.DocID)
INVITADOS (DocID PK, Nombre, Apellidos, Telefono, Información)
EVENTOS (Inicio, PK, Fin PK, Ubicación PK, Descripción, Tipo, Titulo)
ASIENTOS (Posición PK, IDReserva, IDOcupa FK → USUARIOS.DocID)
EVENTOS_INVITADOS (Inicio PK FK → EVENTOS.Inicio, Fin PK FK → EVENTOS.Fin, Ubicación PK FK → EVENTOS.Ubicación, DocIDInvitado PK FK → INVITADOS.DocID)
EVENTOS_USUARIOS (Inicio PK FK → EVENTOS.Inicio, Fin PK FK → EVENTOS.Fin, Ubicación PK FK → EVENTOS.Ubicación, DocIDUsuario PK FK → USUARIOS.DocID)
```

## Relaciones

| Relación | Cardinalidad | Lectura en los dos sentidos | Al borrar |
| --- | --- | --- | --- |
| USUARIOS – USUARIOS | 1:N | Un usuario lidera a 0 o más usuarios. Un usuario es liderado por 0 o 1 usuario. | `ON DELETE SET NULL` |
| USUARIOS – ASIENTOS | 1:N | Un usario reserva 0 o más asientos. Un asiento es resevado por 0 o 1 usuario. | `ON DELETE SET NULL` |
| USUARIOS – ASIENTOS | 1:1 | Un usario ocupa un asiento. Un asiento es ocupado por 0 o 1 usuario. | `ON DELETE SET NULL` |
| EVENTOS – USUARIOS | N:M | Un usario participa en 0 o más eventos. | `ON DELETE SET NULL` |
| EVENTOS – INVITADOS | N:M | Un invitado imparte un evento. Un evento es impartido por 1 o más invitados. | `ON DELETE RESTRICT` |

## Transformación desde el modelo E-R

Al pasar el diagrama E-R al modelo relacional necesitamos dos tablas extra a la hora de representar las relaciones N:M.
Una de ellas es la relación entre eventos y usarios, ya que no queremos repetir toda la información del evento por cada usuario apuntado en él.
La otra es lo mismo, pero con invitados. No queremos repetir toda la información del evento por cada invitado en él.

## Diagrama (opcional, Mermaid)

<!-- GitHub y GitLab dibujan este bloque. Sustituid el ejemplo o borradlo. -->

```mermaid
erDiagram
    USUARIO ||--o{ RESERVA : realiza
    USUARIO {
        int id_usuario PK
        varchar nombre
        varchar email UK
        date fecha_alta
    }
    RESERVA {
        int id_reserva PK
        date fecha
        int id_usuario FK
    }
```
