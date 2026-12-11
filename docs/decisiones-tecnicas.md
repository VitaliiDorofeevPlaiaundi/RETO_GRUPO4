# Decisiones técnicas

<!-- LAB 05: tres decisiones, mejor de módulos distintos. Cada una con al menos
     una alternativa real descartada. El ejemplo DT-01 es orientativo: sustituidlo. -->

## DT-01. Tabla intermedia para usuarios y actividades

- **Módulo:** Bases de Datos
- **Fecha:** <2026-11-xx>
- **Contexto:** un usuario puede apuntarse a varias actividades y cada actividad tiene varios usuarios.
- **Alternativas consideradas:**
  1. Guardar la lista de actividades en una columna de texto de `usuario`. Descartada: no permite claves foráneas ni consultar por actividad.
  2. Tabla intermedia `inscripcion(id_usuario, id_actividad, fecha)`.
- **Decisión:** opción 2.
- **Consecuencias:** la clase `InscripcionDAO` gestiona la tabla; la web necesita una página de inscripciones.

## DT-02. estilos.css

- **Módulo:** Lenguajes de Marcas
- **Fecha:** 2026-10-02
- **Contexto:** Varios ficheros css con los mismos estilos repetidos para cada página
- **Alternativas consideradas:**
  1. Craer un fichero css comun con estilos repetidos y varios ficheros css pequieños para cada página.
  2. Crear un fichero css para todas páginas. Poner estilo especifico de cada págino dentro de él.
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
