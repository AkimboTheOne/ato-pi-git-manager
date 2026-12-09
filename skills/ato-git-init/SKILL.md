---
name: ato-git-init
description: Verifica si una base de proyecto pertenece a un repositorio Git e inicializa uno si falta. Úsala cuando la persona pida iniciar Git o comprobar la inicialización del repositorio.
---

# Inicializar el repositorio del proyecto

Comprueba si la base indicada del proyecto ya está dentro de un repositorio Git. Si no lo está, inicializa un repositorio local en esa base. Esta skill no crea repositorios remotos, no configura remotos ni agrega archivos, commits o ramas por cuenta propia.

## Procedimiento

1. Usa la terminal para confirmar la ubicación con `pwd` y determina la ruta de la base del proyecto a partir del directorio de trabajo y el contexto de la solicitud. Si hay más de una base posible, pregunta cuál inicializar.
2. Comprueba que la ruta exista y sea un directorio. Inspecciona `git -C "<ruta>" rev-parse --show-toplevel` y el estado de `.git` para distinguir un repositorio propio de uno ancestro.
3. Si la ruta es la raíz de un repositorio Git, informa que ya está inicializada. No vuelvas a ejecutar `git init`.
4. Si la ruta está dentro de un repositorio ancestro, informa que ya está cubierta por ese repositorio. No crees un repositorio anidado salvo que la persona lo solicite explícitamente.
5. Si no existe repositorio que cubra la base y la solicitud es inicializar Git, ejecuta en terminal `git -C "<ruta>" init` sin pedir confirmación adicional. Conserva todo el contenido existente. No ejecutes `git add`, `git commit`, `git remote add`, ni cambies nombre de rama o configuración.
6. Verifica con `git -C "<ruta>" rev-parse --show-toplevel` y `git -C "<ruta>" status --short --branch`; informa la ruta, la rama observada y que el repositorio todavía no tiene commit inicial, si corresponde.

Si Git no está disponible, la ruta es ambigua o la inicialización falla, detente e informa el motivo. No borres ni repares metadatos `.git` existentes; solicita indicación antes de intervenir un repositorio dañado.

## Formato de entrega

Al finalizar, sigue la [referencia común de salidas](../../references/formato-salidas.md) para presentar el resultado, la evidencia, los vínculos y los pendientes aplicables. Conserva los estados y contratos específicos de esta skill y las convenciones del repositorio de destino.
