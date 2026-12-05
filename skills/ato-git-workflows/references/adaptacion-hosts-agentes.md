# Adaptar e implementar el plugin en otros hosts y agentes

Usa esta guía cuando la persona pida implementar, configurar o usar ATO Git Manager fuera de Codex, o con otro tipo de host, cliente o agente. Esto incluye adaptar el paquete para modelos locales servidos mediante Ollama. La adaptación describe cómo llevar el plugin y sus capacidades al entorno de destino; no significa asignar una tarea Git a otro agente.

Codex y `ato-git-workflows` siguen siendo la referencia canónica. Mantén las reglas comunes de Git en la skill principal y añade solo el mapeo necesario para el host de destino.

## Identificar el destino

Antes de preparar archivos o instrucciones específicos, identifica:

- El host o cliente de destino.
- El tipo de agente o modelo que se usará.
- Si se necesita solo asesoramiento o también acceso a archivos, terminal, GitHub CLI o herramientas remotas.
- El formato de instrucciones, herramientas e integración que ese entorno admite.

Consulta documentación vigente del entorno de destino cuando los formatos o capacidades no estén confirmados. No inventes rutas, APIs, formatos de tool calling, comandos de instalación ni funciones del modelo.

## Mapear las capacidades

Separa lo que aporta cada componente y adapta solo lo que el host admita:

- **Skills:** instrucciones reutilizables, secuencias, criterios de decisión y formato de resultados.
- **Herramientas:** acceso efectivo a archivos locales, terminal, `git`, `gh` o datos y acciones remotas de GitHub.
- **Integración:** mecanismo del host para cargar instrucciones, registrar herramientas y conceder permisos.

La instalación de un paquete de instrucciones no concede por sí sola acceso al repositorio, al terminal ni a credenciales. Si el host solo permite prompts, adapta el flujo como asesoramiento: solicita la salida necesaria, propone comandos para revisión y distingue con claridad las sugerencias de las acciones ejecutadas.

## Preservar el flujo canónico

Al preparar instrucciones o configuración para otro host o agente:

1. Conserva la identificación de repositorio, rama, árbol de trabajo, remotos y upstream según corresponda.
2. Mantén separadas las operaciones locales de Git, las acciones de `gh` y las operaciones remotas de GitHub.
3. Conserva las salvaguardas sobre cambios locales, comandos destructivos, reescritura de historial, conflictos y credenciales.
4. Mapea cada operación a herramientas que existan realmente en el entorno de destino. Registra las limitaciones cuando falten capacidades.
5. Exige que el agente distinga los hechos inspeccionados, las acciones ejecutadas y los comandos sugeridos.
6. Mantén a la persona al tanto del alcance y de cualquier acción remota que la solicitud no autorice claramente.

## Consideraciones para Ollama

Ollama sirve el modelo localmente; el cliente o agente que lo integra determina su acceso a archivos, terminales y herramientas. Antes de preparar un adaptador, confirma el modelo, el cliente y las herramientas disponibles. Si no hay herramientas conectadas, usa el modo de asesoramiento o de inspección de solo lectura. No envíes tokens, claves privadas ni URL con credenciales al modelo.

## Entrega

Resume el host y tipo de agente objetivo, los archivos o instrucciones preparados, las capacidades que funcionan, las limitaciones y los pasos que aún requiere la persona. Mantén la adaptación separada de la fuente canónica y no dupliques el flujo completo si basta con un mapeo breve.
