# Documentación de la base de datos

<!-- LAB 03: sustituid lo que está entre < > y borrad estos comentarios.
     Añadid el diagrama exportado como modelo-er.png en esta carpeta. -->

- [Diagrama E-R](modelo-er.png)
- [Modelo relacional](modelo-relacional.md)
- [Diccionario de datos](diccionario-datos.md)
- [Scripts SQL](../../bbdd/sql/)

## Cómo reconstruir la base de datos

Requisitos: MySQL 8, usuario con permiso para crear bases de datos.

Desde la raíz del repositorio:

1. Crear la base de datos vacía:

   ```bash
   mysql -u root -p -e "CREATE DATABASE euskalencounter;"
   ```

2. Crear las tablas:

   ```bash
   mysql -u root -p euskalencounter < bbdd/sql/01-esquema.sql
   ```

3. Cargar los datos de prueba:

   ```bash
   mysql -u root -p euskalencounter < bbdd/sql/02-datos-prueba.sql
   ```

4. Comprobar:

   ```bash
   mysql -u root -p euskalencounter -e "SHOW TABLES;"
   ```

   Deben aparecer las tablas: usuarios, eventos, invitados, asientos, eventos_usuarios, eventos_invitados

## Probado por

| Fecha | Quién | Resultado |
| --- | --- | --- |
| 2026-11-30 | Oier | Reconstruida sin errores |
