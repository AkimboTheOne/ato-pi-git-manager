# Formato común de entregas

Esta referencia define cómo presentar la entrega final de una skill GitMan y los productos que publique. No estructura cada turno intermedio de conversación. Sigue primero las convenciones del repositorio y del destino.

## Contrato común

Incluye, según corresponda:

- **Contexto o destino:** repositorio, rama, PR, release u objeto afectado.
- **Resultado o estado:** qué quedó completado, parcial, pendiente o bloqueado, usando los estados propios del flujo.
- **Evidencia y vínculos:** SHA, validaciones, hallazgos, URL u otras referencias que se hayan verificado.
- **Siguiente paso:** solo si hace falta una acción posterior o una decisión.

Mantén la entrega concisa. Omite campos y secciones sin contenido; no rellenes con texto genérico. Distingue lo ejecutado de lo recomendado y no afirmes resultados que no se verificaron.

Adapta el idioma al repositorio y a la audiencia del producto; para la respuesta en el chat, sigue el idioma de la persona. Los rótulos y conectores en español de los esquemas son ejemplos de estructura: localízalos al idioma del destino. Conserva literalmente solo los campos y encabezados que esta referencia identifica como contratos exactos. Usa enlaces descriptivos que apunten a destinos comprobados. En GitHub y otros destinos, conserva el formato que la plataforma y el proyecto esperan. No inventes URLs, SHAs, checks ni referencias.

## Variantes por entrega

### Respuesta final en el chat

Presenta el objeto y el resultado primero. Añade evidencia o vínculos disponibles y termina con pendientes o siguiente paso solo cuando existan. Enlaza el PR, issue, commit, release o archivo con un texto que identifique el destino.

```markdown
<Objeto o destino> — <resultado o estado>
<Evidencia breve y vínculos verificados>
<Pendiente o siguiente paso, si aplica>
```

### Título y cuerpo de un pull request

Usa el idioma, longitud y convención de títulos del repositorio. Resume el cambio principal en una línea y no declares validaciones que no se ejecutaron. Organiza el cuerpo con secciones concisas para resumen, cambios y validación, con encabezados en el idioma del destino; añade referencias relacionadas cuando existan. Omite secciones vacías y conserva cualquier encabezado exigido por el repositorio.

Si el repositorio no define otra convención, redacta una frase breve y natural en su idioma que identifique la acción o cambio principal y el objeto. Usa esta estructura mínima para el cuerpo; localiza los encabezados y omite secciones vacías:

```markdown
## Resumen
<Problema o propósito y resultado esperado>

## Cambios
- <Cambio relevante>

## Validación
- <Comprobación ejecutada y resultado>

## Referencias
- <PR, issue, commit o documento relacionado con vínculo verificado>
```

Al informar el PR en el chat, enlaza su URL verificada y nombra título, base y fuente cuando aporten contexto.

### Revisiones y comentarios de pull request

Conserva los contratos que usan otras skills. Para la revisión integral de GitMan, mantén literalmente `## Revisión integral de GitMan`, `Resultado de revisión integral: <SIN_HALLAZGOS|HALLAZGOS|INCOMPLETA>` y `Commit revisado: <SHA>`. Informa alcance y evidencia; separa hallazgos accionables, recomendaciones no bloqueantes y brechas de verificación. Para cada hallazgo incluye severidad, ubicación, evidencia, efecto y recomendación. Añade comentarios en línea solo cuando puedan anclarse a una ubicación precisa y evita duplicar el dictamen.

Usa esta estructura para el dictamen; omite apartados vacíos y conserva los campos iniciales literalmente:

```markdown
## Revisión integral de GitMan
Resultado de revisión integral: <SIN_HALLAZGOS|HALLAZGOS|INCOMPLETA>
Commit revisado: <SHA>

### Alcance
<Qué se revisó y cualquier límite>

### Hallazgos
- **<Severidad> — <ruta:línea>:** <evidencia y efecto>. Recomendación: <acción>.

### Recomendaciones y brechas
- <Recomendación no bloqueante o verificación pendiente>
```

En comentarios individuales, explica el punto concreto, la evidencia y la acción recomendada. Enlaza el contexto adicional cuando la plataforma lo permita. No cambies el resultado, el SHA ni el estado formal exigido por el flujo.

```text
<Punto concreto y ubicación>: <evidencia y efecto>. Acción recomendada: <cambio>.
```

### Commits y ramas locales

Sigue las convenciones del repositorio para el mensaje del commit o nombre de rama. En el resultado, identifica repositorio y rama; para un commit, informa SHA y asunto; para una rama, informa nombre, base observada y estado de los cambios conservados. Menciona verificaciones y pendientes reales.

```text
Commit: <repositorio> · <rama> · <SHA> — <asunto>
Rama: <repositorio> · <rama creada> desde <base> — <estado de los cambios>
```

### Releases

Identifica versión, tag y SHA integrado, e informa validaciones, estado de publicación y artefactos adjuntos que se hayan confirmado. Enlaza el release publicado y sus artefactos cuando existan; si la publicación quedó parcial, precisa qué objeto se creó y qué etapa falló.

```markdown
## <Nombre del release> — <versión>
- Tag y commit: <tag> → <SHA>
- Resultado: <estado de publicación y validaciones>
- Artefactos: <artefactos confirmados con vínculos, si existen>
- Pendientes: <etapa pendiente o fallida, si aplica>
```

### Otros flujos Git

Identifica el repositorio y el objeto afectado (por ejemplo, inicialización, sincronización, SemVer o limpieza de ramas). Informa resultado, evidencia y limitaciones pertinentes. Si el flujo solo recomienda una acción, preséntala como recomendación y no como cambio realizado.
