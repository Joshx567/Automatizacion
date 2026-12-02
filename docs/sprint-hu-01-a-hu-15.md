# Sprint: HU-01 a HU-15

Rama: `sprint/hu-01-a-hu-15`. Base: `9dc489f`.
Cada historia se valida y se guarda en un commit separado. Las historias que
ya tenían funcionalidad incorporan comprobaciones y trazabilidad adicionales.

| Historia | Alcance | Estado |
| --- | --- | --- |
| HU-01 | Instalar y ejecutar el entorno | Completada |
| HU-02 | Configurar URL y esperas | Completada |
| HU-03 | Chrome visible y sin ventana | Completada |
| HU-04 | Aislar escenarios | Completada |
| HU-05 | Inicio de sesión válido | Completada |
| HU-06 | Credenciales incorrectas | Completada |
| HU-07 | Usuario bloqueado | Completada |
| HU-08 | Campos obligatorios del login | Completada |
| HU-09 | Cierre de sesión | Completada |
| HU-10 | Acceso restringido al inventario | Completada |
| HU-11 | Catálogo y precios | Completada |
| HU-12 | Detalle del producto | Completada |
| HU-13 | Ordenamiento alfabético | Completada |
| HU-14 | Ordenamiento por precio | Completada |
| HU-15 | Agregar un producto al carrito | Completada |

## HU-01 — Instalar y ejecutar el entorno

Como integrante de QA quiero instalar las dependencias y ejecutar las pruebas
siguiendo instrucciones reproducibles.

```gherkin
Given un clon del proyecto con Ruby 3.2 o superior y Chrome instalado
When ejecuto ruby bin/setup y después ruby bin/story HU-01
Then las dependencias quedan disponibles y el login de comprobación aprueba
And se generan un reporte HTML, un resumen JSON y una captura
```

`bin/setup` usa la versión de Bundler del lockfile, verifica las dependencias e
instala las que falten. `--check` comprueba el entorno sin instalar paquetes.
`bin/story` rechaza selecciones vacías o pasos/hooks que no hayan aprobado.
Evidencia: [`HU-01`](../evidence/sprint-hu-01-a-hu-15/HU-01/).

## HU-02 — Configurar URL y esperas

```gherkin
Given APP_HOST=https://www.saucedemo.com y WAIT_TIME=20
When se inicializa el framework y ejecuto el login de comprobación
Then Capybara usa esa URL y una espera máxima de 20 segundos
And rechaza URLs relativas o con protocolos no HTTP y esperas inválidas
```

Validación: `ruby verification/configuration_check.rb` y
`APP_HOST=https://www.saucedemo.com WAIT_TIME=20 ruby bin/story HU-02`.
Evidencia: [`HU-02`](../evidence/sprint-hu-01-a-hu-15/HU-02/).

## HU-03 — Chrome visible y sin ventana

```gherkin
Given un escenario de acceso válido y Chrome instalado
When ejecuto el mismo caso con HEADLESS=1 y HEADLESS=0
Then ambos modos aprueban y generan reportes y capturas
And el user agent confirma el modo real del navegador
```

Validación: `ruby verification/browser_mode_check.rb` y
`ruby bin/story HU-03 --both-modes`. Se rechazan valores ambiguos de HEADLESS.
Evidencia: [`HU-03`](../evidence/sprint-hu-01-a-hu-15/HU-03/).

## HU-04 — Aislar escenarios

```gherkin
Given un primer escenario que guarda una cookie y datos en ambos almacenamientos
When comienza el siguiente escenario y consulta el estado del navegador
Then cookies, localStorage y sessionStorage están vacíos
And se conserva la misma ventana, demostrando que la limpieza ocurrió
```

Validación: `ruby bin/story HU-04`. Los dos casos de esta comprobación de
infraestructura se ejecutan juntos y en orden. El Smoke Test permanece separado
por `@smoke`; el verificador acepta su crecimiento sin fijar el total en siete.
Evidencia: [`HU-04`](../evidence/sprint-hu-01-a-hu-15/HU-04/).

## HU-05 — Inicio de sesión válido

```gherkin
Given la página de inicio de sesión
When ingreso standard_user y secret_sauce y presiono Login
Then veo el inventario y su catálogo
And el formulario de login ya no está visible
```

Validación: `ruby bin/story HU-05`.
Evidencia: [`HU-05`](../evidence/sprint-hu-01-a-hu-15/HU-05/).

## HU-06 — Credenciales incorrectas

```gherkin
Given la página de inicio de sesión
When ingreso invalid_user y wrong_password y presiono Login
Then el mensaje de credenciales incorrectas coincide exactamente con el esperado
And permanezco en login sin poder ver el catálogo
```

Validación: `ruby bin/story HU-06`. La comparación del error evita coincidencias
parciales que podrían ocultar un mensaje incorrecto.
Evidencia: [`HU-06`](../evidence/sprint-hu-01-a-hu-15/HU-06/).

## HU-07 — Usuario bloqueado

```gherkin
Given la página de login sin una sesión activa
When intento acceder con locked_out_user y secret_sauce
Then aparece exactamente el mensaje de cuenta bloqueada
And permanezco en login sin acceso al catálogo
```

Validación: `ruby bin/story HU-07`. Reutiliza LoginPage y los pasos existentes.
Evidencia: [`HU-07`](../evidence/sprint-hu-01-a-hu-15/HU-07/).

