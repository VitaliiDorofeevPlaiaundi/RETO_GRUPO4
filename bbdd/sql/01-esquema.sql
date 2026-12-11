-- =============================================================
-- 01-esquema.sql · Creación de las tablas
-- Proyecto: RETO · Euskal Encounter
-- SGBD: MySQL 8
-- Ejecución: mysql -u root -p euskalencounter < bbdd/sql/CreateTablesGrupo4.sql
-- =============================================================

create table if not exists usuarios(
	DocID char(9),
    Nombre VARCHAR(50) not null,
    Contraseña VARCHAR(50) not null,
    Afiliacion VARCHAR(100),
    CorreoElectronico VARCHAR(50) not null,
    Informacion text,
    IDLider char(9),
    constraint pk_usuarios primary key (DocID),
    constraint fk_IDLider foreign key (IDLider) references usuarios(DocID) on update cascade on delete cascade
);

create table if not exists eventos(
	Inicio datetime,
    Fin datetime,
    Ubicacion varchar(50),
    Descripcion text not null,
    Tipo enum('Torneo', 'Charla', 'Otros') not null,
    Titulo varchar(50) not null,
    primary key (Inicio, Fin, Ubicacion),
    constraint ch_iniciomenorfin check (Inicio < Fin)
);

create table if not exists invitados(
	DocID char(9),
    Nombre varchar(50) not null,
    Apellidos varchar(50) not null,
    Telefono char(12) not null,
    Informacion text not null,
    primary key (DocID)
);

create table if not exists asientos(
	Posicion char(5) primary key,
    IDReserva char(9),
    IDOcupa char(9) unique,
    foreign key (IDReserva) references usuarios(DocID),
    foreign key (IDOcupa) references usuarios(DocID)
);

create table if not exists eventos_usuarios(
	Inicio datetime,
    Fin datetime,
    Ubicacion varchar(50),
    DocIDUsuario char(9),
    primary key (Inicio, Fin, Ubicacion, DocIDUsuario),
    foreign key (Inicio, Fin, Ubicacion) references eventos(Inicio, Fin, Ubicacion),
    foreign key (DocIDUsuario) references usuarios(DocID)
);

create table if not exists eventos_invitados(
	Inicio datetime,
    Fin datetime,
    Ubicacion varchar(50),
    DocIDInvitado char(9),
    primary key (Inicio, Fin, Ubicacion, DocIDInvitado),
    foreign key (Inicio, Fin, Ubicacion) references eventos(Inicio, Fin, Ubicacion),
    foreign key (DocIDInvitado) references invitados(DocID)
);