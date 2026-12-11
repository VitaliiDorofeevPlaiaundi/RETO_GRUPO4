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
- **Consecuencias:** la clase `InscripcionDAO` gestiona la tabla; la web necesita una página de inscripciones.

## DT-02. <Título de la decisión>

- **Módulo:** <Programación / Bases de Datos / Lenguajes de Marcas>
- **Fecha:** <...>
- **Contexto:** <qué problema había que resolver>
- **Alternativas consideradas:**
  1. <alternativa descartada y por qué>
  2. <alternativa elegida>
- **Decisión:** <...>
- **Consecuencias:** <qué implica para el resto del proyecto>

## DT-03. <Título de la decisión>

- **Módulo:** <...>
- **Fecha:** <...>
- **Contexto:** <...>
- **Alternativas consideradas:**
  1. <...>
  2. <...>
- **Decisión:** <...>
- **Consecuencias:** <...>