## HU-08 — Campos obligatorios del login

```gherkin
Given el formulario de inicio de sesión
When envío el formulario dejando vacío el usuario o la contraseña
Then aparece el mensaje exacto del campo faltante
And permanezco fuera del inventario
```

Validación: `ruby bin/story HU-08`. Un Scenario Outline ejecuta dos ejemplos
independientes; los títulos incluyen el campo para distinguir sus capturas.
Evidencia: [`HU-08`](../evidence/sprint-hu-01-a-hu-15/HU-08/).

## HU-09 — Cierre de sesión

```gherkin
Given un usuario autenticado en el inventario
When abre el menú y selecciona Logout
Then vuelve a la URL de login con los campos de usuario y contraseña visibles
And el catálogo deja de estar visible
```

Validación: `ruby bin/story HU-09`. Las acciones del menú están encapsuladas en
BasePage para poder reutilizarlas desde las páginas autenticadas.
Evidencia: [`HU-09`](../evidence/sprint-hu-01-a-hu-15/HU-09/).

## HU-10 — Acceso restringido al inventario

```gherkin
Given un visitante sin autenticar o un usuario que cerró sesión
When visita directamente /inventory.html
Then vuelve al login con los campos de acceso visibles
And el catálogo no queda accesible
```

Validación: `ruby bin/story HU-10`. Dos escenarios comprueban el acceso directo
tanto antes de autenticarse como después de cerrar una sesión válida.
Evidencia: [`HU-10`](../evidence/sprint-hu-01-a-hu-15/HU-10/).

## HU-11 — Catálogo y precios

```gherkin
Given un usuario autenticado
When abre el catálogo
Then aparecen exactamente seis productos diferentes
And sus nombres y precios coinciden con los seis registros esperados
```

Validación: `ruby bin/story HU-11`. La comprobación espera las seis tarjetas,
detecta nombres duplicados y exige precios monetarios con dos decimales.
Evidencia: [`HU-11`](../evidence/sprint-hu-01-a-hu-15/HU-11/).

## HU-12 — Detalle del producto

```gherkin
Given un usuario autenticado en el catálogo
When abre Sauce Labs Backpack
Then ve su página de detalle con ese nombre, precio $29.99 y descripción esperada
And la descripción no está vacía
```

Validación: `ruby bin/story HU-12`. El paso comprueba también el nombre
solicitado en el texto del escenario; ya no ignora ese parámetro.
Evidencia: [`HU-12`](../evidence/sprint-hu-01-a-hu-15/HU-12/).

## HU-13 — Ordenamiento alfabético

```gherkin
Given un catálogo autenticado preparado en el orden contrario al solicitado
When selecciono Name (A to Z) o Name (Z to A)
Then los seis nombres aparecen en el orden alfabético elegido
And se conservan los mismos productos, precios y descripciones
```

Validación: `ruby bin/story HU-13`. Se ejecutan dos ejemplos, comparando el
orden completo. Preparar el orden contrario evita aprobar por el orden inicial.
Evidencia: [`HU-13`](../evidence/sprint-hu-01-a-hu-15/HU-13/).

## HU-14 — Ordenamiento por precio

```gherkin
Given un catálogo autenticado ordenado en el sentido contrario al solicitado
When selecciono Price (low to high) o Price (high to low)
Then los seis precios siguen el orden numérico elegido
And se mantienen los mismos productos y sus datos
```

Validación: `ruby bin/story HU-14`. Se ejecutan dos ejemplos; los precios se
convierten a BigDecimal para comparar números y evitar ordenar cadenas.
Evidencia: [`HU-14`](../evidence/sprint-hu-01-a-hu-15/HU-14/).

## HU-15 — Agregar un producto al carrito

```gherkin
Given un usuario autenticado con el carrito vacío
When agrega Sauce Labs Backpack
Then el contador muestra uno, aparece Remove y desaparece Add to cart
And al abrir el carrito aparece ese producto con cantidad uno
```

Validación: `ruby bin/story HU-15`. Dos escenarios verifican el estado del
catálogo y el contenido real del carrito, reutilizando InventoryPage y CartPage.
Evidencia: [`HU-15`](../evidence/sprint-hu-01-a-hu-15/HU-15/).

## Comprobación del conjunto

`ruby bin/verify_story` ejecuta el Smoke Test completo con y sin ventana,
comprueba el aislamiento y valida la captura de un fallo intencional.
`ruby verification/configuration_check.rb` y `ruby verification/browser_mode_check.rb`
verifican configuración y selección de modo. Cada historia tiene un commit
identificado con `HU-XX`; puede consultarse con `git log --oneline 9dc489f..HEAD`.

Resultado de integración: **17 escenarios y 102 pasos aprobados por modo**,
con 17 capturas en Chrome visible y 17 en Chrome sin ventana. También aprobaron
los dos escenarios de aislamiento, la captura única del fallo intencional,
11 comprobaciones de configuración y 7 de selección de navegador.
Los resúmenes por historia conservan el resultado obtenido antes de su commit;
el resumen global está en `evidence/refactorizacion-configuracion/summary.json`.
El archivo `entrega/hu-01-a-hu-15.txt` reúne los enlaces de esta rama.
