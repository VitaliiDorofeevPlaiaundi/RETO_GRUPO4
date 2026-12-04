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
| USUARIOS – USUARIOS | 1:N | Un usuario hace 0 o muchas reservas; cada reserva pertenece a un solo usuario | `ON DELETE RESTRICT`: no se puede borrar un usuario con reservas |
| <...> | <...> | <...> | <...> |

## Transformación desde el modelo E-R

<Qué entidades o relaciones del DER han cambiado al pasar a tablas. Por ejemplo: la relación N:M entre USUARIO y ACTIVIDAD se convierte en la tabla INSCRIPCION.>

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
