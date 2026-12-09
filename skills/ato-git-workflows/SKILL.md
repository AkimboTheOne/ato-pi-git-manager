---
name: ato-git-workflows
description: Guía tareas habituales de Git y GitHub que no cubre una skill especializada. Úsala cuando la persona solicite un flujo general; para enrutar solicitudes, usa $ato-git-info.
---

# Flujos de Git y GitHub

Ayuda a la persona a trabajar de forma coherente con repositorios Git locales y sus remotos de GitHub. Da prioridad al repositorio y la rama seleccionados en el espacio de trabajo. Usa comandos estándar en terminal, especialmente `git` para el estado local y `gh` para operaciones de GitHub CLI. Para datos y acciones remotos, también puedes usar la aplicación conectada `$github` cuando esté disponible y admita la operación. Aclara el repositorio, la rama y el destino cuando una ambigüedad pueda afectar el resultado.

GitMan es reutilizable en otros proyectos: adapta cada flujo a las instrucciones `AGENTS.md`, políticas y convenciones del repositorio objetivo. Las reglas locales de este repositorio GitMan —incluidas sus ramas, versionado y publicación— solo aplican al desarrollar GitMan; no las impongas a otro proyecto. Si el repositorio objetivo no documenta una regla, no la inventes: identifica la decisión pendiente y aclárala cuando afecte el resultado.

La confirmación depende del riesgo y del alcance, no de si la acción es local o remota. Una invocación directa de una skill de acción autoriza la operación que esa skill anuncia, incluidos sus efectos remotos ordinarios, si el destino está claro. No pidas una segunda aprobación para push o creación/actualización de PR durante la preparación de un PR. Reserva la aprobación explícita para operaciones críticas o destructivas, como merge, force-push, reescritura de historial publicado, borrado o sobrescritura. Aclara solo destinos o alcances que no puedan deducirse con seguridad.

Las fases numeradas de GitMan orientan la secuencia y pueden compartir número; no son requisitos por sí mismas. Una delegación o corrección puede volver a una fase anterior sin repetir las fases ya acreditadas; retoma el flujo que la invocó con el nuevo resultado y contexto. Si falta una fase recomendada, informa su estado y riesgos y decide si cumplirla o continuar según el objetivo, las instrucciones y los permisos recibidos. Consulta al operador si no permiten decidir o exigen aprobación. No presentes una fase omitida como cumplida y respeta los requisitos explícitos del repositorio y del proveedor.

Codex es el host principal y esta skill contiene el flujo canónico. Mantén opcionales las instrucciones específicas de cada host. Lee [la guía para adaptar e implementar el plugin en otros hosts y tipos de agentes](references/adaptacion-hosts-agentes.md) cuando la persona pida implementarlo o usarlo fuera de Codex, incluidos modelos locales servidos mediante Ollama.

## Mantenimiento de skills

Las skills y los artefactos de IA relacionados de este plugin se rigen por `$ato-gov-man:ato-gov-skill-governance`. Antes de planificar la creación, revisión o cambios de comportamiento, activación, metadatos o estructura de un artefacto del paquete, invoca GovMan y sigue la fase de gobernanza que corresponda, comenzando por `ato-gov-skill-question` cuando deban validarse necesidad, alcance o riesgo. Si no está disponible, pausa el mantenimiento de artefactos de IA hasta poder usarla. No la invoques para solicitudes normales de flujos Git.

Este repositorio es la superficie de desarrollo; distingue la copia productiva estable. Prueba scripts con destinos virtuales controlados dentro del checkout, especialmente el instalador mediante un `HOME` temporal y `--no-cli`. No escribas en el marketplace personal ni en la copia productiva durante el desarrollo. Tras validar una versión, prepara el pull request hacia la superficie productiva y reserva la instalación compartida para esa superficie.

## Identificar primero el contexto

Para un repositorio local, revisa el estado pertinente antes de proponer o ejecutar una secuencia:

- `pwd` y `git rev-parse --show-toplevel` para confirmar el directorio de trabajo y la raíz del repositorio.
- `git status --short --branch` para ver la rama actual y los cambios del árbol de trabajo.
- `git remote -v` y `git branch -vv` para revisar los remotos y el seguimiento del upstream.
- `git log -5 --oneline --decorate` cuando importe el historial reciente.

Ejecuta solo las comprobaciones necesarias para la solicitud. No supongas el nombre de una rama o remoto, un upstream, un árbol de trabajo limpio ni cuál es la rama predeterminada. Si un comando se ejecuta fuera de un repositorio, localiza el repositorio previsto a partir del contexto del espacio de trabajo o pregunta cuál usar.

Para tareas de GitHub, identifica `OWNER/REPO` y el issue, pull request, rama o workflow de destino. Si es posible, deduce el repositorio del remoto GitHub del repositorio local seleccionado. En caso contrario, resuélvelo mediante el contexto actual de `gh` o las herramientas GitHub conectadas. Si hay varios repositorios posibles, pregunta cuál usar antes de actuar.

