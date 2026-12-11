# Decisiones técnicas

<!-- LAB 05: tres decisiones, mejor de módulos distintos. Cada una con al menos
     una alternativa real descartada. El ejemplo DT-01 es orientativo: sustituidlo. -->

## DT-01. Tablas intermedias para usuarios e invitados con eventos

- **Módulo:** Bases de Datos
- **Fecha:** 2026-11-30
- **Contexto:** Un usuario puede apuntarse a varios eventos y un evento es realizado por varios invitados.
- **Alternativas consideradas:**
  1. Utilizar una tabla de relación de grado 3 para unir usuarios, eventos e invitados.
  2. Tablas intermedias `EVENTOS_INVITADOS (Inicio, Fin, Ubicación, DocIDInvitado)` y `EVENTOS_USUARIOS (Inicio, Fin, Ubicación, DocIDUsuario)`.
- **Decisión:** opción 2.
- **Consecuencias:** Como hemos utilizado dos tablas intermedias evitamos la redundancia. Con una tabla de grado 3 tendríamos una tupla por usuario de todos los invitados.

## DT-03. Iniciar sesión, registrar usuarios y menus como funciones

- **Módulo:** Programación
- **Fecha:** 2026-12-01
- **Contexto:** Teníamos todo el funcionamiento del programa dentro del main, lo cual dificultaba la legibilidad.
- **Alternativas consideradas:**
  1. Dejar todo en el main.
  2. Modularizar el programa, separando varias partes en funciones diferentes.
- **Decisión:** Opción 2.
- **Consecuencias:** Mayor legibilidad.