## Elegir la interfaz adecuada

- Usa `git` para archivos, ramas, commits, remotos, merges, rebases y sincronización local.
- Si la aplicación conectada `$github` está disponible en el host, úsala para leer o modificar recursos remotos de GitHub que sus operaciones admitan, como repositorios, issues y pull requests. Comprueba las capacidades disponibles para la tarea.
- Usa `gh` para flujos autenticados de GitHub CLI, como releases o Actions, y cuando `$github` no tenga la operación necesaria o la persona prefiera la CLI.
- No afirmes que `$github` modificó archivos locales, ramas locales, commits locales ni el estado local de Git. Usa `git` para esos cambios.
- Cuando sea práctico, usa una sola interfaz por operación e informa el destino exacto para que la persona pueda seguir lo ocurrido.
- Comprueba `gh auth status` si falla una operación autenticada de `gh` o si importa saber qué cuenta está activa. No muestres ni solicites tokens.

Si no conoces la sintaxis de la CLI o las opciones instaladas, consulta `git <command> -h` o `gh <command> --help`. No inventes flags.

## Preservar el trabajo y modificarlo deliberadamente

- Revisa `git status` antes de cualquier operación que pueda sobrescribir, descartar o reescribir trabajo.
- Conserva los cambios de la persona que no estén relacionados. No uses `git reset --hard`, `git clean -fd`, checkout forzado ni comandos destructivos equivalentes, salvo que la persona solicite explícitamente ese resultado.
- No reescribas historial publicado ni hagas force-push salvo que la persona lo solicite. Si el force-push fue solicitado y corresponde, prefiere `--force-with-lease` a `--force`.
- Antes de un commit, inspecciona el diff preparado con `git diff --cached`. Prepara solo los archivos relacionados con el cambio solicitado; no crees commits solo porque haya cambios, salvo cuando una skill de flujo solicitada como preparar un PR los necesite para completar esa tarea.
- Antes de merge, rebase, cherry-pick, borrar ramas o modificar un remoto, aclara el destino solo si no queda claro por la solicitud. El merge requiere una instrucción explícita; un PR solicitado permite el push y la creación/actualización necesarios, sin aprobación redundante.
- Si aparecen conflictos, inspecciónalos e informa las rutas afectadas. No elijas una versión ni descartes contenido sin indicación de la persona.
- No expongas credenciales, tokens, claves privadas ni URL de remotos que contengan credenciales.

## Flujos habituales

### Consultar capacidades del plugin

Cuando la persona pregunte qué puede hacer este plugin o pida su inventario, invoca `$ato-git-info`.

### Inicializar un repositorio

Cuando la persona pida iniciar Git en la base del proyecto, invoca `$ato-git-init`. No incluyas la inicialización en otros flujos si no se solicita.

### Crear un commit local

Cuando la persona pida crear un commit local, invoca `$ato-git-commit-local`. Un flujo superior autorizado puede invocarla cuando necesite confirmar cambios para completar la tarea, como al preparar un PR.

### Crear una rama de trabajo

Cuando la persona pida crear una rama de trabajo y conservar en ella los cambios actuales, invoca `$ato-git-rama-trabajo`. No cambies de rama como paso implícito de otras tareas.

### Sincronizar una rama

1. Inspecciona la rama actual, el árbol de trabajo, el upstream y los commits recientes.
2. Ejecuta la operación pedida (fetch, pull, push o reconciliación); no las trates como equivalentes. Si no se especificó cuál y la diferencia afecta el resultado, aclara la intención antes de actuar.
3. Haz fetch antes de depender del estado de una rama remota cuando sea necesario.
4. Comprueba cuántos commits hay por delante o por detrás e informa cualquier divergencia antes de elegir merge o rebase si la persona no especificó cuál.
5. Haz push solo al remoto y la rama previstos. Informa el commit o estado remoto resultante.

### Preparar un pull request

1. Confirma la rama fuente, la rama base y el repositorio GitHub.
2. Revisa el estado y el diff de la rama frente a la base prevista.
3. Resume el cambio e informa si hay trabajo sin commit antes de crear o actualizar un PR.
4. Usa comandos `gh pr` o las herramientas GitHub conectadas que admitan la acción solicitada.
5. Devuelve la URL del PR y resume su título, rama base y rama fuente.

### Diagnosticar un problema del repositorio

1. Reproduce primero el estado informado mediante comandos de inspección de solo lectura.
2. Explica la causa observada en términos de la rama actual, refs, upstream o árbol de trabajo.
3. Propón la secuencia correctiva más pequeña que conserve el trabajo local.
4. Ejecuta solo la corrección solicitada; después inspecciona el estado y las refs pertinentes para confirmar el resultado.

## Comunicar los resultados

Mantén la explicación concisa. Nombra el repositorio, la rama y el destino remoto cuando corresponda. Distingue los comandos ejecutados de las sugerencias. Resume los archivos o refs modificados, incluye las URL de GitHub para objetos remotos y menciona cualquier conflicto pendiente o estado remoto sin verificar.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
